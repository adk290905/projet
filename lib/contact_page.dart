import 'package:flutter/material.dart';

class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _prenomController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  @override
  void dispose() {
    _nomController.dispose();
    _prenomController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _envoyer() {
    print('Nom: ${_nomController.text}');
    print('Prénom: ${_prenomController.text}');
    print('E-mail: ${_emailController.text}');
    print('Message: ${_messageController.text}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contact')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Une question, une suggestion ? Écris-nous via ce formulaire.',
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 36),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Nom'),
                    TextFormField(controller: _nomController),
                    const SizedBox(height: 12),
                    const Text('Prénom'),
                    TextFormField(controller: _prenomController),
                    const SizedBox(height: 12),
                    const Text('E-mail'),
                    TextFormField(controller: _emailController),
                    const SizedBox(height: 12),
                    const Text('Message'),
                    TextFormField(
                      controller: _messageController,
                      maxLines: 4,
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: _envoyer,
                      child: const Text('Envoyer'),
                    ),
                    const SizedBox(height: 20),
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

