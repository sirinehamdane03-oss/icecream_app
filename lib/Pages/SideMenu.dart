import 'package:flutter/material.dart';
import 'package:icecream_website/Pages/AddCategories.dart';
import 'package:icecream_website/Pages/AllCustomers.dart';
import 'package:icecream_website/Pages/LoginPage.dart';
import 'package:icecream_website/Pages/addCustomerDetail.dart';

class SideMenu extends StatelessWidget {
  final Function(int, Widget) onSelectPage;
  final int selectedIndex;

  const SideMenu({required this.onSelectPage, required this.selectedIndex});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      color: Color(0xffF472A7),
      child: Column(
        children: [
          SizedBox(height: 20),
          SizedBox(
            height: 100,
            width: 100,
            child: Image.asset("asset/Images/image 51.png"),
          ),
                    Text(
                              "آيس كريم",
                              style: TextStyle(
                                fontSize: 24,
                                fontFamily: "Cairo",
                                fontWeight: FontWeight.w600,
                                color: Color(0xff6B3E26),
                              ),
                            ),
Divider(
            color: Colors.white,
            thickness: 0.5,
          ),
          SizedBox(height: 20),

          menuItem("جميع الزبائن", Icons.people, 1, AllCustomersData()),
             SizedBox(height: 16),
          menuItem("إضافة زبون", Icons.person_add, 2, AddCustomerDetail()),
               SizedBox(height: 16),
          menuItem("إضافة صنف جديد", Icons.add_card, 3, AddIceCreamCategories()),
             menuItem("تسجيل خروج", Icons.logout, 4, LoginPage()),
        ],
      ),
    );
  }

  Widget menuItem(String title, IconData icon, int index, Widget page) {
    final isSelected = selectedIndex == index;

    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      tileColor: isSelected ? Color(0xff6B3E26) : Color(0xffFDDDE6),
      leading: Icon(icon, color: isSelected ? Color(0xff6B3E26) : Colors.white),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          fontFamily: "Cairo",
          color: isSelected ? Color(0xff6B3E26) : Colors.white),
      ),
      onTap: () => onSelectPage(index, page),
    );
  }
}
