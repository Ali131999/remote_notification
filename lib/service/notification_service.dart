// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:remote_notification/service/local_notification_service.dart';
//
// import '../model/notification_model.dart';
// import '../repository/notification_repository.dart';
// import '../shared_preferences/notification_storage.dart';
// import '../viewmodel/notification_view_model.dart';
//
// class NotificationService {
//   static FirebaseMessaging messaging = FirebaseMessaging.instance;
//
//   static Future init() async {
//     await messaging.requestPermission();
//     String? token = await messaging.getToken();
//     print("token:  ${token ?? 'null'}");
//
//     ///back ground or killed
//     FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage);
//
//     /// forGround by local Notification
//     handleForGroundMessage(NotificationViewModel());
//   }
//
//   static Future<void> handleBackgroundMessage(RemoteMessage message) async {
//     await Firebase.initializeApp();
//     print(message.notification?.title ?? 'null');
//   }
//  static void handleForGroundMessage(NotificationViewModel vm )async {
//     FirebaseMessaging.onMessage.listen((RemoteMessage? message) async {
//       /// show local notification
//       LocalNotificationService.showBasicNotification(message!);
//       final notification = NotificationModel(
//         false,
//         message.from ?? "firebase",
//         message.hashCode,
//         body: message.notification?.body ?? '',
//         title: message.notification?.title ?? '',
//         createdAt: DateTime.now(),
//       );
//       NotificationRepository.notifications.insert(0, notification);
//       await NotificationStorage.saveNotifications(NotificationRepository.notifications);
//       vm.addNotification(notification);
//
//       /// add to list
//       NotificationRepository.notifications.add(notification);
//       await NotificationStorage.saveNotifications(
//         NotificationRepository.notifications,
//       );
//     });
//
//   }
//
// }
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import '../model/notification_model.dart';
import '../repository/notification_repository.dart';
import '../shared_preferences/notification_storage.dart';
import '../viewmodel/notification_view_model.dart';
import 'local_notification_service.dart';

class NotificationService {
  static FirebaseMessaging messaging = FirebaseMessaging.instance;

  static Future init() async {
    await messaging.requestPermission();
    String? token = await messaging.getToken();
    print("token:  ${token ?? 'null'}");

    /// Background handler
    FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage);

    /// Foreground listener
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      // Show local notification
      LocalNotificationService.showBasicNotification(message);

      final notification = NotificationModel(
        false,
        message.from ?? "firebase",
        message.hashCode,
        body: message.notification?.body ?? '',
        title: message.notification?.title ?? '',
        createdAt: DateTime.now(),
      );

      // Add to repository
      NotificationRepository.notifications.insert(0, notification);
      await NotificationStorage.saveNotifications(NotificationRepository.notifications);

      // Add to ViewModel if context available
      if (NotificationViewModel.vm != null) {
        NotificationViewModel.vm!.addNotification(notification);
      }
    });
  }

  static Future<void> handleBackgroundMessage(RemoteMessage message) async {
    await Firebase.initializeApp();
    print(message.notification?.title ?? 'null');
  }
}