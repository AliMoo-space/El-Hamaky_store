import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:el_hamaky_store/core/errors/exception.dart';
import 'package:el_hamaky_store/features/home/data/datasource/package_remote_data_source.dart';
import 'package:el_hamaky_store/features/home/data/models/package_model.dart';

class PackageRemoteDataSourceImpl implements PackageRemoteDataSource {
  final SupabaseClient supabaseClient;

  PackageRemoteDataSourceImpl({required this.supabaseClient});
  @override
  Future<List<PackageModel>> getPackages({required String companyId}) async {
    try {
      final response = await supabaseClient
          .from('packages')
          .select()
          .eq('company_id', companyId)
          .eq('is_active', true)
          .order('created_at', ascending: true);
      return (response as List)
          .map((json) => PackageModel.fromJson(Map<String, dynamic>.from(json)))
          .toList();
    } on PostgrestException catch (e) {
      throw ServerException(e.message);
    }
  }
}
