class DubbingActor {
  final String name;
  final String character;
  final String? originalActor;
  final String profilePath;
  final String source;

  const DubbingActor({
    required this.name,
    required this.character,
    this.originalActor,
    this.profilePath = '',
    this.source = '',
  });

  DubbingActor copyWith({String? profilePath}) => DubbingActor(
        name: name,
        character: character,
        originalActor: originalActor,
        profilePath: profilePath ?? this.profilePath,
        source: source,
      );
}
