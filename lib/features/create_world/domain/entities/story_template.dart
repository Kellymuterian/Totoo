/// A story template with fields for user input
class StoryTemplate {
  final String id;
  final String title;
  final String description;
  final String templateText;
  final bool isFree;
  final String iconEmoji;

  const StoryTemplate({
    required this.id,
    required this.title,
    required this.description,
    required this.templateText,
    required this.isFree,
    required this.iconEmoji,
  });

  /// Fills template placeholders with user inputs
  String generate({
    required String character,
    required String place,
    required String action,
  }) {
    return templateText
        .replaceAll('{character}', character)
        .replaceAll('{place}', place)
        .replaceAll('{action}', action);
  }
}
