class LanguageModel {
  final String code;
  final String name;
  final String englishName;
  final String flag;
  final bool isRTL;

  const LanguageModel({
    required this.code,
    required this.name,
    required this.englishName,
    required this.flag,
    required this.isRTL,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LanguageModel && 
      runtimeType == other.runtimeType &&
      code == other.code;

  @override
  int get hashCode => code.hashCode;
}
