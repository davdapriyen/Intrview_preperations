import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Sharedprefscreeen extends StatefulWidget {
  const Sharedprefscreeen({super.key});

  @override
  State<Sharedprefscreeen> createState() => _SharedprefscreeenState();
}

class _SharedprefscreeenState extends State<Sharedprefscreeen> {
  TextEditingController name = TextEditingController();

  static const String KAYNAME = "name";
  String namevalue = "";

  @override
  void initState() {
    super.initState();
    getvalue(); // value load at start
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("SharedPreference Screen"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 100),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              controller: name,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Enter your name",
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              var pref = await SharedPreferences.getInstance();
              await pref.setString(KAYNAME, name.text.toString());

              setState(() {
                namevalue = name.text.toString();
              }
              );
            },
            child: const Text("Submit"),
          ),
          const SizedBox(height: 30),
          Text(
            "Saved Value: $namevalue",
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  void getvalue() async {
    var prefs = await SharedPreferences.getInstance();
    var getname = prefs.getString(KAYNAME);
    if (getname != null) {
      setState(() {
        namevalue = getname;
      });
    }
  }
}
