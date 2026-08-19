import 'package:el_hamaky_store/features/home/data/models/package_model.dart';

abstract class PackageRemoteDataSource {
  Future<List<PackageModel>> getPackages({required String companyId});
}
