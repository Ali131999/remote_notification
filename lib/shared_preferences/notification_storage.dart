import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/notification_model.dart';

class NotificationStorage {

  static const String key = "notifications";

  /// save notifications
  static Future<void> saveNotifications(List<NotificationModel> list) async {

    final prefs = await SharedPreferences.getInstance();

    List<String> jsonList =
    list.map((notification) => jsonEncode(notification.toJson())).toList();

    await prefs.setStringList(key, jsonList);
  }

  /// load notifications
  static Future<List<NotificationModel>> loadNotifications() async {

    final prefs = await SharedPreferences.getInstance();

    List<String>? jsonList = prefs.getStringList(key);

    if (jsonList == null) return [];

    return jsonList
        .map((item) => NotificationModel.fromJson(jsonDecode(item)))
        .toList();
  }
}