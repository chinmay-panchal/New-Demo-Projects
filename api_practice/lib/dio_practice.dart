import 'package:api_practice/postDatamodel.dart';
import 'package:api_practice/user_data_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class DioPractice extends StatelessWidget {
  const DioPractice({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: postApi(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          if (!snapshot.hasData || snapshot.data?.data == null) {
            return const Center(child: Text("No users found."));
          }

          final users = snapshot.data?.data ?? [];
          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index];
              return ListTile(
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(user.avatar ?? ''),
                ),
                title: Text(user.email.toString()),
              );
            },
          );
        },
      ),
    );
  }

  Future<UserDataModel?> getApi() async {
    final headers = {'x-api-key': 'reqres-free-v1'};
    Dio _dio = Dio();

    try {
      final response = await _dio.get(
        "https://reqres.in/api/users?page=2",
        options: Options(headers: headers),
      );

      if (response.statusCode == 200) {
        final data = response.data;
        final result = UserDataModel.fromJson(data);
        return result;
      } else {
        return null;
      }
    } catch (e) {
      print(e);
    }
    return null;
  }

  Future<UserDataModel?> postApi() async {
    final headers = {'x-api-key': 'reqres-free-v1'};
    Dio _dio = Dio();

    try {
      final response = await _dio.post(
        "https://reqres.in/api/users",
        data: {"name": "morpheus", "job": "leader"},
        options: Options(headers: headers),
      );

      if (response.statusCode == 201) {
        final data = response.data;
        final result = PostDataModel.fromJson(data);
        print(result.name ?? '');
      }
      // print(response.data);
    } catch (e) {
      print(e);
    }
  }
}
