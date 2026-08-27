import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:icecream_website/Pages/AllCustomers.dart';
import 'package:icecream_website/Pages/LoginPage.dart';
import 'package:icecream_website/Pages/SideMenu.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  

  int _selectedIndex = 1;
  Widget _selectedPage = AllCustomersData();
void _onMenuSelect(int index, Widget page) async {
  setState(() {
    _selectedIndex = index;
    _selectedPage = page;
  });

  if (index == 4) {
    // Logout action
    await FirebaseAuth.instance.signOut(); // 🔐 Logout from Firebase

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => LoginPage()),
    );
    return; // stop further execution
  }

  Navigator.of(context).maybePop(); // Close drawer if on mobile
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFDDDE6),
  body: Row(
          children: [
         
            SideMenu(onSelectPage: _onMenuSelect,selectedIndex:_selectedIndex ,),
                Expanded(child: _selectedPage),
           
          ],
        ),

    );
  }
}