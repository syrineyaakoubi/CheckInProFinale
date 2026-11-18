import 'package:flutter/material.dart';
import 'inscription.dart';
import 'pointage_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: const Login(),
    );
  }
}

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // ---------- Contrôles de saisie ----------

  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Veuillez saisir votre email";
    } else {
      String email = value.trim();
      final emailRegex = RegExp(r'^[\w.-]+@[\w.-]+\.[a-zA-Z]{2,}$');

      if (emailRegex.hasMatch(email)) {
        return null;
      } else {
        return "Format d'email invalide";
      }
    }
  }

  String? _validatePassword(String? value) {
    String password = '';

    if (value != null) {
      password = value;
    } else {
      password = '';
    }

    if (password.isEmpty) {
      return "Veuillez saisir votre mot de passe";
    } else {
      if (password.length < 6) {
        return "Le mot de passe doit contenir au moins 6 caractères";
      } else {
        return null;
      }
    }
  }

  // Validation du formulaire et redirection vers la page de pointage en cas de succès
  void _submit() {
    if (_formKey.currentState!.validate()) {
      // Afficher un message de succès
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Connexion réussie'),
        ),
      );

      // Rediriger vers la page de pointage et supprimer la page de login de la pile de navigation
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const PointageScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: SizedBox(
            width: 400,
            child: Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.only(right: 50, bottom: 20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 25, top: 15),
                        child: Row(
                          children: [
                            Image.asset(
                              'assets/images/logo_checkinPro.png',
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            ),
                            const Text("CheckinPro"),
                          ],
                        ),
                      ),
                      const Padding(
                        padding:
                            EdgeInsets.only(left: 73, top: 15, bottom: 15),
                        child: Text(
                          "Se Connecter",
                          style: TextStyle(
                              fontSize: 40,
                              color: Color(0xFF02113c),
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.only(left: 140),
                        child: CircleAvatar(
                          radius: 60,
                          backgroundColor: Color(0xFFE3E9F5),
                          child: Icon(Icons.person,
                              size: 60, color: Color(0xFF02113c)),
                        ),
                      ),
                      SizedBox(
                        width: 370,
                        child: Padding(
                          padding: const EdgeInsets.only(
                              top: 20, bottom: 10, left: 50),
                          child: TextFormField(
                            controller: _emailController,
                            textInputAction: TextInputAction.next,
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            validator: _validateEmail,
                            decoration: const InputDecoration(
                              labelText: 'Email',
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.email),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 370,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 50),
                          child: TextFormField(
                            controller: _passwordController,
                            obscureText: _obscurePassword,
                            textInputAction: TextInputAction.done,
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            validator: _validatePassword,
                            onFieldSubmitted: (_) => _submit(),
                            decoration: InputDecoration(
                              labelText: 'Mot de passe',
                              border: const OutlineInputBorder(),
                              prefixIcon: const Icon(Icons.lock),
                              suffixIcon: IconButton(
                                icon: Icon(_obscurePassword
                                    ? Icons.visibility_off
                                    : Icons.visibility),
                                onPressed: () {
                                  setState(() {
                                    _obscurePassword = !_obscurePassword;
                                  });
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 370,
                        height: 55,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 15, left: 50),
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF02113c),
                            ),
                            onPressed: _submit,
                            icon: const Icon(Icons.login, color: Colors.white),
                            label: const Text(
                              'Se connecter',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 70, top: 15),
                        child: Row(
                          children: [
                            const Text("Vous n'avez pas de compte?   "),
                            InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => const Inscr()),
                                );
                              },
                              child: const Text(
                                "S'inscrire",
                                style: TextStyle(
                                  color: Color.fromARGB(255, 54, 73, 112),
                                  fontWeight: FontWeight.bold,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}