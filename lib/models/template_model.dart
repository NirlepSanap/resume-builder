class TemplateModel {
  final String id;
  final String name;
  final String description;
  final String previewImage;
  final String category;
  final bool isPremium;
  final Map<String, dynamic> layout;

  TemplateModel({
    required this.id,
    required this.name,
    required this.description,
    required this.previewImage,
    required this.category,
    required this.isPremium,
    required this.layout,
  });

  factory TemplateModel.fromMap(Map<String, dynamic> map) {
    return TemplateModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      previewImage: map['previewImage'] ?? '',
      category: map['category'] ?? '',
      isPremium: map['isPremium'] ?? false,
      layout: map['layout'] ?? {},
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'previewImage': previewImage,
      'category': category,
      'isPremium': isPremium,
      'layout': layout,
    };
  }
}