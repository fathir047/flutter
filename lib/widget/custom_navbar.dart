import 'package:flutter/material.dart';

class CustomNavbar extends StatelessWidget implements PreferredSizeWidget {
  final String activePage;

  const CustomNavbar({super.key, required this.activePage});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFF3F51B5),
      title: const Text("RUANGIN"),
      actions: [
        navButton(context, "Home", "/home"),
        navButton(context, "Ruangan", "/ruangan"),
        //navButton(context, "Booking", "/booking"),
      ],
    );
  }

  Widget navButton(BuildContext context, String label, String route) {
    final bool isActive = activePage == route;

    return TextButton(
      onPressed: () {
        if (!isActive) {
          Navigator.pushReplacementNamed(context, route);
        }
      },
      child: Text(
        label,
        style: TextStyle(
          color: Colors.white,
          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          decoration: isActive ? TextDecoration.underline : TextDecoration.none,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
