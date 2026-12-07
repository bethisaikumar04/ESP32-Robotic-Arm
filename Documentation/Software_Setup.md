# Software Installation and Setup

## Required Software

1. Arduino IDE
2. ESP32 Board Package
3. Flutter SDK
4. Android Studio
5. Visual Studio Code

## 1. ESP32 Firmware Setup

1. Install Arduino IDE.
2. Install ESP32 board support using Boards Manager.
3. Install the required libraries:
   - Adafruit PWM Servo Driver Library
   - Adafruit BusIO
4. Open `ESP32_Firmware/robot_arm.ino`.
5. Select the correct ESP32 board and COM port.
6. Connect the ESP32 through USB.
7. Upload the firmware.

## 2. Flutter Application Setup

1. Install Flutter SDK.
2. Install Android Studio and Android SDK.
3. Open the `Flutter_App` folder in Visual Studio Code.
4. Open the terminal in that folder.
5. Install dependencies:

```bash
flutter pub get
```

6. Connect an Android phone with USB debugging enabled.
7. Build and run the application:

```bash
flutter run
```

## 3. Generate APK

To generate a release APK, execute:

```bash
flutter build apk --release
```

The APK will be generated at:

`build/app/outputs/flutter-apk/app-release.apk`

## 4. Connect the Mobile Application

1. Power on the ESP32.
2. Connect the phone to the ESP32 Wi-Fi access point.
3. Wi-Fi SSID: `RobotArm`
4. Open the Flutter application.
5. Use the application to control the robotic arm.

## Notes

- Keep the ESP32 powered while using the application.
- Ensure the phone and ESP32 are connected through the ESP32 access point.
- The ESP32 address is `192.168.4.1`.
- Ensure the servo power supply and common ground are connected correctly.
