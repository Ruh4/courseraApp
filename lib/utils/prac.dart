import "package:flutter/material.dart";

void main() {
runApp(MyApp());
}
enum Gender {male,female};
class MyApp extends Stateless Widget{
@override
Widget build(BuildContext context) {
return MaterialApp(
home:SignUp(),
);
}
}
class SignUp extends Stateful Widget{
@override
State<SignUp> createState() =>_SignUpState();
}
class _SignUpState extends State<SignUp>{

final emailController = TextEditingController();
final passwordController = TextEditingController();
bool hidePassword = true;
Gender? selectedGender;
final _formKey = GloablKey<FormState>();

String> emailValidator(String? value){
if(value == null || value.isEmpty){	
return 'Email is required';
}
final emailRegex =
RegExp(r'^[a-zA-Z0-9]+@[a-zA-Z0-9]+\.[a-zA-Z]+$');
if(!emailRegex.hasMatch(value)){
return 'Please enter a valid email address';
}
return null;

void Login(){
Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen()));
}
@override
Widget build(BuildContext context){
return Scaffold(
AppBar(	title: Text("signUp")),
body:Padding(
padding: EdgeInsets.all(16.0),
child:Form(
key: _formKey,
child:Column(
children:[
TextFormField(
controller: emailController,
decoration: InputDecoration(labelText: 'Email'),
validator: emailValidator,
),
TextFormField(
controller: passwordController,
decoration:InputDecoration(labelText: 'Password',),
obscureText: hidePassword,
),
validator:(v) {
if(v == null || v.length < 6){
return 'Password must be at least 6 characters long';
}
return null;
},
),
DropdownButtonFormField<Gender> (
hint: text('Select gender'),
value:selectedGender,
items: [
DropdownMenuiItems(value:Gender.male,child(Text('Male'))),
DropdownMenuItems(value.Gender.female,child(Text('Female')),

onChanged:(value) {
setState(() {
selectedGender = value;
});
},
),
ElevatedButton(onPressed:(){
Login();
},
child:(Text('Register'))),
],