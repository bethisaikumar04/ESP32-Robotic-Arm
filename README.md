# 5-DOF Robotic Arm with Gripper

## Project Overview
A 5-DOF robotic arm with an independently controlled gripper, powered by ESP32 and controlled through a Flutter mobile application.

The system supports app-based control, physical potentiometer control, pose recording and playback.

## Hardware Components
- ESP32 Development Board
- PCA9685 16-Channel Servo Driver
- 3 × MG996R Metal Gear Servos
- 3 × SG90 Servo Motors
- 5 × Potentiometers
- External 5V 5A SMPS
- Connecting wires and mechanical arm structure

## Software and Technologies
- Arduino IDE
- Flutter
- Dart
- ESP32 Wi-Fi Web Server
- PCA9685 Servo Control Library

## Features
- Flutter mobile app control
- Manual potentiometer control
- Independent gripper operation
- Home position control
- Pose recording
- Sequential pose playback
- ESP32 Wi-Fi communication

## Servo Configuration

| Channel | Function |
|---|---|
| 0 | Base |
| 1 | Shoulder |
| 2 | Elbow |
| 3 | Arm |
| 4 | Wrist |
| 5 | Gripper |

**Degrees of freedom:** 5 positioning axes + independently operated gripper.

## Power Supply
An external 5V 5A SMPS supplies power to the servo motors through the PCA9685 servo power terminals. The ESP32 is powered separately through USB. All grounds are connected commonly.

## Project Structure
- `ESP32_Firmware/` – ESP32 control program
- `Flutter_App/` – Mobile application source code
- `Images/` – Project photographs and screenshots
- `Videos/` – Project demonstration video

## Project Demonstration
See the demonstration video in the `Videos/` folder.

## Project Status
- [x] ESP32 firmware
- [x] Flutter application
- [x] Project images
- [x] Demonstration video
- [x] Hardware assembly and testing

## Future Improvements
- Object detection and pick-and-place automation
- Inverse kinematics
- ROS 2 integration
- AI-based object manipulation

---
**Project:** 5-DOF Robotic Arm with Gripper  
**Controller:** ESP32  
**Mobile Application:** Flutter

## 🎥 Project Demonstrations

### 1. Robotic Arm Hardware Demo
[▶ Watch Working Arm Demo](Videos/Working%20arm.mp4)

### 2. Flutter Mobile Application Demo
[▶ Watch Flutter App Demo](Videos/flutter_app_demo.mp4)

## 📸 Project Gallery

### Robotic Arm
![Robotic Arm](Images/Arm%20picture.jpg)

### Project Cover
![Project Cover](Images/github_social_1280x640.png)

## ⚙️ System Architecture

```mermaid
flowchart TD
    A[Flutter Mobile App] -->|Wi-Fi| B[ESP32]
    B -->|I2C Communication| C[PCA9685 Servo Driver]
    C --> D[5-DOF Robotic Arm]
    C --> E[Gripper]
    F[5V 5A SMPS] -->|Power Supply| C

# Hardware Connections

## Main Components
- ESP32 Development Board
- PCA9685 16-Channel Servo Driver
- 3 × MG996R Metal Gear Servos
- 3 × SG90 Plastic Gear Servos
- 5V 5A SMPS

## Communication
| ESP32 | PCA9685 |
|---|---|
| 3.3V | VCC |
| GND | GND |
| GPIO 21 (SDA) | SDA |
| GPIO 22 (SCL) | SCL |

## Power Supply
- SMPS +5V → PCA9685 V+
- SMPS GND → PCA9685 GND
- ESP32 powered separately through USB
- ESP32 GND and servo supply GND must be common
