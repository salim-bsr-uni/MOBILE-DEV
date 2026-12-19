import 'package:flutter/material.dart';
import '../models/user.dart';
import 'login_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _isAuthenticated = false;
  User? _currentUser;

  void _handleLoginSuccess(User user) {
    setState(() {
      _currentUser = user;
      _isAuthenticated = true;
    });
  }

  void _handleLogout() {
    setState(() {
      _currentUser = null;
      _isAuthenticated = false;
    });
    Navigator.pop(context); // Close the drawer
  }

  Future<void> _openLoginPage() async {
    Navigator.pop(context); // Close the drawer first
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LoginPage(
          onLoginSuccess: _handleLoginSuccess,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TP1 - Authentification'),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            if (!_isAuthenticated || _currentUser == null) ...[
              const DrawerHeader(
                decoration: BoxDecoration(color: Color.fromARGB(255, 6, 98, 84)),
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    'Menu',
                    style: TextStyle(
                      color: Color.fromARGB(255, 0, 0, 0),
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.login),
                title: const Text('Login'),
                onTap: _openLoginPage,
              ),
            ] else ...[
              UserAccountsDrawerHeader(
                accountName: Text(_currentUser!.name),
                accountEmail: Text(_currentUser!.email),
                currentAccountPicture: CircleAvatar(
                  child: Text(
                    _currentUser!.getInitials(),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('Logout'),
                onTap: _handleLogout,
              ),
            ],
          ],
        ),
      ),
      body: Center(
        child: Text(
          _isAuthenticated && _currentUser != null
              ? 'Welcome, ${_currentUser!.name} !'
              : 'Non connected. Open the menu to log in.',
          style: const TextStyle(fontSize: 18),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}