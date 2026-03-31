import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AproposPage extends StatelessWidget {
  const AproposPage({super.key});

  Future<void> _ouvrirSite() async {
    final uri = Uri.parse('https://votre-site.com');
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('A propos')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              height: 300,
              width: 300,
              alignment: Alignment.center,
              child: Image.asset(
                'assets/images/img_apropos_cover.png',
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(width: 36),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Le Jeu des Footballeurs',
                    style: TextStyle(fontSize: 28),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Testez vos connaissances sur les joueurs de football. '
                    'Identifiez les plus grandes stars du ballon rond !',
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Version 1.0',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _ouvrirSite,
                    child: const Text('Visiter le site'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

