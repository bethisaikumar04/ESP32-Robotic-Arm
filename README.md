# 🤖 ESP32-Based 6-DOF Robotic Arm

## 📌 Project Overview

A 6-DOF robotic arm developed using ESP32, PCA9685 servo driver and a Flutter-based mobile application.

The system supports wireless control, manual operation, position memory and playback of previously saved movements.

## ⚙️ Hardware Components

- ESP32 Development Board
- PCA9685 16-Channel Servo Driver
- 3 × MG996R Metal Gear Servo Motors
- 3 × SG90 Servo Motors
- 5 × Potentiometers
- OLED Display (if integrated)

## 💻 Software & Technologies

- Arduino IDE
- Flutter
- Dart
- C++
- ESP32 Wi-Fi
- HTTP Communication
- GitHub

## 🚀 Key Features

1. **Mobile App Control** – Control the robotic arm using a Flutter application.
2. **Manual Control** – Physical potentiometers control five servo joints.
3. **Gripper Control** – Independently control the gripper.
4. **Home Position** – Return all joints to predefined positions.
5. **Position Memory** – Save up to 20 robotic arm poses.
6. **Playback** – Replay saved movements sequentially.
7. **Wireless Communication** – ESP32 creates its own Wi-Fi access point.

## 📡 Communication

- Wi-Fi Access Point: RobotArm
- Communication Protocol: HTTP
- ESP32 IP Address: 192.168.4.1
- Servo Driver I2C Address: 0x40

## 📂 Project Structure

```text
ESP32-Robotic-Arm/
│
├── ESP32_Firmware/
│   └── robot_arm.ino
│
├── lib/
├── android/
├── assets/
├── pubspec.yaml
├── pubspec.lock
│
└── README.md
```

## 🔧 Development Status

- [x] ESP32 firmware development
- [x] Flutter application development
- [x] Wi-Fi communication
- [x] Servo control logic
- [x] Pose recording and playback
- [x] Physical robotic arm assembly
- [x] Complete hardware testing

## 🎯 Future Improvements

- Real-time joint position monitoring
- Improved motion control
- Object detection integration
- Autonomous pick-and-place operation

## 👨‍💻 Project

Developed as a Robotics and Automation engineering project.

## 🏗️ System Architecture

```text
**Flutter Mobile Application
          |
          | Wi-Fi (HTTP)
          |
         ESP32
          |
          | I2C
          |
       PCA9685
          |
          | PWM Signals
          |
    6 Servo Motors
          |
          v
    Robotic Arm Movement
```

## 🔄 Working Principle

1. User sends commands through the Flutter application.
2. ESP32 receives commands through its Wi-Fi HTTP server.
3. ESP32 processes the requested joint angles.
4. PCA9685 generates PWM signals for the servo motors.
5. Servo motors move the robotic arm accordingly.
6. Saved poses can be replayed using the playback function.

## 🔌 Hardware Connections

| Component | Connection |
|---|---|
| ESP32 SDA | GPIO 21 |
| ESP32 SCL | GPIO 22 |
| PCA9685 VCC | 3.3V |
| PCA9685 GND | Common GND |
| Servo 1 | PCA9685 Channel 0 |
| Servo 2 | PCA9685 Channel 1 |
| Servo 3 | PCA9685 Channel 2 |
| Servo 4 | PCA9685 Channel 3 |
| Servo 5 | PCA9685 Channel 4 |
| Servo 6 | PCA9685 Channel 5 |

**Servo Configuration:**
- Base: MG996R
- Shoulder: MG996R
- Elbow: MG996R
- Arm: SG90
- Wrist: SG90
- Gripper: SG90

**Note:** Servo power is supplied through an external 5V power supply. Ensure a common ground between ESP32, PCA9685 and the servo supply.

### ⚡ Power Supply – SMPS

**Power Supply Specifications:**
- Type: Switched Mode Power Supply (SMPS)
- Input Voltage: 230V AC
- Output Voltage: 5V DC
- Output Current: 5A
- Output Power: 25W

**SMPS Terminal Connections:**

| SMPS Terminal | Connection |
|---|---|
| L | AC Live |
| N | AC Neutral |
| Earth (⏚) | Protective Earth |
| +V | PCA9685 V+ (Servo Power) |
| -V | PCA9685 GND |

**Power Distribution:**
- SMPS supplies 5V power to the servo motors through PCA9685.
- ESP32 is powered separately through USB.
- ESP32 GND and SMPS negative (−V) must share a common ground through the PCA9685 GND connection.

**Safety:** AC input wiring must be properly insulated and enclosed. Disconnect mains power before making connections.

## 🎮 Operating Modes

### 1. App Mode
- Control all six servo motors through the Flutter mobile application.
- Adjust joint angles using app sliders.
- Send commands wirelessly through ESP32 Wi-Fi.

### 2. Manual Mode
- Five physical potentiometers control the first five servo motors.
- The gripper remains controllable through the Flutter application.
- Potentiometer filtering reduces unwanted movements.

### 3. Home Mode
- Returns all six servos to predefined home angles.

### 4. Position Memory & Playback
- Save up to 20 different robotic arm poses.
- Replay saved poses sequentially.
- Stop playback when required.

## 📐 Servo Angle Limits

| Joint | Angle Range |
|---|---:|
| Base | 0°–120° |
| Shoulder | 0°–120° |
| Elbow | 0°–120° |
| Arm | 0°–120° |
| Wrist | 0°–120° |
| Gripper | 0°–30° |
