# Flutter Application Features

The Flutter mobile application provides wireless control and operation of the 5-DOF robotic arm with gripper through the ESP32 Wi-Fi access point.

## 1. Wi-Fi Connectivity
- Connects to the ESP32 access point.
- Wi-Fi SSID: `RobotArm`
- ESP32 IP address: `192.168.4.1`

## 2. App Control Mode
- Controls Base, Shoulder, Elbow, Arm and Wrist.
- Controls the Gripper independently.
- Uses sliders to adjust servo positions.

## 3. Manual Control Mode
- Five physical potentiometers control the five arm joints.
- The app keeps the gripper slider available.
- Allows manual joint control while retaining app-based gripper operation.

## 4. Home Position
- Moves the robotic arm to its predefined home position.

## 5. Position Memory
- Reads the current arm pose.
- Saves positions for later playback.
- Provides an option to clear saved positions.

## 6. Playback
- Replays the saved arm positions in sequence.
- Saved poses are stored temporarily in ESP32 RAM and are cleared when the ESP32 restarts or loses power.

## 7. Servo Control
- Five arm joints: 0–120°.
- Gripper: 0–30°.

## Conclusion
The application provides wireless joint control, manual/app mode selection, gripper operation, home positioning and saved-pose playback.
