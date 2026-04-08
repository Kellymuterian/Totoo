import 'package:totoo/features/create_world/domain/entities/story_template.dart';

/// Provides built-in story templates (local data source)
class StoryTemplateRepository {
  static const _templates = [
    StoryTemplate(
      id: 'adventure',
      title: 'Big Adventure',
      description: 'Go on an exciting journey!',
      iconEmoji: '🏔️',
      isFree: true,
      templateText:
          'Once upon a time, {character} went on a big adventure to {place}. '
          'Along the way, they decided to {action}. '
          'It was the most amazing day ever! '
          'Everyone cheered and {character} felt so proud.',
    ),
    StoryTemplate(
      id: 'space',
      title: 'Space Explorer',
      description: 'Blast off to the stars!',
      iconEmoji: '🚀',
      isFree: true,
      templateText:
          '{character} built a rocket ship and flew all the way to {place}! '
          'In space, they saw shiny stars and decided to {action}. '
          'The aliens they met were so friendly! '
          '{character} promised to come back and visit again.',
    ),
    StoryTemplate(
      id: 'ocean',
      title: 'Ocean Dive',
      description: 'Explore the deep blue sea!',
      iconEmoji: '🐠',
      isFree: true,
      templateText:
          'Deep in the ocean, {character} swam all the way to {place}. '
          'They found colorful fish and decided to {action}. '
          'A friendly dolphin showed them a hidden treasure! '
          '{character} was the bravest ocean explorer ever.',
    ),
    StoryTemplate(
      id: 'magic_forest',
      title: 'Magic Forest',
      description: 'Discover enchanted woods!',
      iconEmoji: '🌳',
      isFree: false,
      templateText:
          'In a magical forest, {character} found a path leading to {place}. '
          'The trees started to glow and {character} decided to {action}. '
          'A tiny fairy appeared and granted a wish! '
          'The forest echoed with the sound of laughter and joy.',
    ),
    StoryTemplate(
      id: 'dinosaur',
      title: 'Dino World',
      description: 'Travel back in time!',
      iconEmoji: '🦕',
      isFree: false,
      templateText:
          '{character} traveled back in time to {place} where dinosaurs roamed! '
          'A friendly dinosaur invited them to {action}. '
          'They rode on the dinosaur\'s back across the land! '
          '{character} couldn\'t wait to tell everyone about their time travel.',
    ),
  ];

  List<StoryTemplate> getAll() => _templates;

  List<StoryTemplate> getFree() =>
      _templates.where((t) => t.isFree).toList();

  StoryTemplate? getById(String id) {
    try {
      return _templates.firstWhere((t) => t.id == id);
    } catch (_) {
      return null;
    }
  }
}
