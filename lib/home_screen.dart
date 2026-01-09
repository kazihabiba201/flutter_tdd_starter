import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  static const Key loginButtonKey = Key('MyHomePage_loginButtonKey');
  static const Key usernameInputKey = Key('MyHomePage_usernameInputKey');
  static const Key passwordInputKey = Key('MyHomePage_passwordInputKey');

  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  TextEditingController usernameController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  bool isLoginEnable = false;

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        debugShowCheckedModeBanner: false,
        home: Scaffold(appBar: AppBar(
          title: const Text('TDD'),
        ),
          body: Column(
            children: [
              TextField(
                key: MyHomePage.usernameInputKey,
                controller: usernameController,
                onChanged: (value) => _checkEnable(),
                decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'username'
                ),
              ),

              TextField(
                key: MyHomePage.passwordInputKey,
                controller: passwordController,
                onChanged: (value) => _checkEnable(),
                decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'password'
                ),
                obscureText: true,
              ),

              ElevatedButton(
                key: MyHomePage.loginButtonKey,
                onPressed: isLoginEnable ? () {} : null,
                child: const Text('Login'),
              ),
            ],
          ),)
    );
  }

  void _checkEnable(){
    if (usernameController.text.isEmpty || passwordController.text.isEmpty){
      setState(() {
        isLoginEnable = false;
      });
    }else{
     setState(() {
       isLoginEnable = true;
     });
    }

}}

