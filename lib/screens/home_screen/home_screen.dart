import 'package:flutter/material.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController email=TextEditingController();
  TextEditingController password=TextEditingController();
  final formKey=GlobalKey<FormState>();
  bool _obscure = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(

body: Form(
  key: formKey,

  child:Stack(
    children: [
      ListView(
        padding: EdgeInsets.all(20),
        children: [
          SizedBox(height: 100,),
          Image.asset(
            "assets/images/profile.png",
            height: 100,
          ),

          const SizedBox(height: 20),
          const Text(
            "Login Here",textAlign:TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Please enter your email and password to get started",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w300,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 20),


          SizedBox(height: 10,),
          TextFormField(
            controller: email,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
                hintText: "Email",
                prefixIcon: Icon(Icons.email),
                border: OutlineInputBorder()
            ),
            validator: (value)
            {
              if(value==null||value.isEmpty)
              {
                return "Enter your email";
              }
              return null;
            },
          ),
          SizedBox(height: 10,),
          TextFormField(
            controller: password,
            obscureText: _obscure,
            decoration: InputDecoration(
              hintText: "Password",
              prefixIcon: const Icon(Icons.lock),
              suffixIcon: IconButton(
                icon: Icon(_obscure ? Icons.visibility : Icons.visibility_off),
                onPressed: () {
                  setState(() {
                    _obscure = !_obscure;
                  });
                },
              ),
              border: const OutlineInputBorder(),
            ),
            validator: (value) {
              if(value == null || value.isEmpty) {
                return "Enter your password";
              }
              return null;
            },
          ),

          SizedBox(height: 15,),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () {
                if(formKey.currentState!.validate())
                {
                }
                // Button click logic
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text("Click here to login",style: TextStyle(fontSize: 12),),

            ),
          ),
          SizedBox(height: 15,),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(onPressed: () {},
                  child: Text("Forget Password?",)
              ),
            ],
          ),
          SizedBox(height: 20,),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: OutlinedButton(
              onPressed:() {},
              style: OutlinedButton.styleFrom(

                // backgroundColor: Colors.blue,
                // foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),

                ),
              ),
              child: Text("Don't have an account?"
                  " Register Here"
                ,style: TextStyle(fontSize: 12, color: Colors.indigo),),
            ),
          )
        ],

      ),
      Positioned(
        top: -130,
          right: -130,
          child:Container(
        height: 300,
        width: 300,
        decoration: BoxDecoration(
          color: Colors.indigo.withAlpha(128),
          shape: BoxShape.circle,
        ),
      )
      ),
      Positioned(
          top: -70,
          right: -70,
          child:Container(
            height: 200,
            width: 200,
            decoration: BoxDecoration(
              color: Colors.indigo.withAlpha(128),
              shape: BoxShape.circle,
            ),
          )
      )
    ],
  )
),
    );
  }
}
