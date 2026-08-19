import 'package:el_hamaky_store/features/home/data/models/company_model.dart';

abstract class CompanyRemoteDataSource {
  Future<List<CompanyModel>> getCompanies();
}
