#include <WiFi.h>
#include <WebServer.h>
#include <Wire.h>
#include <Adafruit_PWMServoDriver.h>

// ---------- Wi-Fi ----------
const char* AP_NAME = "RobotArm";
const char* AP_PASSWORD = "robot123";

WebServer server(80);
Adafruit_PWMServoDriver pca(0x40);

// ---------- Servo setup ----------
const int SERVO_COUNT = 6;
const int potPins[5] = {32, 33, 34, 35, 36};

const int HOME_ANGLES[6] = {90, 60, 90, 0, 90, 0};
int currentAngles[6] = {90, 60, 90, 0, 90, 0};

const int MAX_ANGLE = 120;
const int GRIPPER_MAX = 30;

// PCA9685 pulse calibration
const int SERVO_MIN = 250;
const int SERVO_MAX = 700;
const int GRIPPER_MIN = 102;
const int GRIPPER_PULSE_MAX = 512;

// ---------- Modes ----------
bool appMode = true;
bool playing = false;

// ---------- Saved poses ----------
const int MAX_POSES = 20;
int savedPoses[MAX_POSES][SERVO_COUNT];
int poseCount = 0;

int playbackPose = 0;
int playbackServo = 0;
unsigned long lastPlaybackMove = 0;
const unsigned long PLAYBACK_INTERVAL = 25;

// ---------- Manual potentiometer filtering ----------
float filteredADC[5];
float previousADC[5];
float adcRemainder[5] = {0, 0, 0, 0, 0};

const float ADC_FILTER = 0.25f;
const float ADC_PER_DEGREE = 35.0f;

// ---------- Function declarations ----------
void setServo(int channel, int angle);
void resetPotBaselines();
void handleRoot();
void handleSet();
void handleMode();
void handleRead();
void handlePlay();
void handleHome();
void handleClear();
void handleStatus();
void updateManualPots();
void updatePlayback();

// ---------- Servo movement ----------
void setServo(int channel, int angle) {
  if (channel < 0 || channel >= SERVO_COUNT) {
    return;
  }

  if (channel == 5) {
    angle = constrain(angle, 0, GRIPPER_MAX);

    int pulse = map(
      angle, 0, GRIPPER_MAX,
      GRIPPER_MIN, GRIPPER_PULSE_MAX
    );

    pca.setPWM(channel, 0, pulse);
  } else {
    angle = constrain(angle, 0, MAX_ANGLE);

    int pulse = map(
      angle, 0, 180,
      SERVO_MIN, SERVO_MAX
    );

    pca.setPWM(channel, 0, pulse);
  }

  currentAngles[channel] = angle;
}

// ---------- Reset manual knob baselines ----------
void resetPotBaselines() {
  for (int i = 0; i < 5; i++) {
    int reading = analogRead(potPins[i]);

    filteredADC[i] = reading;
    previousADC[i] = reading;
    adcRemainder[i] = 0;
  }
}

// ---------- Website root ----------
void handleRoot() {
  server.send(
    200,
    "text/plain",
    "RobotArm ESP32 is running. Connect using the Flutter app."
  );
}

// ---------- App servo command ----------
void handleSet() {
  if (!server.hasArg("ch") || !server.hasArg("a")) {
    server.send(400, "text/plain", "Missing ch or a");
    return;
  }

  int channel = server.arg("ch").toInt();
  int angle = server.arg("a").toInt();

  if (channel < 0 || channel >= SERVO_COUNT) {
    server.send(400, "text/plain", "Invalid servo channel");
    return;
  }

  // During playback, reject manual/app slider commands.
  if (playing) {
    server.send(409, "text/plain", "Stop playback before moving sliders");
    return;
  }

  // Manual mode: only the gripper accepts app slider commands.
  if (!appMode && channel != 5) {
    server.send(
      409,
      "text/plain",
      "In Manual Mode, only the gripper app slider is enabled"
    );
    return;
  }

  if (channel == 5) {
    angle = constrain(angle, 0, GRIPPER_MAX);
  } else {
    angle = constrain(angle, 0, MAX_ANGLE);
  }

  setServo(channel, angle);

  server.send(200, "text/plain", "OK");
}

// ---------- Change mode ----------
void handleMode() {
  if (!server.hasArg("m")) {
    server.send(400, "text/plain", "Missing mode");
    return;
  }

  String mode = server.arg("m");

  if (mode == "app") {
    playing = false;
    appMode = true;
    server.send(200, "text/plain", "App Mode");
  } else if (mode == "manual") {
    playing = false;
    appMode = false;

    // Prevent a sudden jump when entering Manual Mode.
    resetPotBaselines();

    server.send(200, "text/plain", "Manual Mode");
  } else {
    server.send(400, "text/plain", "Invalid mode");
  }
}

// ---------- READ: save current pose ----------
void handleRead() {
  if (playing) {
    server.send(409, "text/plain", "Wait until playback stops");
    return;
  }

  if (poseCount >= MAX_POSES) {
    server.send(409, "text/plain", "Pose memory full: clear saved poses");
    return;
  }

  for (int i = 0; i < SERVO_COUNT; i++) {
    savedPoses[poseCount][i] = currentAngles[i];
  }

  poseCount++;

  String message = "Pose saved. Total poses: " + String(poseCount);
  server.send(200, "text/plain", message);
}

// ---------- PLAYBACK: replay saved poses ----------
void handlePlay() {
  if (poseCount == 0) {
    server.send(409, "text/plain", "No saved poses");
    return;
  }

  if (playing) {
    playing = false;
    server.send(200, "text/plain", "Playback stopped");
    return;
  }

  playing = true;
  playbackPose = 0;
  playbackServo = 0;
  lastPlaybackMove = millis();

  server.send(200, "text/plain", "Playback started");
}

// ---------- HOME ----------
void handleHome() {
  playing = false;

  for (int i = 0; i < SERVO_COUNT; i++) {
    setServo(i, HOME_ANGLES[i]);
  }

  resetPotBaselines();

  server.send(200, "text/plain", "Home position reached");
}

// ---------- Clear saved poses ----------
void handleClear() {
  playing = false;
  poseCount = 0;
  playbackPose = 0;
  playbackServo = 0;

  server.send(200, "text/plain", "All saved poses cleared");
}

// ---------- Connection status ----------
void handleStatus() {
  server.send(200, "text/plain", "ESP32 Connected");
}

// ---------- Manual mode: five physical knobs ----------
void updateManualPots() {
  if (appMode || playing) {
    return;
  }

  for (int i = 0; i < 5; i++) {
    int reading = analogRead(potPins[i]);

    filteredADC[i] =
      filteredADC[i] +
      ADC_FILTER * (reading - filteredADC[i]);

    float delta = filteredADC[i] - previousADC[i];
    previousADC[i] = filteredADC[i];

    // Ignore very small fluctuations from the potentiometer.
    if (abs((int)delta) >= 2) {
      adcRemainder[i] += delta;
    }

    int steps = (int)(adcRemainder[i] / ADC_PER_DEGREE);

    if (steps != 0) {
      int oldAngle = currentAngles[i];
      int newAngle = constrain(oldAngle + steps, 0, MAX_ANGLE);

      if (newAngle != oldAngle) {
        setServo(i, newAngle);
      }

      adcRemainder[i] -= steps * ADC_PER_DEGREE;

      // Avoid accumulating movement against a travel limit.
      if (newAngle == 0 || newAngle == MAX_ANGLE) {
        adcRemainder[i] = 0;
      }
    }
  }
}

// ---------- Non-blocking pose playback ----------
void updatePlayback() {
  if (!playing) {
    return;
  }

  if (millis() - lastPlaybackMove < PLAYBACK_INTERVAL) {
    return;
  }

  lastPlaybackMove = millis();

  int target = savedPoses[playbackPose][playbackServo];
  int current = currentAngles[playbackServo];

  if (current < target) {
    setServo(playbackServo, current + 1);
  } else if (current > target) {
    setServo(playbackServo, current - 1);
  }

  if (currentAngles[playbackServo] == target) {
    playbackServo++;

    if (playbackServo >= SERVO_COUNT) {
      playbackServo = 0;
      playbackPose++;

      if (playbackPose >= poseCount) {
        playing = false;
      }
    }
  }
}

// ---------- Setup ----------
void setup() {
  Serial.begin(115200);

  Wire.begin(21, 22);

  pca.begin();
  pca.setPWMFreq(50);

  for (int i = 0; i < 5; i++) {
    pinMode(potPins[i], INPUT);
    analogSetPinAttenuation(potPins[i], ADC_11db);
  }

  // Move to home positions.
  for (int i = 0; i < SERVO_COUNT; i++) {
    setServo(i, HOME_ANGLES[i]);
  }

  delay(500);
  resetPotBaselines();

  // Start ESP32 Wi-Fi access point.
  WiFi.mode(WIFI_AP);
  WiFi.softAP(AP_NAME, AP_PASSWORD);

  Serial.println();
  Serial.println("RobotArm Wi-Fi Started!");
  Serial.print("Wi-Fi name: ");
  Serial.println(AP_NAME);
  Serial.print("IP address: ");
  Serial.println(WiFi.softAPIP());

  // HTTP routes used by the Flutter app.
  server.on("/", HTTP_GET, handleRoot);
  server.on("/set", HTTP_GET, handleSet);
  server.on("/mode", HTTP_GET, handleMode);
  server.on("/read", HTTP_GET, handleRead);
  server.on("/play", HTTP_GET, handlePlay);
  server.on("/home", HTTP_GET, handleHome);
  server.on("/clear", HTTP_GET, handleClear);
  server.on("/status", HTTP_GET, handleStatus);

  server.begin();
  Serial.println("Web server started!");
}

// ---------- Main loop ----------
void loop() {
  server.handleClient();
  updateManualPots();
  updatePlayback();

  delay(5);
}
