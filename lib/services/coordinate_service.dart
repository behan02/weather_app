class CoordinateService {
  static Map<String, double> deriveCoordinates(String studentIndex) {
    // Extract the first two and next two digits
    if (studentIndex.length < 4) {
      throw Exception('Student index must be at least 4 characters long');
    }

    // Extract first two digits
    final firstTwo = int.tryParse(studentIndex.substring(0, 2));
    // Extract next two digits
    final nextTwo = int.tryParse(studentIndex.substring(2, 4));

    if (firstTwo == null || nextTwo == null) {
      throw Exception('First four characters must be numeric');
    }

    // Calculate latitude and longitude
    final latitude = 5.0 + (firstTwo / 10.0);
    final longitude = 79.0 + (nextTwo / 10.0);

    return {
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  static String formatCoordinate(double value) {
    return value.toStringAsFixed(2);
  }
}
