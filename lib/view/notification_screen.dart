// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:remote_notification/utils/app_colors.dart';
// import '../model/notification_model.dart';
//
// class NotificationScreen extends StatefulWidget {
//   final List<NotificationModel> notificationList;
//
//   NotificationScreen({super.key, required this.notificationList});
//
//   @override
//   State<NotificationScreen> createState() => _NotificationScreenState();
// }
//
// class _NotificationScreenState extends State<NotificationScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           "Notification",
//           style: TextStyle(
//             fontSize: 32,
//             color: AppColors.blackColor,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         centerTitle: true,
//         backgroundColor: AppColors.primary30Opacity,
//       ),
//       body: ListView.builder(
//         itemCount: widget.notificationList.length,
//         itemBuilder: (context, index) {
//           final notification = widget.notificationList[index];
//           return ListTile(
//             title: Text(notification.title),
//             subtitle: Text(notification.body),
//             trailing: Text(
//               '${notification.createdAt.hour}:${notification.createdAt.minute}',
//             ),
//             onTap: () {},
//           );
//         },
//       ),
//     );
//   }
// }
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../model/notification_model.dart';
import '../utils/app_colors.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/app_colors.dart';
import '../viewmodel/notification_view_model.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<NotificationViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Notification",
          style: TextStyle(
            fontSize: 32,
            color: AppColors.blackColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColors.primary30Opacity,
      ),
      body: ListView.builder(
        itemCount: vm.notifications.length,
        itemBuilder: (context, index) {
          final notification = vm.notifications[index];

          return ListTile(
            title: Text(notification.title),
            subtitle: Text(notification.body),
            trailing: Text(
              '${notification.createdAt.hour}:${notification.createdAt.minute}',
            ),
          );
        },
      ),
    );
  }
}