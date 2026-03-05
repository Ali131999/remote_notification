import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:remote_notification/repository/notification_repository.dart';
import 'package:remote_notification/service/local_notification_service.dart';
import 'package:remote_notification/service/notification_service.dart';
import 'package:remote_notification/shared_preferences/notification_storage.dart';
import 'package:remote_notification/utils/app_routes.dart';
import 'package:remote_notification/view/notification_screen.dart';
import 'package:remote_notification/viewmodel/notification_view_model.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  /// load old notifications
  NotificationRepository.notifications =
  await NotificationStorage.loadNotifications();

  await Future.wait([
    NotificationService.init(),
    LocalNotificationService.init(),
  ]);

  runApp(
    ChangeNotifierProvider(
      create: (_) => NotificationViewModel(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {


    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.notificationScreen,
      routes: {
        AppRoutes.notificationScreen: (context) => NotificationScreen(),

      },
    );
  }
}
