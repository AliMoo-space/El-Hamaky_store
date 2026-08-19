import 'package:el_hamaky_store/core/utils/json_helper.dart';
import 'package:el_hamaky_store/features/home/domain/entities/company_entity.dart';

class CompanyModel extends CompanyEntity {
  const CompanyModel({
    required super.id,
    required super.companyName,
    required super.logoUrl,
    required super.primaryColor,
    required super.isActive,
    required super.createdAt,
  });

  factory CompanyModel.fromJson(Map<String, dynamic> json) {
    return CompanyModel(
      id: JsonHelper.required<String>(json, 'id'),
      companyName: JsonHelper.required<String>(json, 'name'),
      logoUrl: JsonHelper.optional<String>(json, 'logo_url'),
      primaryColor: JsonHelper.optional<String>(json, 'primary_color'),
      isActive: JsonHelper.required<bool>(json, 'is_active'),
      createdAt: DateTime.parse(
        JsonHelper.required<String>(json, 'created_at'),
      ),
    );
  }
}
