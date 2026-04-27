import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app_state.dart';

class LoginScreen extends StatelessWidget {
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);

    return Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("LOGIN", style: TextStyle(fontSize: 30)),

              SizedBox(height: 20),

              TextField(
                controller: controller,
                decoration: InputDecoration(labelText: "Username"),
              ),

              SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  appState.login(controller.text);
                },
                child: Text("Login"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}