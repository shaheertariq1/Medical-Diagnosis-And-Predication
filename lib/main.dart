import 'package:flutter/material.dart'; 
import 'package:firebase_core/firebase_core.dart'; 
import 'package:firebase_auth/firebase_auth.dart'; 
 
void main() async { 
  WidgetsFlutterBinding.ensureInitialized(); 
  await Firebase.initializeApp(); 
  runApp(MyApp()); 
} 
 
class MyApp extends StatelessWidget { 
  @override 
  Widget build(BuildContext context) { 
    return MaterialApp( 
      title: 'Firebase Auth Demo', 
      home: AuthScreen(), 
    ); 
  } 
} 
 
class AuthScreen extends StatefulWidget { 
  @override 
  _AuthScreenState createState() => _AuthScreenState(); 
} 
 
class _AuthScreenState extends State<AuthScreen> { 
  final FirebaseAuth _auth = FirebaseAuth.instance; 
 
  final emailController = TextEditingController(); 
  final passwordController = TextEditingController(); 
  String message = ''; 
 
  Future<void> signIn() async { 
    try { 
      await _auth.signInWithEmailAndPassword( 
        email: emailController.text.trim(), 
        password: passwordController.text.trim(), 
      ); 
      setState(() => message = 'Login successful!'); 
    } catch (e) { 
      setState(() => message = 'Login failed: $e'); 
    } 
  } 
 
  Future<void> register() async { 
    try { 
      await _auth.createUserWithEmailAndPassword( 
        email: emailController.text.trim(), 
        password: passwordController.text.trim(), 
      ); 
      setState(() => message = 'Registration successful!'); 
    } catch (e) { 
      setState(() => message = 'Registration failed: $e'); 
    } 
  } 
 
  @override 
  Widget build(BuildContext context) { 
    return Scaffold( 
      appBar: AppBar(title: Text('Firebase Auth')), 
      body: Padding( 
        padding: EdgeInsets.all(20), 
        child: Column( 
          children: [ 
            TextField( 
              controller: emailController, 
              decoration: InputDecoration(labelText: 'Email'), 
            ), 
            TextField( 
              controller: passwordController, 
              decoration: InputDecoration(labelText: 'Password'), 
              obscureText: true, 
            ), 
            const SizedBox(height: 20), 
            ElevatedButton(onPressed: signIn, child: Text('Login')), 
            ElevatedButton(onPressed: register, child: Text('Register')), 
            const SizedBox(height: 20), 
            Text(message, style: TextStyle(color: Colors.red)), 
          ], 
        ), 
      ), 
    ); 
  } 
}