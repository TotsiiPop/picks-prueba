import 'package:flutter/material.dart';

import '../../auth/auth_service.dart';
import '../../models/bet_models.dart';
import 'bank_page.dart';
import 'groups_page.dart';
import 'principal_page.dart';

class HomeShellPage extends StatefulWidget {
  const HomeShellPage({super.key});

  @override
  State<HomeShellPage> createState() => _HomeShellPageState();
}

class _HomeShellPageState extends State<HomeShellPage> {
  final _authService = AuthService.instance;
  int _tabIndex = 0;
  List<BetPick> _picks = [];
  bool _isSigningOut = false;

  Future<void> _signOut() async {
    if (_isSigningOut) return;
    setState(() => _isSigningOut = true);
    try {
      await _authService.signOut();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(_authService.mapAuthError(error))));
    } finally {
      if (mounted) setState(() => _isSigningOut = false);
    }
  }

  void _showProfileMenu() {
    final email = _authService.currentUser?.email ?? 'Usuario';
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF1A1D24),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(email, style: const TextStyle(color: Colors.white70)),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: _isSigningOut
                    ? null
                    : () {
                        Navigator.pop(context);
                        _signOut();
                      },
                icon: _isSigningOut
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.logout),
                label: const Text('Cerrar sesión'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      PrincipalPage(
        picks: _picks,
        onPicksChanged: (picks) => setState(() => _picks = picks),
      ),
      const BankPage(),
      const GroupsPage(),
    ];

    return Theme(
      data: ThemeData(
        brightness: Brightness.dark,
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF53D769),
          surface: Color(0xFF0E1014),
        ),
        navigationBarTheme: const NavigationBarThemeData(
          backgroundColor: Color(0xFF12151B),
          indicatorColor: Color(0xFF242933),
          labelTextStyle: WidgetStatePropertyAll(
            TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          ),
        ),
      ),
      child: Scaffold(
        body: IndexedStack(index: _tabIndex, children: pages),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _tabIndex,
          onDestinationSelected: (index) {
            if (index == 3) {
              _showProfileMenu();
              return;
            }
            setState(() => _tabIndex = index);
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Principal',
            ),
            NavigationDestination(
              icon: Icon(Icons.account_balance_wallet_outlined),
              selectedIcon: Icon(Icons.account_balance_wallet),
              label: 'Bank',
            ),
            NavigationDestination(
              icon: Icon(Icons.groups_outlined),
              selectedIcon: Icon(Icons.groups),
              label: 'Grupos',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Perfil',
            ),
          ],
        ),
      ),
    );
  }
}
