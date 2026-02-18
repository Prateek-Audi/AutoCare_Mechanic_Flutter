// import 'dart:convert';
// import 'dart:io';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:just_audio/just_audio.dart';
// import 'package:path_provider/path_provider.dart';
//
// import '../../controller/home_controller.dart';
// import '../../widgets/AppColors.dart';
// import '../../widgets/CustomButton.dart';
// import '../../widgets/CustomText.dart';
// import 'NotificationScreen.dart';
//
// AudioPlayer player = AudioPlayer();
//
// class NotificationModule {
//   static final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
//   FlutterLocalNotificationsPlugin();
//
//   static Future<void> initializeNotifications() async {
//
//     await FirebaseService.initializeLocalNotifications(_flutterLocalNotificationsPlugin);
//     FirebaseService.listenToMessages();
//
//   }
//
//   static Future<void> showNotification({
//     required String title,
//     required String message,
//     String? sound = 'notification',
//     List<AndroidNotificationAction>? actions,
//   }) async {
//     final id = DateTime.now().millisecondsSinceEpoch ~/ 1000;
//
//     final androidDetails = AndroidNotificationDetails(
//       'channel_id',
//       'Notifications',
//       importance: Importance.high,
//       priority: Priority.high,
//       playSound: true,
//       sound: sound != null ? RawResourceAndroidNotificationSound(sound) : null,
//       icon: '@drawable/playstore',
//       actions: actions,
//     );
//
//     final details = NotificationDetails(android: androidDetails);
//
//     await _flutterLocalNotificationsPlugin.show(
//       id,
//       title.isEmpty ? 'No Title' : title,
//       message.isEmpty ? 'No Message' : message,
//       details,
//     );
//   }
//
//   static Future<String> downloadAndSaveFile(String url, String fileName) async {
//     final directory = await getApplicationDocumentsDirectory();
//     final filePath = '${directory.path}/$fileName';
//     final response = await http.get(Uri.parse(url));
//     await File(filePath).writeAsBytes(response.bodyBytes);
//     return filePath;
//   }
//
//   static Future<String?> getFCMToken() async {
//     final messaging = FirebaseMessaging.instance;
//     return await messaging.getToken();
//   }
// }
//
// class FirebaseService {
//   static final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
//
//   static Future<void> initializeLocalNotifications(
//       FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin) async {
//     const initializationSettings = InitializationSettings(
//       android: AndroidInitializationSettings('@drawable/playstore'),
//       iOS: DarwinInitializationSettings(),
//     );
//
//     await flutterLocalNotificationsPlugin.initialize(initializationSettings,
//         onDidReceiveNotificationResponse: _handleNotificationResponse);
//
//     await _firebaseMessaging.setForegroundNotificationPresentationOptions(
//       alert: true,
//       badge: true,
//       sound: true,
//     );
//   }
//
//   static Future<void> listenToMessages() async {
//     // Initial message when app is launched from terminated state
//     FirebaseMessaging.instance.getInitialMessage().then((RemoteMessage? message) {
//       debugPrint("notification---$message");
//       if (message != null) {
//         if (message.data['type'] == 'incomingBooking') {
//           if (!player.playing) { // Prevent multiple instances from playing
//             play(LoopMode.all);
//           }
//           showIncomingServiceDialog(message.data);
//         } else {
//           print('Initial Message: ${message.data}');
//           _handleNotificationResponse(NotificationResponse(
//             payload: jsonEncode(message.data),
//             notificationResponseType: NotificationResponseType
//                 .selectedNotificationAction,
//           ));
//         }
//       }
//     });
//
//     // Foreground messages
//     FirebaseMessaging.onMessage.listen((message) {
//       print('Foreground Message: ${message.data}');
//       if (message.data['type'] != null && message.data['type'] == 'incomingBooking') {
//         play(LoopMode.all);
//         showIncomingServiceDialog(message.data);
//       } else {
//         play(LoopMode.off);
//         NotificationModule.showNotification(
//           title: message.notification?.title ?? 'New Notification',
//           message: message.notification?.body ?? 'You have a new message',
//         );
//       }
//     });
//
//     // Background messages
//     FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
//
//     // Message when app is opened via notification
//     FirebaseMessaging.onMessageOpenedApp.listen((message) {
//       print('Opened App from Notification: ${message.data}');
//       if(message.data.isNotEmpty){
//         _handleNotificationResponse(NotificationResponse(
//           payload: jsonEncode(message.data),
//           notificationResponseType: NotificationResponseType.selectedNotificationAction,
//         ));
//       }
//     });
//   }
//
//   static void showIncomingServiceDialog(Map<String, dynamic> data) {
//     var controller = Get.put(HomeController());
//
//     if(data.isNotEmpty){
//       Get.dialog(
//         Dialog(
//           child: Container(
//             height: 300,
//             padding: const EdgeInsets.symmetric(horizontal: 5),
//             alignment: Alignment.center,
//             decoration: const BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.all(Radius.circular(20)),
//             ),
//             child: Padding(
//               padding: const EdgeInsets.all(30.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Align(
//                     alignment: Alignment.center,
//                     child: CustomText(
//                       text: 'Incoming Booking',
//                       fontWeight: FontWeight.w600,
//                       fontSize: 16,
//                     ),
//                   ),
//                   const SizedBox(height: 15),
//                   CustomText(
//                     text: "Car Type - ${data['vehicleType']}".toUpperCase(),
//                     align: TextAlign.center,
//                     maxLine: 2,
//                     fontSize: 14,
//                     fontWeight: FontWeight.w800,
//                   ),
//                   const SizedBox(height: 20),
//                   SizedBox(
//                     height: 25,
//                     child: ListTile(
//                       leading: const CustomText(
//                         text: "Name",
//                         align: TextAlign.center,
//                         maxLine: 2,
//                         fontSize: 14,
//                         color: Colors.grey,
//                       ),
//                       title: CustomText(
//                         text: data['name'] ?? 'Unknown',
//                         align: TextAlign.center,
//                         maxLine: 2,
//                         fontSize: 14,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                   SizedBox(
//                     height: 25,
//                     child: ListTile(
//                       leading: const CustomText(
//                         text: "Address",
//                         align: TextAlign.center,
//                         maxLine: 2,
//                         fontSize: 14,
//                         color: Colors.grey,
//                       ),
//                       title: CustomText(
//                         text: data['address'] ?? 'Unknown Address',
//                         align: TextAlign.center,
//                         maxLine: 2,
//                         fontSize: 14,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 30),
//                   Obx(
//                         () => Row(
//                       children: [
//                         Expanded(
//                           child: CustomButton(
//                             cornerRadius: 25,
//                             width: 100,
//                             height: 36,
//                             borderColor: AppColors.primary,
//                             textStyle: const TextStyle(
//                                 color: AppColors.whiteColor,
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w500),
//                             backgroundColor: AppColors.primary,
//                             isLoading: controller.isAccepting.value,
//                             onPressed: () {
//                               player.dispose();
//                               if (data['_id'] != null && data['bookingType'] != null) {
//                                 controller.confirmRequest(
//                                     data['_id'], data['bookingType'], 'accept');
//                                 Get.back();
//                               }else{
//                                 Get.back();
//                               }
//                             },
//                             title: "Accept",
//                           ),
//                         ),
//
//                         Expanded(
//                           child: CustomButton(
//                             cornerRadius: 25,
//                             width: 100,
//                             height: 36,
//                             borderColor: AppColors.primary,
//                             textStyle: const TextStyle(
//                                 color: AppColors.blackColor,
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w500),
//                             backgroundColor: AppColors.whiteColor,
//                             isLoading: controller.isDecline.value,
//                             onPressed: () {
//                               player.dispose();
//                               if (data['_id'] != null && data['bookingType'] != null) {
//                                 controller.confirmRequest(
//                                     data['_id'], data['bookingType'], 'decline');
//                                 Get.back();
//                               }
//                             },
//                             title: "Decline",
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//         barrierDismissible: false,
//       );
//
//     }
//   }
//
//   static void _handleNotificationResponse(NotificationResponse response) {
//     if (response.payload != null) {
//       final data = jsonDecode(response.payload!);
//       print("Notification Payload: $data");
//       if (data['type'] == 'incomingBooking') {
//         if (!player.playing) { // Prevent multiple instances from playing
//           play(LoopMode.all);
//         }
//         showIncomingServiceDialog(data);
//       } else {
//         Get.to(() => NotificationScreen());
//       }
//     }
//   }
//
//   static Future<void> play(LoopMode mode) async {
//     await player.dispose(); // Stop any previous playback
//     await player.setLoopMode(LoopMode.off); // Reset loop mode
//
//     if (mode == LoopMode.all) {
//       await player.setAsset('assets/sound/bell.mp3');
//     } else {
//       await player.setAsset('assets/sound/notification.mp3');
//     }
//     player.setLoopMode(mode);
//     player.play();
//   }
// }
//
// @pragma('vm:entry-point')
// Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   await Firebase.initializeApp();
//   NotificationModule.showNotification(
//     title: message.notification?.title ?? 'Background Notification',
//     message: message.notification?.body ?? 'You have a new message',
//   );
//   print("Handling a background message: ${message.messageId}");
// }
import 'dart:convert';
import 'dart:io';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../controller/home_controller.dart';
import '../../widgets/AppColors.dart';
import '../../widgets/CustomText.dart';
import 'NotificationScreen.dart';
import '../../widgets/CustomButton.dart';
import 'dart:convert';
import 'dart:io';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../controller/home_controller.dart';
import '../../widgets/AppColors.dart';
import '../../widgets/CustomText.dart';
import '../../widgets/CustomButton.dart';
import 'NotificationScreen.dart';

AudioPlayer player = AudioPlayer();
bool isDialogShowing = false;
Set<String> handledBookingIds = {};

class NotificationModule {
  static final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  static Future<void> initializeNotifications() async {
    await FirebaseService.initializeLocalNotifications(_flutterLocalNotificationsPlugin);
    FirebaseService.listenToMessages();
  }

  static Future<void> showNotification({
    required String title,
    required String message,
    String? sound = 'notification',
    List<AndroidNotificationAction>? actions,
  }) async {
    final id = DateTime.now().millisecondsSinceEpoch ~/ 1000;

    final androidDetails = AndroidNotificationDetails(
      'channel_id',
      'Notifications',
      importance: Importance.high,
      priority: Priority.high,
      playSound: true,
      sound: sound != null ? RawResourceAndroidNotificationSound(sound) : null,
      icon: '@drawable/playstore',
      actions: actions,
    );

    final details = NotificationDetails(android: androidDetails);

    await _flutterLocalNotificationsPlugin.show(
      id,
      title.isEmpty ? 'No Title' : title,
      message.isEmpty ? 'No Message' : message,
      details,
    );
  }

  static Future<String> downloadAndSaveFile(String url, String fileName) async {
    final directory = await getApplicationDocumentsDirectory();
    final filePath = '${directory.path}/$fileName';
    final response = await http.get(Uri.parse(url));
    await File(filePath).writeAsBytes(response.bodyBytes);
    return filePath;
  }

  static Future<String?> getFCMToken() async {
    return await FirebaseMessaging.instance.getToken();
  }
}

class FirebaseService {
  static Future<void> initializeLocalNotifications(
      FlutterLocalNotificationsPlugin plugin) async {
    const initSettings = InitializationSettings(
      android: AndroidInitializationSettings('@drawable/playstore'),
      iOS: DarwinInitializationSettings(),
    );

    await plugin.initialize(initSettings, onDidReceiveNotificationResponse: _handleNotificationResponse);

    await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  static Future<void> listenToMessages() async {
    FirebaseMessaging.instance.getInitialMessage().then((message) {
      if (message != null) _handleIncomingMessage(message);
    });

    FirebaseMessaging.onMessage.listen(_handleIncomingMessage);

    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      if (message.data.isNotEmpty) {
        _handleNotificationResponse(NotificationResponse(
          payload: jsonEncode(message.data),
          notificationResponseType: NotificationResponseType.selectedNotificationAction,
        ));
      }
    });

    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  }

  static void _handleIncomingMessage(RemoteMessage message) {
    final data = message.data;
    final bookingId = data['_id'];
    debugPrint('notification---$message   $data');
    if (data['type'] == 'incomingBooking' && bookingId != null && !handledBookingIds.contains(bookingId)) {
      handledBookingIds.add(bookingId);
      play(LoopMode.all);
      if (!isDialogShowing) {
        isDialogShowing = true;
        WakelockPlus.enable();
        showIncomingServiceDialog(data);
      }
    } else {
      NotificationModule.showNotification(
        title: message.notification?.title ?? 'New Notification',
        message: message.notification?.body ?? 'You have a new message',
      );
    }
  }
  // static void showIncomingServiceDialog(Map<String, dynamic> data) {
  //   final controller = Get.put(HomeController());
  //
  //   Get.dialog(
  //     Dialog(
  //       child: Container(
  //         height: 300,
  //         padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 15),
  //         decoration: BoxDecoration(
  //           color: Colors.white,
  //           borderRadius: BorderRadius.circular(20),
  //         ),
  //         child: Column(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             const Align(
  //               alignment: Alignment.center,
  //               child: CustomText(
  //                 text: 'Incoming Booking',
  //                 fontWeight: FontWeight.w600,
  //                 fontSize: 16,
  //               ),
  //             ),
  //             const SizedBox(height: 15),
  //             CustomText(
  //               text: "Car Type - ${data['vehicleType']}",
  //               align: TextAlign.center,
  //               maxLine: 2,
  //               fontSize: 14,
  //               fontWeight: FontWeight.w800,
  //             ),
  //             const SizedBox(height: 20),
  //             ListTile(
  //               leading: const CustomText(
  //                 text: "Name",
  //                 fontSize: 14,
  //                 color: Colors.grey,
  //               ),
  //               title: CustomText(
  //                 text: data['name'] ?? 'Unknown',
  //                 fontSize: 14,
  //                 fontWeight: FontWeight.bold,
  //               ),
  //             ),
  //             ListTile(
  //               leading: const CustomText(
  //                 text: "Address",
  //                 fontSize: 14,
  //                 color: Colors.grey,
  //               ),
  //               title: CustomText(
  //                 text: data['address'] ?? 'Unknown Address',
  //                 fontSize: 14,
  //                 fontWeight: FontWeight.bold,
  //               ),
  //             ),
  //             const SizedBox(height: 20),
  //             Obx(() => Row(
  //               children: [
  //                 Expanded(
  //                   child: CustomButton(
  //                     title: "Accept",
  //                     cornerRadius: 25,
  //                     height: 36,
  //                     isLoading: controller.isAccepting.value,
  //                     backgroundColor: AppColors.primary,
  //                     textStyle: const TextStyle(color: Colors.white),
  //                     onPressed: () {
  //                       player.stop();
  //                       WakelockPlus.disable();
  //                       isDialogShowing = false;
  //                       if (data['_id'] != null && data['bookingType'] != null) {
  //                         controller.confirmRequest(
  //                           data['_id'], data['bookingType'], 'accept',
  //                         );
  //                       }
  //                       Get.back();
  //                     },
  //                   ),
  //                 ),
  //                 const SizedBox(width: 10),
  //                 Expanded(
  //                   child: CustomButton(
  //                     title: "Decline",
  //                     cornerRadius: 25,
  //                     height: 36,
  //                     isLoading: controller.isDecline.value,
  //                     backgroundColor: AppColors.whiteColor,
  //                     textStyle: const TextStyle(color: AppColors.blackColor),
  //                     onPressed: () {
  //                       player.stop();
  //                       WakelockPlus.disable();
  //                       isDialogShowing = false;
  //                       if (data['_id'] != null && data['bookingType'] != null) {
  //                         controller.confirmRequest(
  //                           data['_id'], data['bookingType'], 'decline',
  //                         );
  //                       }
  //                       Get.back();
  //                     },
  //                   ),
  //                 ),
  //               ],
  //             )),
  //           ],
  //         ),
  //       ),
  //     ),
  //     barrierDismissible: false,
  //   );
  // }


  static void showIncomingServiceDialog(Map<String, dynamic> data) {
    final controller = Get.put(HomeController());

    Get.dialog(
      Dialog(
        child: Container(
          height: 250,
          padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 15),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CustomText(
                text: 'Incoming Booking',
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
              const SizedBox(height: 10),
              CustomText(text: "Car Type: ${data['vehicleType'] ?? ''}".toUpperCase()),
              const SizedBox(height: 10),
              CustomText(text: "Name: ${data['name'] ?? 'Unknown'}"),
              CustomText(text: "Address: ${data['address'] ?? 'N/A'}"),
              const SizedBox(height: 20),
              Obx(() => Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      cornerRadius: 10,
                      title: "Accept",
                      isLoading: controller.isAccepting.value,
                      backgroundColor: AppColors.primary,
                      textStyle: const TextStyle(color: Colors.white),
                      onPressed: () {
                        _processResponse(controller, data, 'accept');
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: CustomButton(
                      title: "Decline",
                      isLoading: controller.isDecline.value,
                      backgroundColor: Colors.grey.shade200,
                      textStyle: const TextStyle(color: Colors.black),
                      onPressed: () {
                        _processResponse(controller, data, 'decline');
                      }, cornerRadius: 10,
                    ),
                  ),
                ],
              )),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  static void _processResponse(HomeController controller, Map<String, dynamic> data, String action) {
    final id = data['_id'];
    final type = data['bookingType'];
    if (id != null && type != null) {
      controller.confirmRequest(id, type, action);
    }

    player.stop();
    WakelockPlus.disable();
    isDialogShowing = false;
    Get.back();
  }

  static void _handleNotificationResponse(NotificationResponse response) {
    if (response.payload != null) {
      final data = jsonDecode(response.payload!);
      final bookingId = data['_id'];
      if (data['type'] == 'incomingBooking' && bookingId != null && !handledBookingIds.contains(bookingId)) {
        handledBookingIds.add(bookingId);
        if (!isDialogShowing) {
          play(LoopMode.all);
          WakelockPlus.enable();
          isDialogShowing = true;
          showIncomingServiceDialog(data);
        }
      } else {
        Get.to(() => NotificationScreen());
      }
    }
  }

  static Future<void> play(LoopMode mode) async {
    await player.stop();
    await player.setLoopMode(LoopMode.off);
    final asset = mode == LoopMode.all ? 'assets/sound/bell.mp3' : 'assets/sound/notification.mp3';
    await player.setAsset(asset);
    await player.setLoopMode(mode);
    await player.play();
  }
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  NotificationModule.showNotification(
    title: message.notification?.title ?? 'Background Notification',
    message: message.notification?.body ?? 'You have a new message',
  );
}
