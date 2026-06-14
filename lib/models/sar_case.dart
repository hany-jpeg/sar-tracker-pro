class SARCase {
  final String id;
  final String reporterName;
  final String reporterPhone;
  final String caseDescription;
  final String lastSeenLocation;
  final DateTime lastSeenDateTime;
  final double latitude;
  final double longitude;
  final String status;
  final List<Map<String, dynamic>> volunteers;
  final int safeZoneRadius;
  final DateTime createdAt;

  SARCase({
    required this.id,
    required this.reporterName,
    required this.reporterPhone,
    required this.caseDescription,
    required this.lastSeenLocation,
    required this.lastSeenDateTime,
    required this.latitude,
    required this.longitude,
    required this.status,
    required this.volunteers,
    required this.safeZoneRadius,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'reporterName': reporterName,
      'reporterPhone': reporterPhone,
      'caseDescription': caseDescription,
      'lastSeenLocation': lastSeenLocation,
      'lastSeenDateTime': lastSeenDateTime.toIso8601String(),
      'latitude': latitude,
      'longitude': longitude,
      'status': status,
      'volunteers': volunteers,
      'safeZoneRadius': safeZoneRadius,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory SARCase.fromMap(Map<String, dynamic> map) {
    return SARCase(
      id: map['id'],
      reporterName: map['reporterName'],
      reporterPhone: map['reporterPhone'],
      caseDescription: map['caseDescription'],
      lastSeenLocation: map['lastSeenLocation'],
      lastSeenDateTime: DateTime.parse(map['lastSeenDateTime']),
      latitude: map['latitude'],
      longitude: map['longitude'],
      status: map['status'],
      volunteers: List<Map<String, dynamic>>.from(map['volunteers'] ?? []),
      safeZoneRadius: map['safeZoneRadius'],
      createdAt: DateTime.parse(map['createdAt']),
    );
  }
}
