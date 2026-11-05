import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Every page listens to this one value.
final ValueNotifier<File?> profileImage = ValueNotifier<File?>(null);

String? get _key {
  final uid = FirebaseAuth.instance.currentUser?.uid;
  return uid == null ? null : 'profile_image_$uid';
}

Future<void> loadProfileImage() async {
  final key = _key;
  if (key == null) {
    profileImage.value = null;
    return;
  }
  final prefs = await SharedPreferences.getInstance();
  final path = prefs.getString(key);
  profileImage.value = (path != null && File(path).existsSync())
      ? File(path)
      : null;
}

Future<void> saveProfileImage(File picked) async {
  final key = _key;
  if (key == null) {
    debugPrint('saveProfileImage: no signed-in user, nothing saved');
    return;
  }

  final dir = await getApplicationDocumentsDirectory();
  debugPrint('saveProfileImage: docs dir = ${dir.path}');
  final saved = await picked.copy(
    '${dir.path}/profile_${DateTime.now().millisecondsSinceEpoch}.jpg',
  );
  profileImage.value = saved;
  debugPrint('saveProfileImage: saved ${saved.path}');
}

Future<void> removeProfileImage() async {
  final key = _key;
  if (key == null) return;
  final prefs = await SharedPreferences.getInstance();
  final old = prefs.getString(key);
  await prefs.remove(key);
  if (old != null) {
    try {
      await File(old).delete();
    } catch (_) {}
  }
  profileImage.value = null;
}
