
import 'package:material_ui/material_ui.dart';
import 'package:taskflow_new/widgets/add_task_screen.dart';
import 'package:taskflow_new/widgets/tasks_data.dart';
import 'package:taskflow_new/theme/app_colors.dart';
import 'package:taskflow_new/theme/app_text_styles.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() {
    return _DashboardScreenState();
  }
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {

    // Completed Tasks
    int completedTasks =
        tasks.where((task) => task.isCompleted).length;

    // Pending Tasks
    int pendingTasks =
        tasks.where((task) => task.isCompleted == false).length;

    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              // Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                margin: const EdgeInsets.all(12),

                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(30),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [

                        Text(
                          'Hello, Natasha 👋',
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColors.primaryDark,
                          ),
                        ),

                        CircleAvatar(
                          radius: 24,
                          backgroundColor: AppColors.surface,
                          child: Icon(
                            Icons.person,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    Text(
                      'You Have 20\nTasks in This\nMonth',
                      style: AppTextStyles.dashboardHeadline.copyWith(
                        color: AppColors.textOnMint,
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Align(
                      alignment: Alignment.bottomRight,
                      child: Icon(
                        Icons.task_alt,
                        size: 30,
                        color: AppColors.textOnMint,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Summary Cards
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [

                  // To-Do Card
                  Container(
                    width: 85,
                    height: 105,
                    decoration: BoxDecoration(
                      color: AppColors.cardBackground,
                      borderRadius: BorderRadius.circular(45),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          backgroundColor: AppColors.mediumPriority,
                          child: Icon(
                            Icons.assignment,
                            color: AppColors.textOnMint,
                          ),
                        ),

                        const SizedBox(height: 5),

                        Text(
                          pendingTasks.toString(),
                          style: AppTextStyles.label,
                        ),

                        Text(
                          'To-Do',
                          style: AppTextStyles.label,
                        ),
                      ],
                    ),
                  ),

                  // Progress Card
                  Container(
                    width: 85,
                    height: 105,
                    decoration: BoxDecoration(
                      color: AppColors.cardBackground,
                      borderRadius: BorderRadius.circular(45),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          backgroundColor: AppColors.lowPriority,
                          child: Icon(
                            Icons.autorenew,
                            color: AppColors.textOnMint,
                          ),
                        ),

                        const SizedBox(height: 5),

                        const Text(
                          '0',
                          style: AppTextStyles.label,
                        ),

                        const Text(
                          'Progress',
                          style: AppTextStyles.label,
                        ),
                      ],
                    ),
                  ),

                  // Done Card
                  Container(
                    width: 85,
                    height: 105,
                    decoration: BoxDecoration(
                      color: AppColors.cardBackground,
                      borderRadius: BorderRadius.circular(45),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          backgroundColor: AppColors.completed,
                          child: Icon(
                            Icons.check_circle,
                            color: AppColors.textOnMint,
                          ),
                        ),

                        const SizedBox(height: 5),

                        Text(
                          completedTasks.toString(),
                          style: AppTextStyles.label,
                        ),

                        Text(
                          'Done',
                          style: AppTextStyles.label,
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // Add Task Button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton.icon(

                    onPressed: () async {

                      final result = await Navigator.push<bool>(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const AddTaskScreen(),
                        ),
                      );

                      if (result == true && mounted) {
                        setState(() {});
                      }
                    },

                    icon: const Icon(Icons.add),
                    label: const Text('Add Task'),

                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: AppColors.textOnMint,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Today Tasks Heading
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 18),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Today Tasks',
                    style: AppTextStyles.sectionTitle,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Task Cards
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),

                itemCount: tasks.length,

                itemBuilder: (context, index) {

                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 8,
                    ),

                    color: AppColors.pending,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Padding(
                      padding: const EdgeInsets.all(16),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [

                              Text(
                                tasks[index].isCompleted
                                    ? 'Completed'
                                    : 'On Going',
                                style: AppTextStyles.label.copyWith(
                                  color: AppColors.textOnMint,
                                ),
                              ),

                              // Complete Checkbox
                              Checkbox(
                                value: tasks[index].isCompleted,

                                onChanged: (value) {
                                  setState(() {
                                    tasks[index].isCompleted =
                                        value ?? false;
                                  });
                                },
                              ),
                            ],
                          ),

                          const SizedBox(height: 12),

                          Text(
                            tasks[index].title,
                            style: AppTextStyles.taskTitle,
                          ),

                          const SizedBox(height: 5),

                          Text(
                            tasks[index].description,
                            style: AppTextStyles.bodySecondary.copyWith(
                              color: AppColors.textOnMint,
                            ),
                          ),

                          const SizedBox(height: 10),

                          // Priority
                          Text(
                            'Priority: ${tasks[index].priority}',
                            style: AppTextStyles.chip,
                          ),

                          // Due Date
                          if (tasks[index].dueDate != null) ...[
                            const SizedBox(height: 10),

                            Text(
                              'Due Date: '
                              '${tasks[index].dueDate!.day}/'
                              '${tasks[index].dueDate!.month}/'
                              '${tasks[index].dueDate!.year}',

                              style: AppTextStyles.chip,
                            ),
                          ],
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
