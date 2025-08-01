import 'dart:async';

import 'package:eduexplore_app/controller/music_controller.dart';
import 'package:eduexplore_app/core/back_ground_page.dart';
import 'package:eduexplore_app/view/dashboard/dashboard_screen.dart';
import 'package:eduexplore_app/view/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  const AndroidInitializationSettings initializationSettingsAndroid =
      AndroidInitializationSettings('@mipmap/ic_launcher');

  const InitializationSettings initializationSettings = InitializationSettings(
    android: initializationSettingsAndroid,
  );

  await flutterLocalNotificationsPlugin.initialize(initializationSettings);

  Get.put(MusicController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'EduExplore',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const RootScreen(),
    );
  }
}

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  Timer? playTimer;

  @override
  void initState() {
    super.initState();
    Get.find<MusicController>().initMusic();
    _startPlayTimeMonitoring();
  }

  void _startPlayTimeMonitoring() async {
    final prefs = await SharedPreferences.getInstance();
    final isNotificationEnabled = prefs.getBool('notifikasi_on') ?? false;

    if (isNotificationEnabled) {
      playTimer?.cancel();
      playTimer = Timer(const Duration(minutes: 30), () {
        _showPlayTimeNotification();
      });
    }
  }

  void _showPlayTimeNotification() async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'play_time_channel',
          'Waktu Bermain',
          channelDescription: 'Pengingat jika bermain lebih dari 30 menit',
          importance: Importance.max,
          priority: Priority.high,
          ticker: 'ticker',
        );

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
    );

    await flutterLocalNotificationsPlugin.show(
      0,
      'Waktu Bermain',
      'Kamu sudah bermain lebih dari 30 menit!',
      notificationDetails,
    );
  }

  Future<Widget> _decideStartScreen() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getInt('user_id');

    if (userId != null) {
      return BackgroundPage(child: DashboardScreen());
    } else {
      return SplashScreen();
    }
  }

  @override
  void dispose() {
    playTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Widget>(
      future: _decideStartScreen(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        return snapshot.data!;
      },
    );
  }
}
