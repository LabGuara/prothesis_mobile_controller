import 'dart:convert';

class CollectFeedback {
  final String collectId;
  final String volunteer;

  const CollectFeedback({required this.collectId, required this.volunteer});

  static CollectFeedback? tryParse(String payload) {
    Object? decoded;
    try {
      decoded = json.decode(payload);
    } on FormatException {
      return null;
    }
    if (decoded is! Map<String, dynamic>) {
      return null;
    }

    final collectId = decoded['collect_id'];
    final volunteer = decoded['volunteer'];

    if (collectId is! String || volunteer is! String) {
      return null;
    }

    return CollectFeedback(collectId: collectId, volunteer: volunteer);
  }

  @override
  String toString() => 'CollectFeedback(collectId: $collectId, volunteer: $volunteer)';
}
