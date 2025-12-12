class DiscoveryInsight {
  final String id;
  final String flowType;
  final DateTime timestamp;
  final String? bodyLocation;
  final String? emotion;
  final String? sentenceCompletion;
  final String? binaryChoice;
  final double? intensity; // For SOS flow

  DiscoveryInsight({
    required this.id,
    required this.flowType,
    required this.timestamp,
    this.bodyLocation,
    this.emotion,
    this.sentenceCompletion,
    this.binaryChoice,
    this.intensity,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'flowType': flowType,
        'timestamp': timestamp.toIso8601String(),
        'bodyLocation': bodyLocation,
        'emotion': emotion,
        'sentenceCompletion': sentenceCompletion,
        'binaryChoice': binaryChoice,
        'intensity': intensity,
      };

  factory DiscoveryInsight.fromJson(Map<String, dynamic> json) {
    return DiscoveryInsight(
      id: json['id'] as String,
      flowType: json['flowType'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      bodyLocation: json['bodyLocation'] as String?,
      emotion: json['emotion'] as String?,
      sentenceCompletion: json['sentenceCompletion'] as String?,
      binaryChoice: json['binaryChoice'] as String?,
      intensity: json['intensity'] as double?,
    );
  }
}
