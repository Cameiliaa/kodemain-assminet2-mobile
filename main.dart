# kodemain-assminet2-mobile

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SignupPage(),
    );
  }
}
class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController namaC = TextEditingController();
  final TextEditingController nimC = TextEditingController();
  final TextEditingController alamatC = TextEditingController();
  final TextEditingController waC = TextEditingController();
  final TextEditingController emailC = TextEditingController();
  final TextEditingController passC = TextEditingController();

  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<void> daftar() async {
    if (namaC.text.isEmpty ||
        nimC.text.isEmpty ||
        alamatC.text.isEmpty ||
        waC.text.isEmpty ||
        emailC.text.isEmpty ||
        passC.text.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Semua data wajib diisi")));
      return;
    }

    try {
      UserCredential user = await auth.createUserWithEmailAndPassword(
        email: emailC.text,
        password: passC.text,
      );

      await firestore.collection("users").doc(user.user!.uid).set({
        "nama": namaC.text,
        "nim": nimC.text,
        "alamat": alamatC.text,
        "no_wa": waC.text,
        "email": emailC.text,
        "created_at": DateTime.now(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Pendaftaran berhasil")));

      namaC.clear();
      nimC.clear();
      alamatC.clear();
      waC.clear();
      emailC.clear();
      passC.clear();
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Signup")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: namaC, decoration: const InputDecoration(labelText: "Nama")),
              TextField(controller: nimC, decoration: const InputDecoration(labelText: "NIM")),
              TextField(controller: alamatC, decoration: const InputDecoration(labelText: "Alamat")),
              TextField(
                controller: waC,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: "No WhatsApp"),
              ),
              TextField(
                controller: emailC,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(labelText: "Email"),
              ),
              TextField(
                controller: passC,
                obscureText: true,
                decoration: const InputDecoration(labelText: "Password"),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: daftar,
                child: const Text("DAFTAR"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
