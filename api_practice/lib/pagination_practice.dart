import 'dart:convert';

import 'package:api_practice/user_data_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PaginationPractice extends StatefulWidget {
  PaginationPractice({super.key});

  @override
  State<PaginationPractice> createState() => _PaginationPracticeState();
}

class _PaginationPracticeState extends State<PaginationPractice> {
  int page = 1;
  List<Data> users = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    fetchUsers();
  }

  Future<void> fetchUsers() async {
    setState(() => isLoading = true);

    const headers = {"x-api-key": "reqres-free-v1"};
    try {
      final response = await http.get(
        Uri.parse("https://reqres.in/api/users?page=$page"),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        final result = UserDataModel.fromJson(body);

        if (result.data != null) {
          setState(() {
            users.clear();
            users.addAll(result.data!); // append to list
            page++; // go to next page for future calls
          });
        }
      } else {
        print("Error: ${response.statusCode}");
      }
    } catch (e) {
      print("Exception: $e");
    }

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Paginated Users")),
      body:
          users.isEmpty
              ? const Center(child: CircularProgressIndicator())
              : ListView.builder(
                itemCount: users.length,
                itemBuilder: (context, index) {
                  final user = users[index];
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(user.avatar ?? ""),
                    ),
                    title: Text('${user.firstName} ${user.lastName}'),
                    subtitle: Text(user.email ?? ""),
                  );
                },
              ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          fetchUsers();
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  // @override
  // Widget build(BuildContext context) {
  //   return Scaffold(
  //     body: FutureBuilder(
  //       future: getApi(),
  //       builder: (context, snapshot) {
  //         if (snapshot.connectionState == ConnectionState.waiting) {
  //           return Center(child: CircularProgressIndicator());
  //         }
  //         if (!snapshot.hasData ||
  //             snapshot.data == null ||
  //             snapshot.data!.data == null) {
  //           return Center(child: Text("No Data Found"));
  //         }
  //         final users = snapshot.data!.data!;
  //         return ListView.builder(
  //           itemCount: users.length,
  //           itemBuilder: (context, index) {
  //             return ListTile(title: Text(users[index].firstName.toString()));
  //           },
  //         );
  //       },
  //     ),
  //     floatingActionButton: FloatingActionButton(
  //       onPressed: () {
  //         setState(() {
  //           page++;
  //         });
  //       },
  //     ),
  //   );
  // }

  Future<UserDataModel?> getApi() async {
    const headers = {"x-api-key": "reqres-free-v1"};
    try {
      final response = await http.get(
        Uri.parse("https://reqres.in/api/users?page=${page}"),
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
