import 'package:chopper/chopper.dart';
import '../user_data_model.dart';

class MyJsonToModelConverter extends JsonConverter {
  @override
  Future<Response<ResultType>> convertResponse<ResultType, Item>(
    Response response,
  ) async {
    final Response<dynamic> jsonRes = await super.convertResponse(response);
    final body = jsonRes.body;

    if (ResultType == UserDataModel) {
      return jsonRes.copyWith<ResultType>(
        body: UserDataModel.fromJson(body) as ResultType,
      );
    }

    return jsonRes.copyWith<ResultType>(body: body);
  }
}
