import '../models/real_name_model.dart';

abstract class RealNameApi {
  Future<RealNameStatus> getStatus();

  Future<RealNamePreconsultResult> preconsult({
    required String realName,
    required String certNo,
  });
}
