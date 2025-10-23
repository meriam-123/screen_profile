import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profil Utilisateur',
      theme: ThemeData(
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF4C6444), // Vert foncé
          secondary: Color(0xFF809671), // Vert olive
          surface: Color(0xFFE5E0D8), // Fond principal
          background: Color(0xFFE5D2B8), // Arrière-plan doux
        ),
      ),
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  File? _image;
  final ImagePicker _picker = ImagePicker();

  String name = "Utilisateur inconnu";
  String email = "exemple@email.com";
  String phone = "+216 00 000 000";
  String bio = "Bienvenue sur mon profil  🌿";

  Future<void> _pickImage() async {
    final pickedFile =
        await _picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  void _editProfile() {
    String tempName = name;
    String tempEmail = email;
    String tempPhone = phone;
    String tempBio = bio;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Modifier le profil"),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  decoration: const InputDecoration(labelText: "Nom"),
                  controller: TextEditingController(text: tempName),
                  onChanged: (value) => tempName = value,
                ),
                TextField(
                  decoration: const InputDecoration(labelText: "Email"),
                  controller: TextEditingController(text: tempEmail),
                  onChanged: (value) => tempEmail = value,
                ),
                TextField(
                  decoration: const InputDecoration(labelText: "Téléphone"),
                  controller: TextEditingController(text: tempPhone),
                  onChanged: (value) => tempPhone = value,
                ),
                TextField(
                  decoration: const InputDecoration(labelText: "Bio"),
                  controller: TextEditingController(text: tempBio),
                  onChanged: (value) => tempBio = value,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Annuler")),
            ElevatedButton(
                onPressed: () {
                  setState(() {
                    name = tempName;
                    email = tempEmail;
                    phone = tempPhone;
                    bio = tempBio;
                  });
                  Navigator.pop(context);
                },
                child: const Text("Enregistrer")),
          ],
        );
      },
    );
  }

  void _changePassword() {
    String oldPassword = "";
    String newPassword = "";

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Changer le mot de passe"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                decoration:
                    const InputDecoration(labelText: "Ancien mot de passe"),
                obscureText: true,
                onChanged: (value) => oldPassword = value,
              ),
              TextField(
                decoration:
                    const InputDecoration(labelText: "Nouveau mot de passe"),
                obscureText: true,
                onChanged: (value) => newPassword = value,
              ),
            ],
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Annuler")),
            ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Mot de passe changé !")));
                },
                child: const Text("Changer")),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colors.surface,
      appBar: AppBar(
        title: const Text('Profil'),
        backgroundColor: colors.primary,
        centerTitle: true,
        elevation: 3,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Photo de profil
                GestureDetector(
                  onTap: _pickImage,
                  child: Stack(
                    children: [
                      CircleAvatar(
                        radius: 70,
                        backgroundColor: colors.secondary.withOpacity(0.3),
                        backgroundImage:
                            _image != null ? FileImage(_image!) : null,
                        child: _image == null
                            ? const Icon(Icons.person,
                                size: 80, color: Color(0xFFACB087))
                            : null,
                      ),
                      Positioned(
                        bottom: 0,
                        right: 4,
                        child: Container(
                          decoration: BoxDecoration(
                            color: colors.primary,
                            shape: BoxShape.circle,
                          ),
                          padding: const EdgeInsets.all(8),
                          child: const Icon(Icons.camera_alt,
                              color: Colors.white, size: 20),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Nom, email, téléphone
                Text(
                  name,
                  style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4C6444)),
                  textAlign: TextAlign.center,
                ),
                Text(
                  email,
                  style: const TextStyle(color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
                Text(
                  phone,
                  style: const TextStyle(color: Colors.grey),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 25),

                // Bio
                Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE5D2B8),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    bio,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Color(0xFF4C6444),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),

                const SizedBox(height: 25),

                // Bouton Modifier le profil
                ElevatedButton.icon(
                  onPressed: _editProfile,
                  icon: const Icon(Icons.edit, size: 20),
                  label: const Text(
                    "Modifier le profil",
                    style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF809671),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation: 5,
                  ),
                ),

                const SizedBox(height: 15),

                // Bouton Modifier le mot de passe
                ElevatedButton.icon(
                  onPressed: _changePassword,
                  icon: const Icon(Icons.lock, size: 20),
                  label: const Text(
                    "Modifier le mot de passe",
                    style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF809671),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation: 5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
