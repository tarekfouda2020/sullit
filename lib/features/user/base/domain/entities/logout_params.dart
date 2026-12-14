class LogoutParams {
  String? deviceToken;

  LogoutParams({this.deviceToken});

  Map<String, dynamic> toJson() => {
        "device_token": deviceToken,
      };
}
