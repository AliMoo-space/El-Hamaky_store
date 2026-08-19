import 'package:el_hamaky_store/core/utils/json_helper.dart';
import 'package:el_hamaky_store/features/home/domain/entities/package_entity.dart';

class PackageModel extends PackageEntity {
  PackageModel({
    required super.id,
    required super.getCurrentUser,
    required super.name,
    required super.description,
    required super.price,
    required super.isActive,
    required super.createdAt,
  });

  factory PackageModel.fromJson(Map<String, dynamic> json) {
    return PackageModel(
      id: JsonHelper.required<String>(json, 'id'),
      getCurrentUser: JsonHelper.required<String>(json, 'company_id'),
      name: JsonHelper.required<String>(json, 'name'),
      description: JsonHelper.optional<String>(json, 'description'),
      price: JsonHelper.required<num>(json, 'price'),
      isActive: JsonHelper.required<bool>(json, 'is_active'),
      createdAt: DateTime.parse(
        JsonHelper.required<String>(json, 'created_at'),
      ),
    );
  }
}
