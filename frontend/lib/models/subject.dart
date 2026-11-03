class Subject {
  final String id;
  final String name;
  final String description;
  final String icon;
  final List<Unit> units;

  const Subject({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.units,
  });
}

class Unit {
  final String id;
  final String name;
  final String description;
  final List<Topic> topics;

  const Unit({
    required this.id,
    required this.name,
    required this.description,
    required this.topics,
  });
}

class Topic {
  final String id;
  final String name;

  // Learning content
  final String explanation;
  final List<String> keyPoints;
  final List<String> examples;

  // Resources
  final String? imageUrl;
  final List<String> youtubeLinks;
  final List<String> webLinks;

  // Gaming
  final List<GameData> games;

  // Simulation
  final SimulationData? simulation;

  const Topic({
    required this.id,
    required this.name,
    this.explanation = '',
    this.keyPoints = const [],
    this.examples = const [],
    this.imageUrl,
    this.youtubeLinks = const [],
    this.webLinks = const [],
    this.games = const [],
    this.simulation,
  });
}

class GameData {
  final String id;
  final String title;
  final String type;
  final String description;
  final int difficulty;

  const GameData({
    required this.id,
    required this.title,
    required this.type,
    required this.description,
    this.difficulty = 1,
  });
}

class SimulationData {
  final String id;
  final String title;
  final String description;
  final String? externalUrl;

  const SimulationData({
    required this.id,
    required this.title,
    required this.description,
    this.externalUrl,
  });
}