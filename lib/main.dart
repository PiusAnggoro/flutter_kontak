import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<dynamic> user = [];

  void fetchUser() async {
    try {
      const url = 'https://randomuser.me/api/?results=10';
      final uri = Uri.parse(url);
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final body = response.body;
        final json = jsonDecode(body);

        setState(() {
          user = json['results'];
        });
      } else {
        print("Failed to load data: ${response.statusCode}");
      }
    } catch (e) {
      print("Error occurred: $e");
    }
  }

  @override
  void initState() {
    super.initState();
    fetchUser();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Contact List'),
      ),
      body: ListView.builder(
          itemCount: user.length,
          itemBuilder: (context, index) {
            final userData = user[index];
            final name = userData['name']['last'];
            final email = userData['location']['country'];

            return ListTile(
              leading: CircleAvatar(
                backgroundImage:
                    NetworkImage(user[index]["picture"]["thumbnail"]),
              ),
              title: Text(name.toString()),
              subtitle: Text(email),
              trailing: Icon(Icons.keyboard_arrow_right),
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (BuildContext context) =>
                            SecondPage(user[index])));
              },
            );
          }),

      /*floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.lightBlueAccent,
        onPressed: fetchUser,
        child: const Icon(Icons.update),
      ),*/
    );
  }
}

class SecondPage extends StatelessWidget {
  const SecondPage(this.data, {super.key});
  final data;

  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(title: Text(data["name"]["first"])),
      body: Column(
        children: [
          Center(
            child: Container(
              width: 300.0,
              height: 300.0,
              decoration: BoxDecoration(
                color: const Color(0xff7c94b6),
                image: DecorationImage(
                  image: NetworkImage(data["picture"]["large"]),
                  fit: BoxFit.cover,
                ),
                border: Border.all(
                  color: Colors.red,
                  width: 4.0,
                ),
              ),
            ),
          ),
          Text(data['name']['last'] + ", " + data['name']['first']),
          Text(data['gender']),
          Text(data['phone']),
          Text(data['email']),
        ],
      ));
}
