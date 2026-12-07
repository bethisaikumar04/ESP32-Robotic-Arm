# 5-DOF Robotic Arm with Gripper

## Project Overview
A 5-DOF robotic arm with an independently controlled gripper, powered by ESP32 and operated through two control methods: physical potentiometers and a Flutter mobile application.

The five arm axes can be controlled manually using potentiometers or through the mobile app. The gripper is controlled independently through the Flutter application.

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
- Flutter mobile application control
- Manual control using five physical potentiometers
- Independent gripper control through the mobile app
- Individual servo control
- Home position control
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

## Control Methods

### 1. Manual Control
Five physical potentiometers provide manual control of the five positioning axes.

### 2. Mobile Application Control
The Flutter application communicates with the ESP32 over Wi-Fi and controls the five arm axes and gripper.

## Power Supply
An external 5V 5A SMPS supplies power to the servo motors through the PCA9685 servo power terminals. The ESP32 is powered separately through USB. All grounds are connected commonly.

## Project Structure

```text
ESP32-Robotic-Arm/
├── ESP32_Firmware/
├── Flutter_App/
├── Documentation/
├── Images/
├── Videos/
└── README.md
```

## Project Demonstrations

### 1. Robotic Arm Hardware Demo
[▶ Watch Working Arm Demo](Videos/Working%20arm.mp4)

### 2. Flutter Mobile Application Demo
[▶ Watch Flutter App Demo](Videos/flutter_app_demo.mp4)

## Project Gallery

### Robotic Arm
![Robotic Arm](Images/Arm%20picture.jpg)

### Project Cover
![Project Cover](Images/github_social_1280x640.png)

## System Architecture

```mermaid
flowchart TD
    A[Flutter Mobile App] -->|Wi-Fi| B[ESP32]
    P[5 Physical Potentiometers] -->|Analog Inputs| B
    B -->|I2C Communication| C[PCA9685 Servo Driver]
    C --> D[5-DOF Robotic Arm]
    C --> E[Gripper]
    F[5V 5A SMPS] -->|Power Supply| C
```

## Documentation
- [Hardware Connections](Documentation/Hardware_Connections.md)
- [Software Setup](Documentation/Software_Setup.md)
- [Working Principle](Documentation/Working_Principle.md)
- [Bill of Materials](Documentation/Bill_of_Materials.md)
- [Flutter App Features](Documentation/App_Features.md)
- [Testing and Validation](Documentation/Testing_and_Validation.md)
- [Limitations and Future Scope](Documentation/Future_Scope.md)

## Project Status
- [x] ESP32 firmware
- [x] Flutter application
- [x] Manual potentiometer control
- [x] Project images
- [x] Demonstration videos
- [x] Hardware assembly and testing
- [x] Technical documentation

## Future Improvements
- Position memory and playback
- Object detection and pick-and-place automation
- Inverse kinematics
- ROS 2 integration
- AI-based object manipulation

---

**Project:** 5-DOF Robotic Arm with Gripper  
**Controller:** ESP32  
**Mobile Application:** Flutter  
**Servo Driver:** PCA9685
