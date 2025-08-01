// import 'dart:convert';
// import 'dart:developer';
// import 'package:dune_riders/app/modules/home_screen/controllers/home_controller.dart';
// import 'package:dune_riders/app/routes/app_pages.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:get/get.dart';
//
// class NotificationService {
//   initNotification() async {
//     FlutterLocalNotificationsPlugin flutterNotificationPlugin =
//         FlutterLocalNotificationsPlugin();
//     const AndroidNotificationChannel channel = AndroidNotificationChannel(
//       'channel ID',
//       'channel name',
//       playSound: true,
//       importance: Importance.max,
//     );
//     await flutterNotificationPlugin
//         .resolvePlatformSpecificImplementation<
//             AndroidFlutterLocalNotificationsPlugin>()
//         ?.createNotificationChannel(channel);
//
//     var initializationSettingsAndroid =
//         const AndroidInitializationSettings('@mipmap/ic_launcher');
//
//     final NotificationAppLaunchDetails? notificationAppLaunchDetails =
//         await flutterNotificationPlugin.getNotificationAppLaunchDetails();
//
//     var initializationSettingsIOS = const DarwinInitializationSettings();
//
//     var initializationSettings = InitializationSettings(
//         android: initializationSettingsAndroid, iOS: initializationSettingsIOS);
//
//     await flutterNotificationPlugin.initialize(
//       initializationSettings,
//       // onDidReceiveBackgroundNotificationResponse: (onSelectNotification) {
//       //   // var payloadData = jsonDecode(onSelectNotification.payload!);
//       //   // print("PAYLOAD->$payloadData");
//       //   print("PAYLOAD-> ${onSelectNotification.payload}");
//       //   FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       //     print("Listen ${message.notification?.body}");
//       //   });
//       // },
//
//       onDidReceiveNotificationResponse: (onSelectNotification) {
//
//         Get.find<HomeController>().routeDetails();
//         // print("PAYLOAD-> ${onSelectNotification.payload}");
//         // FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//         //   print("Listen ${message.notification?.body}");
//         // });
//         // FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
//         //   log('A new onMessageOpenedApp event was published!');
//         //   RemoteNotification? notification = message.notification;
//         //   if (notification != null) {
//         //     log("After open: ${message.data}");
//         //     dynamic id = message.data["CampaignId"];
//         //
//         //     if (id != "0") {
//         //       Get.toNamed(Routes.TRIP_DETAILS, arguments: {
//         //         "trip_id": id,
//         //         "from_screen": "All",
//         //       });
//         //     }
//         //   }
//         // });
//       },
//     );
//
//     FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
//
//     if (!kIsWeb) {
//       await FirebaseMessaging.instance
//           .setForegroundNotificationPresentationOptions(
//         alert: true,
//         badge: true,
//         sound: true,
//       );
//     }
//   }
//
//   onSelectNotification(NotificationResponse notificationResponse) async {
//     var payloadData = jsonDecode(notificationResponse.payload!);
//     print("payload $payloadData");
//   }
//
//   Future<void> _firebaseMessagingBackgroundHandler(
//       RemoteMessage message) async {
//     NotificationDetails notificationDetails = const NotificationDetails(
//         android: AndroidNotificationDetails(
//           'channel ID',
//           'channel name',
//           playSound: true,
//           priority: Priority.high,
//           importance: Importance.high,
//         ),
//         iOS: DarwinNotificationDetails(
//           presentAlert: true,
//           presentBadge: true,
//           presentSound: true,
//         ));
//     FlutterLocalNotificationsPlugin().show(
//         message.ttl!,
//         message.notification!.title,
//         message.notification!.body,
//         notificationDetails);
//   }
// }
