import 'dart:async';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const RoboArmApp());
}

class RoboArmApp extends StatelessWidget {
  const RoboArmApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RoboArm Pro',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const RobotControllerPage(),
    );
  }
}

class RobotControllerPage extends StatefulWidget {
  const RobotControllerPage({super.key});

  @override
  State<RobotControllerPage> createState() => _RobotControllerPageState();
}

class _RobotControllerPageState extends State<RobotControllerPage> {
  static const String baseUrl = 'http://192.168.4.1';

  final List<String> servoNames = [
    'Base',
    'Shoulder',
    'Elbow',
    'Arm',
    'Wrist',
    'Gripper',
  ];

  final List<double> homeAngles = [90, 60, 90, 0, 90, 0];

  List<double> angles = [90, 60, 90, 0, 90, 0];

  bool connected = false;
  bool appMode = true;
  bool busy = false;

  String statusMessage = 'Connect to RobotArm Wi-Fi';

  final Map<int, int> pendingAngles = {};
  Timer? sliderTimer;
  bool sendingSliderCommand = false;

  int maxAngle(int index) => index == 5 ? 30 : 120;

  Future<String> request(String path) async {
    final response = await http
        .get(Uri.parse('$baseUrl$path'))
        .timeout(const Duration(seconds: 4));

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception(response.body);
    }

    return response.body;
  }

  Future<void> testConnection() async {
    setState(() {
      busy = true;
      statusMessage = 'Checking connection...';
    });

    try {
      await request('/status');

      if (!mounted) return;
      setState(() {
        connected = true;
        statusMessage = 'ESP32 Connected';
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        connected = false;
        statusMessage = 'Not connected. Join RobotArm Wi-Fi first.';
      });
    } finally {
      if (mounted) {
        setState(() => busy = false);
      }
    }
  }

  Future<bool> runAction(String path, String successMessage) async {
    try {
      final result = await request(path);

      if (!mounted) return false;

      setState(() {
        connected = true;
        statusMessage = result.isNotEmpty ? result : successMessage;
      });

      return true;
    } catch (error) {
      if (!mounted) return false;

      setState(() {
        connected = false;
        statusMessage = 'Command failed. Check Wi-Fi.';
      });

      return false;
    }
  }

  // Queue slider changes so the ESP32 is not flooded
  // with requests while a slider is moving.
  void queueAngle(int channel, int angle) {
    if (!appMode && channel != 5) {
      return;
    }

    pendingAngles[channel] = angle;

    sliderTimer ??= Timer.periodic(
      const Duration(milliseconds: 80),
      (_) => sendPendingAngle(),
    );
  }

  Future<void> sendPendingAngle() async {
    if (sendingSliderCommand || pendingAngles.isEmpty) {
      return;
    }

    final channel = pendingAngles.keys.first;
    final angle = pendingAngles.remove(channel)!;

    sendingSliderCommand = true;

    try {
      await request('/set?ch=$channel&a=$angle');

      if (mounted) {
        setState(() {
          connected = true;
          statusMessage = '${servoNames[channel]}: $angle°';
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          connected = false;
          statusMessage = 'Slider command failed. Check Wi-Fi.';
        });
      }
    } finally {
      sendingSliderCommand = false;

      if (pendingAngles.isEmpty) {
        sliderTimer?.cancel();
        sliderTimer = null;
      }
    }
  }

  Future<void> changeMode(bool selectAppMode) async {
    if (busy) return;

    setState(() => busy = true);

    final mode = selectAppMode ? 'app' : 'manual';
    final success = await runAction(
      '/mode?m=$mode',
      selectAppMode ? 'App Mode' : 'Manual Mode',
    );

    if (!mounted) return;

    setState(() {
      if (success) {
        appMode = selectAppMode;
        statusMessage = selectAppMode
            ? 'App Mode enabled'
            : 'Manual Mode enabled';
      }
      busy = false;
    });
  }

  Future<void> goHome() async {
    if (busy) return;

    setState(() => busy = true);

    final success = await runAction('/home', 'Home position reached');

    if (!mounted) return;

    if (success) {
      setState(() {
        angles = List<double>.from(homeAngles);
        pendingAngles.clear();
      });
    }

    setState(() => busy = false);
  }

  Future<void> readPose() async {
    if (busy) return;

    setState(() => busy = true);

    await runAction('/read', 'Pose saved');

    if (mounted) {
      setState(() => busy = false);
    }
  }

  Future<void> playback() async {
    if (busy) return;

    setState(() => busy = true);

    await runAction('/play', 'Playback command sent');

    if (mounted) {
      setState(() => busy = false);
    }
  }

  Future<void> clearSavedPoses() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear saved positions?'),
        content: const Text(
          'This deletes all saved poses from ESP32 memory. '
          'It does not move the robot arm.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('CANCEL'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('CLEAR'),
          ),
        ],
      ),
    );

    if (confirm != true || !mounted || busy) return;

    setState(() => busy = true);

    await runAction('/clear', 'Saved positions cleared');

    if (mounted) {
      setState(() => busy = false);
    }
  }

  Widget buildServoSlider(int index) {
    final limit = maxAngle(index);

    // Manual Mode: only the gripper's app slider is active.
    final enabled = appMode || index == 5;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    servoNames[index],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Text(
                  '${angles[index].round()}°',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Slider(
              value: angles[index].clamp(0, limit).toDouble(),
              min: 0,
              max: limit.toDouble(),
              divisions: limit,
              label: '${angles[index].round()}°',
              onChanged: enabled
                  ? (value) {
                      setState(() {
                        angles[index] = value;
                      });

                      queueAngle(index, value.round());
                    }
                  : null,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [const Text('0°'), Text('$limit°')],
            ),
          ],
        ),
      ),
    );
  }

  Widget actionButton(String label, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: busy ? null : onPressed,
      child: Text(label),
    );
  }

  @override
  void dispose() {
    sliderTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RoboArm Pro'),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'Refresh connection',
            onPressed: busy ? null : testConnection,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(14),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          connected ? Icons.wifi : Icons.wifi_off,
                          color: connected ? Colors.green : Colors.red,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            statusMessage,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text('Wi-Fi: RobotArm  •  IP: 192.168.4.1'),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: busy ? null : testConnection,
                        child: const Text('CHECK CONNECTION'),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'CONTROL MODE',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),

            const SizedBox(height: 8),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: busy ? null : () => changeMode(true),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: appMode ? Colors.blue : null,
                      foregroundColor: appMode ? Colors.white : null,
                    ),
                    child: const Text('APP MODE'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: busy ? null : () => changeMode(false),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: !appMode ? Colors.blue : null,
                      foregroundColor: !appMode ? Colors.white : null,
                    ),
                    child: const Text('MANUAL MODE'),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 6),

            Text(
              appMode
                  ? 'All six sliders are enabled.'
                  : 'Five physical knobs control the joints. '
                        'Use the app slider for the gripper.',
              style: const TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 10),

            const Text(
              'SERVO CONTROL',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),

            ...List.generate(6, (index) => buildServoSlider(index)),

            const SizedBox(height: 12),

            const Text(
              'POSE MEMORY',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),

            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                actionButton('HOME', goHome),
                actionButton('READ', readPose),
                actionButton('PLAYBACK', playback),
                actionButton('CLEAR SAVED POSITIONS', clearSavedPoses),
              ],
            ),

            const SizedBox(height: 18),

            const Text(
              'Manual Mode: app control is restricted to '
              'the gripper. Gripper range: 0–30°. '
              'Other joint ranges: 0–120°.',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
