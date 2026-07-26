import 'package:supabase_test/features/home/data/models/company_model.dart';

abstract class CompanyRemoteDataSource {
  Future<List<CompanyModel>> getCompanies();
}
