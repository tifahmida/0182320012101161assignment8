import 'package:flutter/material.dart';
import 'package:flutter_application_1/profile_page.dartstatefulwidget.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.greenAccent,
        title: const Text("My Flutter Project"),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.person)),
        ],
      ),

      drawer: Drawer(
        child: ListView(
          children: [
            const UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Colors.green),
              accountName: Text("Name"),
              accountEmail: Text("Email"),
            ),
            ListTile(
              onTap: () {},
              leading: const Icon(Icons.home),
              title: const Text("Home Page"),
            ),
            const Divider(),
            ListTile(
              onTap: () {},
              leading: const Icon(Icons.person),
              title: const Text("Profile Page"),
            ),
          ],
        ),
      ),

      body: Column(
        children: [
          Text(
            "Hello",
            style: GoogleFonts.lobster(
              textStyle: const TextStyle(fontSize: 30),
            ),
          ),
          Image.asset('assets/images/flutter_12.jpg', height: 100),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return ProfilePage();
                        },
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    // backgroundColor: Colors.brown,
                    // foregroundColor: Colors.white,
                    // fixedSize: Size(200, 20),
                  ),
                  child: Text("Elevated"),
                ),
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    // backgroundColor: Colors.brown,
                    // foregroundColor: Colors.white,
                    // fixedSize: Size(200, 20),
                  ),
                  child: Text("Texted"),
                ),
                OutlinedButton(onPressed: () {}, child: Text("Outlined")),
              ],
            ),
          ),
          // SizedBox(height: 20),
          Container(height: 100, width: 100, color: Colors.blueGrey),
        ],
      ),
    );
  }
}
