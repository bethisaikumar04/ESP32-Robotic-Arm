# 🤖 ESP32-Based 5-DOF Robotic Arm with Gripper

## 📌 Project Overview

A 5-DOF robotic arm with an independently controlled gripper, developed using ESP32, PCA9685 servo driver and a Flutter-based mobile application.

The system supports wireless control, manual operation, position memory and playback of previously saved movements.

## ⚙️ Hardware Components

- ESP32 Development Board
- PCA9685 16-Channel Servo Driver
- 3 × MG996R Metal Gear Servo Motors
- 3 × SG90 Servo Motors
- 5 × Potentiometers
- 5V 5A SMPS
- Robotic Arm Frame

## 💻 Software & Technologies

- Arduino IDE
- Flutter
- Dart
- C++
- ESP32 Wi-Fi
- HTTP Communication
- GitHub

## 🚀 Key Features

1. **Mobile App Control** – Control all six servo actuators using a Flutter application.
2. **Manual Control** – Five physical potentiometers control the five positioning axes.
3. **Gripper Control** – Independently control gripper opening and closing.
4. **Home Position** – Return all actuators to predefined positions.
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
│   └── robot_arm_5DOF.ino
│
├── lib/
├── android/
├── assets/
├── pubspec.yaml
├── pubspec.lock
│
└── README.md
```

## 🏗️ System Architecture

```text
Flutter Mobile Application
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
    6 Servo Actuators
          |
          v
    Robotic Arm Movement
```

## 🔄 Working Principle

1. User sends commands through the Flutter application.
2. ESP32 receives commands through its Wi-Fi HTTP server.
3. ESP32 processes the requested joint angles.
4. PCA9685 generates PWM signals for the servo motors.
5. Five positioning axes control the robotic arm movement.
6. The sixth servo independently operates the gripper.
7. Saved poses can be replayed using the playback function.

## 🔌 Hardware Connections

### ESP32 to PCA9685

| ESP32 | PCA9685 |
|---|---|
| GPIO 21 | SDA |
| GPIO 22 | SCL |
| 3.3V | VCC |
| GND | GND |

### Servo Connections

| PCA9685 Channel | Servo | Function |
|---|---|---|
| 0 | MG996R | Base |
| 1 | MG996R | Shoulder |
| 2 | MG996R | Elbow |
| 3 | SG90 | Arm |
| 4 | SG90 | Wrist |
| 5 | SG90 | Gripper |

### ⚡ Power Supply – SMPS

**Power Supply Specifications:**
- Type: Switched Mode Power Supply
- Input Voltage: 230V AC
- Output Voltage: 5V DC
- Output Current: 5A
- Output Power: 25W

**SMPS Connections:**

| SMPS Terminal | Connection |
|---|---|
| L | AC Live |
| N | AC Neutral |
| Earth | Protective Earth |
| +V | PCA9685 Servo Power V+ |
| -V | Common GND |

**Power Distribution:**
- SMPS supplies external 5V power to the servo motors through PCA9685.
- ESP32 is powered separately through USB.
- ESP32, PCA9685 and SMPS negative share a common ground.

**Safety:** Disconnect mains power before making connections. Keep AC terminals insulated and enclosed.

## 🎮 Operating Modes

### 1. App Mode
- Control all six servo actuators through the Flutter mobile application.
- Adjust joint angles using app sliders.
- Send commands wirelessly through ESP32 Wi-Fi.

### 2. Manual Mode
- Five physical potentiometers control the first five servo motors.
- The gripper remains controllable through the Flutter application.
- Potentiometer filtering reduces unwanted movements.

### 3. Home Mode
- Returns all six actuators to predefined home angles.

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

## 🔧 Development Status

- [x] ESP32 firmware development
- [x] Flutter application development
- [x] Wi-Fi communication
- [x] Servo control logic
- [x] Pose recording and playback
- [x] Physical robotic arm assembly
- [x] Hardware testing

## 🎯 Future Improvements

- Real-time joint position monitoring
- Improved motion control
- Object detection integration
- Autonomous pick-and-place operation

## 👨‍💻 Project

Developed as a Robotics and Automation engineering project.
