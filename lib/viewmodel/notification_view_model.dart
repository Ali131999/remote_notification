
import 'package:flutter/cupertino.dart';

import '../model/notification_model.dart';
import '../shared_preferences/notification_storage.dart';

class NotificationViewModel extends ChangeNotifier {
  static NotificationViewModel? vm;

  NotificationViewModel() {
    vm = this; // <-- assign instance
    loadNotifications();
  }

  List<NotificationModel> notifications = [];
  bool isLoading = false;

  Future<void> loadNotifications() async {
    isLoading = true;
    notifyListeners();
    notifications = await NotificationStorage.loadNotifications();
    isLoading = false;
    notifyListeners();
  }

  Future<void> addNotification(NotificationModel notification) async {
    notifications.insert(0, notification);
    await NotificationStorage.saveNotifications(notifications);
    notifyListeners();
  }

  Future<void> removeNotification(int index) async {
    notifications.removeAt(index);
    await NotificationStorage.saveNotifications(notifications);
    notifyListeners();
  }
}