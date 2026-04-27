import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app_state.dart';
import 'package:image_picker/image_picker.dart';

class SettingsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Settings")),

      body: Column(
        children: [

          // 🌐 Language
          DropdownButton<String>(
            value: appState.locale.languageCode,
            items: [
              DropdownMenuItem(value: 'vi', child: Text('Vietnamese')),
              DropdownMenuItem(value: 'en', child: Text('English')),
            ],
            onChanged: (v) {
              if (v != null) appState.changeLang(v);
            },
          ),

          // 🌙 Theme
          SwitchListTile(
            title: Text("Dark mode"),
            value: appState.themeMode == ThemeMode.dark,
            onChanged: (_) => appState.toggleTheme(),
          ),

          // 🖼 Avatar
          ElevatedButton(
            onPressed: () async {
              final picker = ImagePicker();
              final img = await picker.pickImage(source: ImageSource.gallery);

              if (img != null) {
                appState.setAvatar(img.path);
              }
            },
            child: Text("Change Avatar"),
          ),
        ],
      ),
    );
  }
}