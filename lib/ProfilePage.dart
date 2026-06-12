import 'package:url_launcher/url_launcher.dart';
import 'package:my_flutter_labs/ProfilePage.dart';
import 'package:encrypted_shared_preferences/encrypted_shared_preferences.dart';
import 'package:flutter/material.dart';

// Repository class for saving/loading profile data securely
class UserRepository {
  final EncryptedSharedPreferences encryptedPrefs = EncryptedSharedPreferences();

  Future<void> saveData({
    required String firstName,
    required String lastName,
    required String phone,
    required String email,
  }) async {
    await encryptedPrefs.setString('firstName', firstName);
    await encryptedPrefs.setString('lastName', lastName);
    await encryptedPrefs.setString('phone', phone);
    await encryptedPrefs.setString('email', email);
  }

  Future<Map<String, String>> loadData() async {
    return {
      'firstName': await encryptedPrefs.getString('firstName') ?? '',
      'lastName': await encryptedPrefs.getString('lastName') ?? '',
      'phone': await encryptedPrefs.getString('phone') ?? '',
      'email': await encryptedPrefs.getString('email') ?? '',
    };
  }
}

// Second page (ProfilePage)
class ProfilePage extends StatefulWidget {
  final String loginName;
  const ProfilePage({super.key, required this.loginName});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final repo = UserRepository();

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadProfile();

    // Save automatically when text changes
    firstNameController.addListener(_saveProfile);
    lastNameController.addListener(_saveProfile);
    phoneController.addListener(_saveProfile);
    emailController.addListener(_saveProfile);
  }

  Future<void> _loadProfile() async {
    final data = await repo.loadData();
    setState(() {
      firstNameController.text = data['firstName']!;
      lastNameController.text = data['lastName']!;
      phoneController.text = data['phone']!;
      emailController.text = data['email']!;
    });
  }

  Future<void> _saveProfile() async {
    await repo.saveData(
      firstName: firstNameController.text,
      lastName: lastNameController.text,
      phone: phoneController.text,
      email: emailController.text,
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Unsupported'),
          content: const Text('This URL type is not supported on this device.'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK')),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Welcome Back ${widget.loginName}')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: firstNameController, decoration: const InputDecoration(labelText: 'First Name')),
            TextField(controller: lastNameController, decoration: const InputDecoration(labelText: 'Last Name')),
            Row(
              children: [
                Flexible(
                  child: TextField(controller: phoneController, decoration: const InputDecoration(labelText: 'Phone Number')),
                ),
                IconButton(icon: const Icon(Icons.phone), onPressed: () => _launchUrl('tel:${phoneController.text}')),
                IconButton(icon: const Icon(Icons.sms), onPressed: () => _launchUrl('sms:${phoneController.text}')),
              ],
            ),
            Row(
              children: [
                Flexible(
                  child: TextField(controller: emailController, decoration: const InputDecoration(labelText: 'Email address')),
                ),
                IconButton(icon: const Icon(Icons.mail), onPressed: () => _launchUrl('mailto:${emailController.text}')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}