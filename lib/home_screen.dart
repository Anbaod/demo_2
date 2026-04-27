import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app_state.dart';
import 'setting_screen.dart';

class HomeScreen extends StatelessWidget {
  String hardcode(String lang) {
    return lang == 'vi' ? "Xin chào" : "Hello";
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    String lang = appState.locale.languageCode;

    return Scaffold(
      appBar: AppBar(
        title: Text("Home - ${appState.user}"),

        actions: [
          IconButton(
            icon: Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => SettingsScreen()),
              );
            },
          ),

          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () => appState.logout(),
          ),
        ],
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // 🖼 Avatar
            CircleAvatar(
              radius: 50,
              backgroundImage: appState.avatar != null
                  ? FileImage(File(appState.avatar!))
                  : null,
              child: appState.avatar == null ? Icon(Icons.person) : null,
            ),

            SizedBox(height: 20),

            Text(
              hardcode(lang),
              style: TextStyle(fontSize: 30),
            ),

            SizedBox(height: 10),

            Text("Language: $lang"),
            Text("Theme: ${appState.themeMode}"),
          ],
        ),
      ),
    );
  }
}