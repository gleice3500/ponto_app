class Register {
  final String userId;
  final double latitude;
  final double longitude;
  final DateTime dataHora;

  Register({
    required this.userId,
    required this.latitude,
    required this.longitude,
    required this.dataHora,
  }) {
    // TODO: implement Register
    throw UnimplementedError();
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'latitude': latitude,
      'longitude': longitude,
      'dataHora': dataHora.toIso8601String(),
    };
  }
}
