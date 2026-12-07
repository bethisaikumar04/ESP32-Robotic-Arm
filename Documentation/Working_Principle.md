# Working Principle

## Overview

The 5-DOF Robotic Arm with Gripper uses an ESP32 microcontroller and a PCA9685 PWM servo driver to control six servo motors. The system supports manual control using physical potentiometers and app-based control using a Flutter mobile application.

## 1. Manual Control Mode

- Five physical potentiometers are connected to ESP32 analog input pins.
- Each potentiometer controls one joint: Base, Shoulder, Elbow, Arm or Wrist.
- The ESP32 reads the analog values and converts them into servo angles.
- The PCA9685 generates PWM signals to position the corresponding servos.
- The gripper remains controllable through the mobile application.

## 2. App Control Mode

- The ESP32 creates a Wi-Fi access point named `RobotArm`.
- The Flutter application connects to the ESP32 through Wi-Fi.
- The application sends joint-angle commands to the ESP32.
- The ESP32 processes the commands and updates the servo positions through the PCA9685.
- All five arm joints and the gripper can be controlled through the application.

## 3. Servo Motor Control

The PCA9685 operates at I2C address `0x40` and controls six servo channels.

| Channel | Joint |
|---|---|
| 0 | Base |
| 1 | Shoulder |
| 2 | Elbow |
| 3 | Arm |
| 4 | Wrist |
| 5 | Gripper |

The first five joints have an operating range of 0–120°, while the gripper has a range of 0–30°.

## 4. Position Memory and Playback

The system provides app controls for reading the current pose, saving positions and playing back recorded movements. These features allow the arm to reproduce a sequence of saved positions.

Saved poses are stored temporarily in ESP32 RAM and are cleared when the ESP32 restarts or loses power.

## 5. Power Supply

A 5V 5A SMPS supplies power to the servo motors through the PCA9685 servo power terminal. The ESP32 is powered separately through USB. Both power supplies share a common ground.

## Conclusion

The system combines potentiometer-based manual control, wireless app-based operation and programmed position playback to provide flexible control of a 5-DOF robotic arm with an independently controlled gripper.
