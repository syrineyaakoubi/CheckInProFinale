import 'package:flutter/material.dart';

class Inscr extends StatefulWidget {
  const Inscr({super.key});

  @override
  State<Inscr> createState() => _InscrState();
}

class _InscrState extends State<Inscr> {
  final _formKey = GlobalKey<FormState>();

  bool _obscurePassword = true;

  // ---------- Contrôles de saisie ----------

  String? _validateNom(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Veuillez saisir votre nom";
    } else {
      return null;
    }
  }

  String? _validatePrenom(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Veuillez saisir votre prénom";
    } else {
      return null;
    }
  }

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

  // Icône œil : choix de l'icône avec if / else
  Icon _buildVisibilityIcon() {
    if (_obscurePassword) {
      return const Icon(Icons.visibility_off);
    } else {
      return const Icon(Icons.visibility);
    }
  }

  // Afficher / masquer le mot de passe avec if / else
  void _togglePasswordVisibility() {
    setState(() {
      if (_obscurePassword) {
        _obscurePassword = false;
      } else {
        _obscurePassword = true;
      }
    });
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Compte créé avec succès'),
        ),
      );

      Navigator.pop(context);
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
                padding: const EdgeInsets.only(
                    right: 50, bottom: 20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                      // Logo
                      Padding(
                        padding: const EdgeInsets.only(
                            left: 25, top: 15),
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

                      // Titre
                      const Padding(
                        padding: EdgeInsets.only(
                            left: 115, top: 10, bottom: 10),
                        child: Text(
                          "S'inscrire",
                          style: TextStyle(
                            fontSize: 40,
                            color: Color(0xFF02113c),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      // Avatar
                      const Padding(
                        padding: EdgeInsets.only(left: 140),
                        child: CircleAvatar(
                          radius: 60,
                          backgroundColor: Color(0xFFE3E9F5),
                          child: Icon(
                            Icons.person,
                            size: 60,
                            color: Color(0xFF02113c),
                          ),
                        ),
                      ),

                      // Nom et prénom
                      Row(
                        children: [
                          SizedBox(
                            width: 180,
                            child: Padding(
                              padding: const EdgeInsets.only(
                                  left: 50, top: 15),
                              child: TextFormField(
                                textInputAction: TextInputAction.next,
                                autovalidateMode:
                                    AutovalidateMode.onUserInteraction,
                                validator: _validateNom,
                                decoration: const InputDecoration(
                                  labelText: 'Nom',
                                  border: OutlineInputBorder(),
                                  prefixIcon: Icon(Icons.person),
                                ),
                              ),
                            ),
                          ),

                          SizedBox(
                            width: 160,
                            child: Padding(
                              padding: const EdgeInsets.only(
                                  left: 30, top: 15),
                              child: TextFormField(
                                textInputAction: TextInputAction.next,
                                autovalidateMode:
                                    AutovalidateMode.onUserInteraction,
                                validator: _validatePrenom,
                                decoration: const InputDecoration(
                                  labelText: 'Prénom',
                                  border: OutlineInputBorder(),
                                  prefixIcon: Icon(Icons.person),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      // Email
                      SizedBox(
                        width: 370,
                        child: Padding(
                          padding: const EdgeInsets.only(
                              top: 10, bottom: 10, left: 50),
                          child: TextFormField(
                            keyboardType: TextInputType.emailAddress,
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

                      // Mot de passe
                      SizedBox(
                        width: 370,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 50),
                          child: TextFormField(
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
                                icon: _buildVisibilityIcon(),
                                onPressed: _togglePasswordVisibility,
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Bouton inscription
                      SizedBox(
                        width: 370,
                        height: 55,
                        child: Padding(
                          padding: const EdgeInsets.only(
                              top: 15, left: 50),
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  const Color(0xFF02113c),
                            ),
                            onPressed: _submit,
                            icon: const Icon(
                              Icons.person_add,
                              color: Colors.white,
                            ),
                            label: const Text(
                              "S'inscrire",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Retour connexion
                      Padding(
                        padding: const EdgeInsets.only(
                            left: 70, top: 15),
                        child: Row(
                          children: [
                            const Text("Vous avez un compte?   "),
                            InkWell(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: const Text(
                                "Se connecter",
                                style: TextStyle(
                                  color: Color.fromARGB(
                                      255, 54, 73, 112),
                                  fontWeight: FontWeight.bold,
                                  decoration:
                                      TextDecoration.underline,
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