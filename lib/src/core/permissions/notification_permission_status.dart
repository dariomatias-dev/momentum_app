/// Where the system stands on letting the app send notifications.
enum NotificationPermissionStatus {
  /// Allowed.
  granted,

  /// Not allowed yet, but the system can still ask.
  denied,

  /// Blocked: only the system settings can change it.
  permanentlyDenied,

  /// The platform has no such permission.
  notApplicable;

  /// Whether notifications can be delivered.
  bool get allowed => this == granted || this == notApplicable;
}
