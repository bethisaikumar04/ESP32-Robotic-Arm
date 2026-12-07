# Working Principle

## Project Overview
This project is a 5-DOF robotic arm with an independently controlled gripper, operated through a Flutter mobile application.

## Working Principle
1. The user selects servo movements in the Flutter app.
2. Commands are transmitted wirelessly through Wi-Fi.
3. The ESP32 receives and processes the commands.
4. The ESP32 communicates with the PCA9685 using I2C.
5. The PCA9685 generates PWM signals to control the six servo motors.
6. The robotic arm performs the requested movement and gripping operation.

## Main Features
- Wireless control through a mobile application
- Five degrees of freedom
- Independent gripper control
- Six servo motors
- PCA9685-based servo control
- External 5V 5A power supply

## Future Improvements
- Position memory and playback
- Object detection using a camera
- Autonomous pick-and-place operation
