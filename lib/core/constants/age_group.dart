/// Age groups for adaptive UI behavior
enum AgeGroup {
  toddler,  // 2-4 years: large buttons, minimal text
  early,    // 5-8 years: guided layout
  older;    // 9-12 years: more detailed interface

  String get label {
    switch (this) {
      case AgeGroup.toddler:
        return 'Little Explorer (2-4)';
      case AgeGroup.early:
        return 'Young Creator (5-8)';
      case AgeGroup.older:
        return 'Big Adventurer (9-12)';
    }
  }

  String get emoji {
    switch (this) {
      case AgeGroup.toddler:
        return '🧸';
      case AgeGroup.early:
        return '🎨';
      case AgeGroup.older:
        return '🚀';
    }
  }

  double get buttonScale {
    switch (this) {
      case AgeGroup.toddler:
        return 1.4;
      case AgeGroup.early:
        return 1.2;
      case AgeGroup.older:
        return 1.0;
    }
  }

  double get fontSize {
    switch (this) {
      case AgeGroup.toddler:
        return 24.0;
      case AgeGroup.early:
        return 18.0;
      case AgeGroup.older:
        return 16.0;
    }
  }

  double get iconSize {
    switch (this) {
      case AgeGroup.toddler:
        return 48.0;
      case AgeGroup.early:
        return 36.0;
      case AgeGroup.older:
        return 28.0;
    }
  }

  bool get showLabels => this != AgeGroup.toddler;
}
