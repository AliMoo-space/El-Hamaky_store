import 'package:supabase_test/features/home/data/models/package_model.dart';

abstract class PackageRemoteDataSource {
  Future<List<PackageModel>> getPackages({required String companyId});
}
