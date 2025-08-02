import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List users = [];
  bool loading = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: Colors.brown,
        title: Text("Future Builder"),
      ),
      body: FutureBuilder(
        future: get(Uri.parse("https://jsonplaceholder.typicode.com/users")),
        builder: (context, snapshot) {
          //! if we have waiting , should be loading to know me the data is loading 
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.connectionState == ConnectionState.done) {
            if (snapshot.hasError) {
              return Center(child: Text("${snapshot.data!.statusCode}"));
            }
          }
          if (snapshot.hasData) {
            var response = snapshot.data as Response;
            var jsonResponse = jsonDecode(response.body);

            return ListView.builder(
              itemCount: jsonResponse.length,
              itemBuilder: (context, index) {
                var user = jsonResponse[index];
                return ListTile(
                  leading: CircleAvatar(child: Text(user['id'].toString())),
                  title: Text(user['name']),
                  subtitle: Text(user['email']),
                );
              },
            );
          }

          return Text("No Data Available");
        },
      ),
    );
  }
}
