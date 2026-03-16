import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // var arrName = ['Ram', 'Syam', 'Mohan', 'Ankit', 'Dev', 'Cheeku'];
    var emailText = TextEditingController();
    var passText = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: Text('Second page'),
      ),

      body: Center(
        child: Container(
          width: 300,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: emailText,
                // enabled: false, [it will use when we want to use disable border ]
                decoration: InputDecoration(
                  hintText: 'Enter Email:',

                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: Colors.red, width: 3),
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(),
                  ),

                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: Colors.grey, width: 1),
                  ),

                  // suffixText: "Username Exists",
                  suffixIcon: IconButton(
                    icon: Icon(Icons.remove_red_eye),
                    onPressed: () {},
                  ),

                  prefixIcon: Icon(Icons.email),
                ),
              ),

              Container(height: 10),

              TextField(
                controller: passText,
                obscureText: true,
                decoration: InputDecoration(
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: Colors.blue),
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(),
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  String Email = emailText.text.toString();
                  String Pass = passText.text;

                  print('E-mail: $Email, Password: $Pass');
                },
                child: Text('Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
