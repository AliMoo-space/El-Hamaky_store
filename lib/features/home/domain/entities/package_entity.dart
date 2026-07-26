class PackageEntity {
  final String id;
  final String getCurrentUser;
  final String name;
  final String? description;
  final num price;
  final bool isActive;
  final DateTime createdAt;

  PackageEntity({
    required this.id,
    required this.getCurrentUser,
    required this.name,
    required this.description,
    required this.price,
    required this.isActive,
    required this.createdAt,
  });
}
