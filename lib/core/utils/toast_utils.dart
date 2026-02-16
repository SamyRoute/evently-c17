import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

class ToastUtils {
  static showSuccess(String message) {
    toastification.show(
      showIcon: true,
      type: ToastificationType.success,
      style: ToastificationStyle.fillColored,
      icon: Icon(Icons.check, color: Colors.white),
      title: Text(message),
      alignment: Alignment.bottomCenter,
      autoCloseDuration: const Duration(seconds: 3),
      animationBuilder: (context, animation, alignment, child) {
        return ScaleTransition(scale: animation, child: child);
      },
      boxShadow: lowModeShadow,
      applyBlurEffect: true,
    );
  }

  static showError(String message) {
    toastification.show(
      type: ToastificationType.error,
      style: ToastificationStyle.fillColored,
      title: Text(message),
      alignment: Alignment.bottomCenter,
      autoCloseDuration: const Duration(seconds: 4),
      animationBuilder: (context, animation, alignment, child) {
        return ScaleTransition(scale: animation, child: child);
      },
      borderRadius: BorderRadius.circular(12.0),
      boxShadow: lowModeShadow,
      applyBlurEffect: true,
    );
  }
}
