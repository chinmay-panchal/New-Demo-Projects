import 'dart:convert';
import 'dart:ui';

import 'package:api_practice/user_data_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final data = getApi();
    Future.delayed(Duration(seconds: 2), () {
      postApi();
    });
    Future.delayed(Duration(seconds: 2), () {
      putApi();
    });
    dynamicApi();
    deleteApi();
    return Scaffold(
      body: Column(children: [if (data == null) Text("data is null")]),
    );
  }

  Future<UserDataModel?> getApi() async {
    final headers = {'x-api-key': 'reqres-free-v1'};
    try {
      final response = await http.get(
        Uri.parse("https://reqres.in/api/users?page=2"),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final result = UserDataModel.fromJson(data);
        return result;
      } else {
        print("status code");
        return null;
      }
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<dynamic> postApi() async {
    try {
      final headers = {'x-api-key': 'reqres-free-v1'};
      final response = await http.post(
        Uri.parse("https://reqres.in/api/users"),
        headers: headers,
        body: {"name": "morpheus", "job": "leader"},
      );

      if (response.statusCode == 201) {
        final data = jsonDecode(response.body);
        print('object');
        print(data);
      } else {
        print("status code: ${response.statusCode}");
      }
    } catch (e) {
      print(e);
    }
  }

  Future<dynamic> putApi() async {
    try {
      final headers = {'x-api-key': 'reqres-free-v1'};
      final response = await http.put(
        Uri.parse("https://reqres.in/api/users/2"),
        headers: headers,
        body: {"name": "morpheus", "job": "zion resident"},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        print("put api");
        print(data);
      } else {
        print(response.statusCode.toString());
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> dynamicApi() async {
    try {
      final headers = {'x-api-key': 'reqres-free-v1'};
      final response = await http.patch(
        Uri.parse("https://reqres.in/api/users/2"),
        headers: headers,
        body: {"name": "morpheus", "job": "zion resident"},
      );

      if (response.statusCode == 200) {
        print("patch api");
        final result = jsonDecode(response.body);
        print(result);
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> deleteApi() async {
    try {
      final headers = {'x-api-key': 'reqres-free-v1'};
      final response = await http.delete(
        Uri.parse("https://reqres.in/api/users/2"),
        headers: headers,
      );

      print(response.statusCode);

      if (response.statusCode == 204) {
        print("delete api");
      }
    } catch (e) {
      print(e);
    }
  }
}
