import 'package:flutter/material.dart';
import 'package:gestiondenote/services/database_service.dart';
import 'package:gestiondenote/screens/login_screen.dart'; // Pour la redirection

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  void _signup() async {
    // Vérifier si le formulaire est valide
    if (_formKey.currentState!.validate()) {
      // Vérifier si le mot de passe et sa confirmation sont identiques
      if (_passwordController.text != _confirmPasswordController.text) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Les mots de passe ne correspondent pas.'),
          ),
        );
      } else {
        final dbService = DatabaseService();
        await dbService.insertUser(
          _emailController.text,
          _passwordController.text,
        );

        // Rediriger vers l'écran de connexion après l'inscription réussie
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginScreen()),
        );
      }
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          // AJOUTEZ LE WIDGET Form
          key: _formKey, // Associez la clé au formulaire
          child: Column(
            children: <Widget>[
              const Text(
                "Créez votre compte",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24.0),
              TextFormField(
                controller: _nomController,
                decoration: const InputDecoration(
                  labelText: "Entrer votre nom",
                ),
                validator: (value) {
                  // AJOUTEZ LE VALIDATEUR
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer votre nom';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24.0),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: "Email address"),
                validator: (value) {
                  // AJOUTEZ LE VALIDATEUR
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer votre email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                controller: _passwordController,
                decoration: const InputDecoration(labelText: "Password"),
                obscureText: true,
                validator: (value) {
                  // AJOUTEZ LE VALIDATEUR
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer un mot de passe';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                // Nouveau champ
                controller: _confirmPasswordController,
                decoration: const InputDecoration(
                  labelText: "Confirm password",
                ),
                obscureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez confirmer votre mot de passe';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24.0),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                onPressed: _signup,
                child: const Text("SIGN UP"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
