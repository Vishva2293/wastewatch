class RecommendationService {
  String getRecommendation(String wasteType) {
    if (wasteType == 'Plastic') return 'Avoid single-use plastics';
    return 'Great job! Keep sorting waste properly.';
  }
}