import 'package:api_practice/postDatamodel.dart';
import 'package:api_practice/put_data_model.dart';
import 'package:api_practice/user_data_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

class DioTest extends StatelessWidget {
  DioTest({super.key});
  Dio _dio = Dio();
  final headers = {'x-api-key': 'reqres-free-v1'};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: dioPut(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data == null) {
            return Center(child: Text("No Data Found"));
          }

          final users = snapshot.data!;
          return ListView.builder(
            itemCount: 1,
            itemBuilder: (context, index) {
              return ListTile(title: Text("${users.job} "));
            },
          );
        },
      ),
    );
  }

  Future<UserDataModel?> dioget() async {
    try {
      final response = await _dio.get(
        "https://reqres.in/api/users?page=2",
        options: Options(headers: headers),
      );
      if (response.statusCode == 200) {
        final data = response.data;
        final result = UserDataModel.fromJson(data);
        return result;
      }
    } catch (e) {
      print(e.toString());
    }
    return null;
  }

  Future<PostDataModel?> dioPost() async {
    try {
      final response = await _dio.post(
        "https://reqres.in/api/users",
        data: {"name": "morpheus", "job": "leader"},
        options: Options(headers: headers),
      );
      if (response.statusCode == 201) {
        final body = response.data;
        final result = PostDataModel.fromJson(body);
        return result;
      }
    } catch (e) {
      print(e);
    }
    return null;
  }

  Future<PutDataModel?> dioPut() async {
    try {
      final response = await _dio.put(
        "https://reqres.in/api/users/2",
        data: {"name": "morpheus", "job": "leader"},
        options: Options(headers: headers),
      );
      if (response.statusCode == 200) {
        final body = response.data;
        final result = PutDataModel.fromJson(body);
        return result;
      }
    } catch (e) {
      print(e);
    }
    return null;
  }
}
