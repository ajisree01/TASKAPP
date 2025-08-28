// import 'package:flutter/material.dart';
// import 'package:productsapp/controller/task_controller.dart';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:productsapp/controller/auth_controller.dart';
import 'package:productsapp/controller/task_controller.dart';
import 'package:productsapp/view/Addtask/add_task_screen.dart';
import 'package:productsapp/view/home/widgets/alert_box.dart';
import 'package:productsapp/view/home/widgets/item_cards.dart';
import 'package:productsapp/view/list_task/list_task.dart';
import 'package:productsapp/view/task_details/task_details_page.dart';
import 'package:provider/provider.dart';
import 'package:productsapp/model/item_model.dart';

import 'widgets/custom_tabbar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;
    final double width = MediaQuery.of(context).size.width;
    final scaffoldContext = context; // Capture Scaffold context for SnackBar

    Future<void> _handleLogout(BuildContext context) async {
      final authController = Provider.of<AuthController>(
        context,
        listen: false,
      );
      try {
        await authController.logout(); // Call logout from AuthController
        // Navigate to the login screen after successful logout
        Navigator.pushReplacementNamed(
          context,
          '/login',
        ); // Adjust route as needed
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Logged out successfully')),
        );
      } catch (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error logging out: $e')));
      }
    }

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome text
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Welcome Back",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                GestureDetector(
                  onTap: () async {
                    final shouldLogout = await showDialog<bool>(
                      context: context,
                      builder: (context) => alertBox(context),
                    );

                    if (shouldLogout == true) {
                      _handleLogout(context);
                    }
                  },
                  child: const Icon(Icons.logout),
                ),
              ],
            ),
            const SizedBox(height: 30),

            Consumer<ItemProvider>(
              builder: (context, itemProvider, child) {
                final totalTasks = itemProvider.items.length;
                final pendingTasks =
                    itemProvider.items
                        .where((task) => task.status == 'Pending')
                        .length;
                return Row(
                  children: [
                    Expanded(
                      child: buildGridItem(
                        "Total Tasks",
                        totalTasks.toString(),
                        context,
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: buildGridItem(
                        "Pending Tasks",
                        pendingTasks.toString(),
                        context,
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 20),

            // Action cards row
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AddTaskScreen(),
                        ),
                      );
                    },
                    child: ActionCard(Icons.add, "Add Task", context),
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const TaskListScreen(),
                        ),
                      );
                    },
                    child: ActionCard(Icons.list, "View Tasks", context),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),
            Expanded(child: CustomTabBar(scaffoldContext: scaffoldContext)),
          ],
        ),
      ),
    );
  }
}
