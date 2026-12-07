# 5-DOF Robotic Arm with Gripper

## Project Overview

A 5-DOF robotic arm with an independently controlled gripper, powered by an ESP32 and operated through physical potentiometers and a Flutter mobile application.

The five positioning axes support manual potentiometer control and mobile app control. The gripper is independently operated through the Flutter application.

## Hardware Components

- ESP32 Development Board
- PCA9685 16-Channel PWM Servo Driver
- 3 × MG996R Metal Gear Servos
- 3 × SG90 Servo Motors
- 5 × Potentiometers
- External 5V 5A SMPS
- 5-DOF Robotic Arm Structure
- Connecting Wires

## Software and Technologies

- Arduino IDE
- ESP32 Development Board Package
- Flutter
- Dart
- ESP32 Wi-Fi Web Server
- I2C Communication
- Adafruit PCA9685 Servo Driver Library

## Project Features

- Dual control system: potentiometers and Flutter application
- Mode selection between Manual and App control
- Manual control of five positioning axes
- Wireless control through ESP32 Wi-Fi
- Independent gripper control through the mobile application
- Individual servo movement control
- Home position control
- Pose recording and sequential playback
- Recorded poses are temporarily stored in ESP32 RAM and are cleared when the ESP32 restarts or loses power.

## Servo Configuration

| PCA9685 Channel | Function |
|---|---|
| 0 | Base |
| 1 | Shoulder |
| 2 | Elbow |
| 3 | Arm |
| 4 | Wrist |
| 5 | Gripper |

**Degrees of freedom:** Five positioning axes with one independently operated gripper.

## Control Methods

### 1. Manual Potentiometer Control

Five physical potentiometers are used to control the five positioning axes. Their analog signals are read by the ESP32, which processes the inputs and controls the corresponding servo movements.

### 2. Flutter Mobile Application

The Flutter application communicates with the ESP32 through Wi-Fi.

The application supports:
- Control of all five positioning axes
- Independent gripper control
- Home position operation
- Pose recording and playback

## Power Supply

An external 5V 5A SMPS supplies power to the servo motors through the PCA9685 servo power terminals.

The ESP32 is powered separately through USB. The ESP32 ground and servo power supply ground are connected commonly.

## System Architecture

```mermaid
flowchart TD
    A[Flutter Mobile App] -->|Wi-Fi| B[ESP32]
    P[5 Physical Potentiometers] -->|Analog Inputs| B
    B -->|I2C| C[PCA9685 Servo Driver]
    C --> D[Base Servo]
    C --> E[Shoulder Servo]
    C --> F[Elbow Servo]
    C --> G[Arm Servo]
    C --> H[Wrist Servo]
    C --> I[Gripper Servo]
    J[5V 5A SMPS] -->|Servo Power| C
```

## Project Structure

```text
ESP32-Robotic-Arm/
├── ESP32_Firmware/
│   └── robot_arm.ino
│
├── Flutter_App/
│   ├── android/
│   ├── assets/
│   ├── lib/
│   ├── pubspec.yaml
│   └── pubspec.lock
│
├── Documentation/
│   ├── Hardware_Connections.md
│   ├── Software_Setup.md
│   ├── Working_Principle.md
│   ├── Bill_of_Materials.md
│   ├── App_Features.md
│   ├── Testing_and_Validation.md
│   └── Future_Scope.md
│
├── Images/
├── Videos/
└── README.md
```

## Project Demonstrations

### Robotic Arm Hardware Demo

[▶ Watch Working Arm Demo](Videos/Working%20arm.mp4)

### Flutter Mobile Application Demo

[▶ Watch Flutter App Demo](Videos/flutter_app_demo.mp4)

## Project Gallery

### Robotic Arm

![Robotic Arm](Images/Arm%20picture.jpg)

### Project Cover

![Project Cover](Images/Arm_Cover.png)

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
- [x] Flutter mobile application
- [x] Manual potentiometer control
- [x] Wireless servo control
- [x] Project images and videos
- [x] Technical documentation
- [x] Hardware assembly and testing

## Future Improvements

- AI-based object detection
- Autonomous pick-and-place operation
- Inverse kinematics
- ROS 2 integration
- Computer vision-based object tracking
- Advanced robotic motion planning

---

**Project:** 5-DOF Robotic Arm with Gripper  
**Controller:** ESP32  
**Servo Driver:** PCA9685  
**Mobile Application:** Flutter  
**Manual Control:** Five Physical Potentiometers
