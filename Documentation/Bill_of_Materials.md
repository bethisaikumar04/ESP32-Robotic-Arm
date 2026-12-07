# Bill of Materials (BOM)

| S.No. | Component | Quantity | Purpose |
|---:|---|---:|---|
| 1 | ESP32 Development Board | 1 | Main controller and Wi-Fi communication |
| 2 | PCA9685 16-Channel PWM Servo Driver | 1 | Controls all six servo motors |
| 3 | MG996R Metal Gear Servo | 3 | Drives high-load arm joints |
| 4 | SG90 Plastic Gear Servo | 3 | Drives lightweight arm joints |
| 5 | 10kΩ Potentiometer | 5 | Manual control of five arm joints |
| 6 | 5V 5A SMPS | 1 | External power supply for servos |
| 7 | USB Cable | 1 | ESP32 programming and power |
| 8 | Jumper Wires | As required | Electrical connections |
| 9 | Robotic Arm Mechanical Structure | 1 set | Physical arm frame and links |
| 10 | Gripper Mechanism | 1 | Object gripping |

## Software Requirements

- Arduino IDE
- ESP32 Board Package
- Adafruit PWM Servo Driver Library
- Flutter SDK
- Android Studio
- Visual Studio Code

## Power Supply Details

- SMPS output: 5V DC, 5A
- Servo power is supplied through the PCA9685 V+ terminal.
- ESP32 is powered separately through USB.
- Common ground is maintained between ESP32 and the servo power supply.

## Notes

- Five potentiometers provide manual control of Base, Shoulder, Elbow, Arm and Wrist.
- The Gripper is controlled through the Flutter mobile application.
- The system uses six servo motors in total.
