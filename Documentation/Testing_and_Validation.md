# Testing and Validation

## 1. ESP32 Controller Testing
- Verified ESP32 startup and Wi-Fi access point operation.
- Confirmed communication with the Flutter application.
- Verified PCA9685 I2C communication.

## 2. Manual Control Testing
- Tested all five potentiometers.
- Verified individual control of Base, Shoulder, Elbow, Arm and Wrist.
- Checked that the gripper remains controllable through the app in Manual Mode.

## 3. App Control Testing
- Tested all six servo controls through the Flutter application.
- Verified switching between Manual Mode and App Mode.
- Tested the predefined Home position.

## 4. Position Memory Testing
- Tested current pose reading.
- Tested saving arm positions.
- Tested playback of saved positions.
- Tested clearing saved positions.

## 5. Servo and Power Testing
- Checked the movement of all six servo motors.
- Verified the 5V 5A SMPS supply to the servo driver.
- Checked common ground between ESP32 and servo power supply.

## 6. Validation Summary

| Test | Expected Result |
|---|---|
| ESP32 Wi-Fi | Access point available |
| Potentiometer control | Five joints respond |
| App control | Six servos respond |
| Mode switching | Manual and App modes operate |
| Home command | Arm moves to predefined pose |
| Pose playback | Saved positions replay |
| Gripper control | App controls gripper |

## Conclusion

The testing process verifies the main hardware, wireless communication, manual control, app-based operation and position-memory features of the robotic arm.
