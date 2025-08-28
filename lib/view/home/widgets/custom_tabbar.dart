import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:productsapp/controller/task_controller.dart';
import 'package:productsapp/model/item_model.dart';
import 'package:productsapp/view/task_details/task_details_page.dart';
import 'package:provider/provider.dart';

class CustomTabBar extends StatelessWidget {
  final BuildContext scaffoldContext;

  const CustomTabBar({super.key, required this.scaffoldContext});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          TabBar(
            dividerColor: Colors.transparent,
            labelColor: Colors.white,
            unselectedLabelColor: const Color.fromARGB(255, 54, 133, 197),
            indicator: BoxDecoration(
              color: Color(0xFF0f3460).withOpacity(0.8),
              borderRadius: BorderRadius.circular(12),
            ),
            labelPadding: const EdgeInsets.symmetric(horizontal: 0),
            tabs: const [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 50),
                child: Tab(text: "   Pending  "),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 50),
                child: Tab(text: "Completed"),
              ),
            ],
          ),
          Expanded(
            child: Consumer<ItemProvider>(
              builder: (context, itemProvider, child) {
                final pendingTasks =
                    itemProvider.items
                        .where((task) => task.status == 'Pending')
                        .toList();
                final completedTasks =
                    itemProvider.items
                        .where((task) => task.status == 'Completed')
                        .toList();
                return TabBarView(
                  children: [
                    // Pending Tasks Tab
                    pendingTasks.isEmpty
                        ? const Center(
                          child: Text(
                            "No pending tasks available.",
                            style: TextStyle(fontSize: 16, color: Colors.grey),
                          ),
                        )
                        : ListView.builder(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          itemCount: pendingTasks.length,
                          itemBuilder: (context, index) {
                            final task = pendingTasks[index];
                            return _buildTaskCard(context, task, itemProvider);
                          },
                        ),
                    // Completed Tasks Tab
                    completedTasks.isEmpty
                        ? const Center(
                          child: Text(
                            "No completed tasks available.",
                            style: TextStyle(fontSize: 16, color: Colors.grey),
                          ),
                        )
                        : ListView.builder(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          // padding: const EdgeInsets.all(16),
                          itemCount: completedTasks.length,
                          itemBuilder: (context, index) {
                            final task = completedTasks[index];
                            return _buildTaskCard(context, task, itemProvider);
                          },
                        ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTaskCard(
    BuildContext context,
    Item task,
    ItemProvider itemProvider,
  ) {
    final formattedDate = DateFormat(
      'dd/MM/yyyy HH:mm',
    ).format(task.createdDate);
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => TaskDetailScreen(task: task)),
        );
      },
      child: Card(
        elevation: 2,

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    task.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    formattedDate,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),

              if (task.description.isNotEmpty)
                Text(
                  task.description.length > 40
                      ? '${task.description.substring(0, 40)}...'
                      : task.description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF64748B),
                  ),
                ),
              SizedBox(height: 5),
              Align(
                alignment: Alignment.bottomRight,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color:
                        task.status == 'Completed'
                            ? const Color(0xFF10B981).withOpacity(0.1)
                            : const Color(0xFFF59E0B).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        task.status == 'Completed'
                            ? Icons.check_circle_rounded
                            : Icons.schedule_rounded,
                        size: 14,
                        color:
                            task.status == 'Completed'
                                ? const Color(0xFF10B981)
                                : const Color(0xFFF59E0B),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        task.status,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color:
                              task.status == 'Completed'
                                  ? const Color(0xFF10B981)
                                  : const Color(0xFFF59E0B),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
