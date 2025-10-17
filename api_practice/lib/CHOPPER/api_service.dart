import 'package:api_practice/CHOPPER/my_json_to_model_converter.dart';
import 'package:api_practice/user_data_model.dart';
import 'package:chopper/chopper.dart';

part 'api_service.chopper.dart'; // flutter pub run build_runner build

@ChopperApi()
abstract class ApiService extends ChopperService {
  @GET(path: '/users')
  Future<Response<UserDataModel>> getUsers(@Query('page') int page);

  static ApiService create() {
    final client = ChopperClient(
      baseUrl: Uri.parse('https://reqres.in/api'),
      services: [_$ApiService()],
      converter: MyJsonToModelConverter(),
      interceptors: [
        HeadersInterceptor({'x-api-key': 'reqres-free-v1'}),
        HttpLoggingInterceptor(),
      ],
    );

    return _$ApiService(client);
  }
}
