import 'dart:io';

import 'package:api_practice/user_data_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

class DioScreen extends StatelessWidget {
  const DioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final result = getApi();
    if (result == null) {
      print("null");
    }
    return Scaffold(
      body: FutureBuilder(
        future: getApi(),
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
                title: Text('${user.firstName} ${user.lastName}'),
                subtitle: Text(user.email ?? ''),
              );
            },
          );
        },
      ),
    );
  }

  Future<UserDataModel?> getApi() async {
    final Dio _dio = Dio();

    final headers = {'x-api-key': 'reqres-free-v1'};

    try {
      final response = await _dio.get(
        'https://reqres.in/api/users?page=2',
        options: Options(headers: headers),
      );

      if (response.statusCode == 200) {
        final data = response.data;
        final result = UserDataModel.fromJson(data);
        return result;
      } else {
        print('Status code: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Exception: $e');
      return null;
    }
  }
}
