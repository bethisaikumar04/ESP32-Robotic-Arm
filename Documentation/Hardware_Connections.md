# Hardware Connections

## Main Components
- ESP32 Development Board
- PCA9685 16-Channel Servo Driver
- 3 × MG996R Metal Gear Servos
- 3 × SG90 Plastic Gear Servos
- 5V 5A SMPS

## ESP32 to PCA9685

| ESP32 | PCA9685 |
|---|---|
| 3.3V | VCC |
| GND | GND |
| GPIO 21 (SDA) | SDA |
| GPIO 22 (SCL) | SCL |

## Power Supply
- SMPS +5V → PCA9685 V+
- SMPS GND → PCA9685 GND
- ESP32 powered separately through USB.
- ESP32 GND and servo supply GND must be common.
