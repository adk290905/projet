import 'package:flutter/material.dart';

import 'apropos_page.dart';
import 'contact_page.dart';
import 'jeu_page.dart';
import 'quitter_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Accueil')),
      body: Column(
        children: [
          const Expanded(
            child: Center(
              child: Text(
                'Bienvenue dans le Jeu des Footballeurs !',
                style: TextStyle(fontSize: 20),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const JeuPage()),
                      );
                    },
                    child: Container(
                      color: Colors.blue.withValues(alpha: 0.35),
                      child: const _MenuTile(
                        icon: Icons.sports_soccer,
                        label: 'Jeu',
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const AproposPage()),
                      );
                    },
                    child: Container(
                      color: Colors.yellow.withValues(alpha: 0.35),
                      child: const _MenuTile(
                        icon: Icons.info,
                        label: 'A propos',
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const ContactPage()),
                      );
                    },
                    child: Container(
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/fond_contact.jpg'),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Container(
                        color: Colors.black.withValues(alpha: 0.35),
                        child: const _MenuTile(
                          icon: Icons.contact_mail,
                          label: 'Contact',
                          iconColor: Colors.white,
                          textColor: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const QuitterPage()),
                      );
                    },
                    child: Container(
                      color: Colors.red.withValues(alpha: 0.35),
                      child: const _MenuTile(
                        icon: Icons.exit_to_app,
                        label: 'Quitter',
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({
    required this.icon,
    required this.label,
    this.iconColor,
    this.textColor,
  });

  final IconData icon;
  final String label;
  final Color? iconColor;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    final effectiveIconColor = iconColor ?? Colors.black87;
    final effectiveTextColor = textColor ?? Colors.black87;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 56, color: effectiveIconColor),
          const SizedBox(height: 10),
          Text(
            label,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: effectiveTextColor,
            ),
          ),
        ],
      ),
    );
  }
}

