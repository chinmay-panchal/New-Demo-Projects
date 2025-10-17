import 'package:flutter/material.dart';
import 'package:api_practice/user_data_model.dart';
import 'package:api_practice/CHOPPER/api_service.dart';
import 'package:chopper/chopper.dart';

class UserListScreen extends StatelessWidget {
  UserListScreen({super.key});

  final apiService = ApiService.create();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Users")),
      body: FutureBuilder<Response<UserDataModel>>(
        future: apiService.getUsers(2),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData ||
              !snapshot.data!.isSuccessful ||
              snapshot.data!.body?.data == null) {
            return const Center(child: Text("No Data Found"));
          }

          final users = snapshot.data!.body!.data!;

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
}
