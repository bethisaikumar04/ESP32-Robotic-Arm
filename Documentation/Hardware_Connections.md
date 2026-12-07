# Hardware Connections

## Main Components

- ESP32 Development Board
- PCA9685 16-Channel PWM Servo Driver
- 3 × MG996R Metal Gear Servos
- 3 × SG90 Plastic Gear Servos
- 5 × 10kΩ Potentiometers
- 5V 5A SMPS
- USB cable for ESP32 power and programming

## ESP32 to PCA9685 Connections

| ESP32 | PCA9685 |
|---|---|
| 3.3V | VCC |
| GND | GND |
| GPIO 21 | SDA |
| GPIO 22 | SCL |

## Potentiometer Connections

Five potentiometers provide manual control of the five arm joints.

| Potentiometer | Middle Pin (Wiper) | Outer Pins |
|---|---|---|
| Pot 1 – Base | GPIO 32 | 3.3V and GND |
| Pot 2 – Shoulder | GPIO 33 | 3.3V and GND |
| Pot 3 – Elbow | GPIO 34 | 3.3V and GND |
| Pot 4 – Arm | GPIO 35 | 3.3V and GND |
| Pot 5 – Wrist | GPIO 36 | 3.3V and GND |

The two outer terminals connect to 3.3V and GND. Reversing them changes the direction of rotation.

## Servo Connections

| PCA9685 Channel | Servo |
|---|---|
| Channel 0 | Base |
| Channel 1 | Shoulder |
| Channel 2 | Elbow |
| Channel 3 | Arm |
| Channel 4 | Wrist |
| Channel 5 | Gripper |

## Power Supply Connections

- SMPS +5V → PCA9685 V+
- SMPS GND → PCA9685 GND
- ESP32 powered separately through USB.
- ESP32 GND and SMPS GND must be connected together.

**Important:** The SMPS supplies power to the servos through the PCA9685 V+ terminal. Do not connect the SMPS 5V output to the PCA9685 logic VCC.
