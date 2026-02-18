import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:just_audio/just_audio.dart';
import 'package:mechanic/screens/Notification/notification_module.dart';
import 'package:mechanic/screens/splash/Splash.dart';
import 'package:mechanic/widgets/Strings.dart';
import 'package:mechanic/widgets/theme.dart';
import 'package:mechanic/widgets/themeUtil.dart';
import 'package:toastification/toastification.dart';

import 'firebase_options.dart';
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await NotificationModule.initializeNotifications();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    final brightness = View.of(context).platformDispatcher.platformBrightness;
    TextTheme textTheme = createTextTheme(context, "Poppins", "Righteous");
    MaterialTheme theme = MaterialTheme(textTheme);
    return ToastificationWrapper(
        config: ToastificationConfig(
        maxTitleLines: 2,
        maxDescriptionLines: 6,
        marginBuilder: (context, alignment) =>
    const EdgeInsets.fromLTRB(0, 16, 0, 110),
    ),
    child:GetMaterialApp(
      title: Strings.appName,
      debugShowCheckedModeBanner: false,
      theme: brightness != Brightness.light ? theme.light() : theme.light(),
      home: const SplashScreen(),
    ));
  }
}
