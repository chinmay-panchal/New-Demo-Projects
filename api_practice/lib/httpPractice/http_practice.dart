import 'dart:convert';

import 'package:api_practice/user_data_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HttpPractice extends StatelessWidget {
  const HttpPractice({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: getApi(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData ||
              snapshot.data == null ||
              snapshot.data!.data == null) {
            return Center(child: Text("No Data Found"));
          }

          final users = snapshot.data!.data!;

          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              return ListTile(title: Text(users[index].firstName.toString()));
            },
          );
        },
      ),
    );
  }

  Future<UserDataModel?> getApi() async {
    const headers = {'x-api-key': 'reqres-free-v1'};
    try {
      final response = await http.get(
        Uri.parse("https://reqres.in/api/users?page=2"),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        final result = UserDataModel.fromJson(body);
        return result;
      }
    } catch (e) {
      print(e);
    }
    return null;
  }
}
