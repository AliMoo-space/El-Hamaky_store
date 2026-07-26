import 'package:equatable/equatable.dart';

class CompanyEntity extends Equatable {
  final String id;
  final String companyName;
  final String? logoUrl;
  final String? primaryColor;
  final bool isActive;
  final DateTime createdAt;

  const CompanyEntity({
    required this.id,
    required this.companyName,
    required this.logoUrl,
    required this.primaryColor,
    required this.isActive,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    companyName,
    logoUrl,
    primaryColor,
    isActive,
    createdAt,
  ];
}
