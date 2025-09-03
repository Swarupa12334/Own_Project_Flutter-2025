import 'package:flutter/material.dart';
import 'NumberPad.dart';
import 'SideBarWidgets.dart';
import 'TopBarWidget.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: TopBar(),
      ),
      body: Row(
        children: [
          Expanded(
            flex: 25,
            child: Sidebarwidgets(), // Sidebar content
          ),

          // Middle Panel - 45%
          Expanded(flex: 50, child: Numberpad()),
        ],
      ),
    );
  }
}
