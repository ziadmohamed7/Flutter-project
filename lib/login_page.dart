import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {

   var emailController = TextEditingController();
   var passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding:  EdgeInsets.all(20.0),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Login',
                  style: TextStyle(
                    fontSize: 30.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(
                  height: 30.0,
                ),
                TextFormField(
                  controller:emailController,
                  onFieldSubmitted: (String value){
                    print(value);
                  },
                  onChanged: (String value){
                    print(value);
                  },
                  decoration: InputDecoration(
                    labelText: 'Email Address',
                    border:OutlineInputBorder(),
                    prefixIcon: Icon(
                      Icons.email,
                      color: Colors.purple,
                    ),
                  ),

                ),
                SizedBox(
                  height: 16.0,
                ),
                TextFormField(
                  controller:passwordController,
                  obscureText: true,
                  onFieldSubmitted: (String value){
                    print(value);
                  },
                  onChanged: (String value){
                    print(value);
                  },
                  decoration: InputDecoration(
                    labelText: 'Password',
                    border:OutlineInputBorder(),
                    prefixIcon: Icon(
                      Icons.lock,
                      color: Colors.purple,
                    ),
                    suffixIcon: Icon(
                      Icons.remove_red_eye,
                    ),
                  ),

                ),
                SizedBox(
                  height: 16.0,
                ),
                Container(
                  width: double.infinity,
                  color: Colors.blue,
                  child: TextButton(onPressed: (){
                    print(emailController.text);
                    print(passwordController.text);
                  }, child: Text(
                      'LOGIN',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold
                    ),
                  ),
                  ),
                ),
                SizedBox(
                  height: 10.0,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Don\'t have an account?',
                    ),
                    TextButton(onPressed: (){}, child: Text(
                        'Register Now',
                      style: TextStyle(
                        fontSize: 15.0,
                      ),
                    ),),
                  ],
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
