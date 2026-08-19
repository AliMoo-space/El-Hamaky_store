import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:el_hamaky_store/core/errors/exception.dart';
import 'package:el_hamaky_store/features/home/data/datasource/company_remote_data_source.dart';
import 'package:el_hamaky_store/features/home/data/models/company_model.dart';

class CompanyRemoteDataSourceImpl implements CompanyRemoteDataSource {
  final SupabaseClient supabase;

  CompanyRemoteDataSourceImpl({required this.supabase});
  @override
  Future<List<CompanyModel>> getCompanies() async {
    try {
      final response = await supabase
          .from('companies')
          .select()
          .order('created_at', ascending: false);
      debugPrint(response.toString());

      return (response as List)
          .map((json) => CompanyModel.fromJson(Map<String, dynamic>.from(json)))
          .toList();
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    }
  }
}
