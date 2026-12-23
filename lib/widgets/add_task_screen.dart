
import 'package:material_ui/material_ui.dart';
import 'package:taskflow_new/widgets/tasks_data.dart';
import 'package:taskflow_new/widgets/task.dart';
import 'package:taskflow_new/theme/app_colors.dart';
import 'package:taskflow_new/theme/app_text_styles.dart';

class AddTaskScreen extends StatefulWidget {
  final Task? task;

  const AddTaskScreen({
    super.key,
    this.task,
  });

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {

  // Form Key
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final TextEditingController titleController =
      TextEditingController();

  final TextEditingController descriptionController =
      TextEditingController();

  // Selected Priority
  String selectedPriority = 'High';

  // Selected Due Date
  DateTime? selectedDueDate;

  // Check Add or Edit Mode
  bool get isEditing => widget.task != null;

  @override
  void initState() {
    super.initState();

    // Load Existing Task Data
    if (isEditing) {
      titleController.text = widget.task!.title;

      descriptionController.text =
          widget.task!.description;

      selectedPriority = widget.task!.priority;

      selectedDueDate = widget.task!.dueDate;
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  // Select Due Date
  Future<void> selectDueDate() async {

    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDueDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      setState(() {
        selectedDueDate = pickedDate;
      });
    }
  }

  // Format Date
  String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  // Save or Update Task
  void saveTask() {

    // Validate Form
    if (!_formKey.currentState!.validate()) {
      return;
    }

    String title = titleController.text.trim();

    String description =
        descriptionController.text.trim();

    if (isEditing) {

      // Update Existing Task
      widget.task!.title = title;

      widget.task!.description = description;

      widget.task!.priority = selectedPriority;

      widget.task!.dueDate = selectedDueDate;

    } else {

      // Create New Task
      Task newTask = Task(
        title: title,
        description: description,
        priority: selectedPriority,
        dueDate: selectedDueDate,
      );

      // Add Task to List
      tasks.add(newTask);
    }

    // Return to Dashboard
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,

        title: Text(
          isEditing ? 'Edit Task' : 'Add New Task',
          style: AppTextStyles.screenTitle,
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Text(
                isEditing
                    ? 'Update your existing task'
                    : 'Create a new task for your day',
                style: AppTextStyles.bodySecondary,
              ),

              const SizedBox(height: 30),

              // Task Title
              Text(
                'Task Title',
                style: AppTextStyles.fieldLabel,
              ),

              const SizedBox(height: 10),

              TextFormField(
                controller: titleController,
                style: AppTextStyles.body,

                decoration: const InputDecoration(
                  hintText: 'Enter task title',
                ),

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter task title';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 25),

              // Description
              Text(
                'Description',
                style: AppTextStyles.fieldLabel,
              ),

              const SizedBox(height: 10),

              TextFormField(
                controller: descriptionController,
                maxLines: 4,
                style: AppTextStyles.body,

                decoration: const InputDecoration(
                  hintText: 'Write task details...',
                ),

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter task description';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 25),

              // Priority
              Text(
                'Priority',
                style: AppTextStyles.fieldLabel,
              ),

              const SizedBox(height: 12),

              Wrap(
                spacing: 10,

                children: [
                  _priorityItem(
                    'High',
                    AppColors.highPriority,
                  ),

                  _priorityItem(
                    'Medium',
                    AppColors.mediumPriority,
                  ),

                  _priorityItem(
                    'Low',
                    AppColors.lowPriority,
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // Due Date
              Text(
                'Due Date',
                style: AppTextStyles.fieldLabel,
              ),

              const SizedBox(height: 10),

              InkWell(
                onTap: selectDueDate,

                borderRadius: BorderRadius.circular(12),

                child: Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(16),

                  decoration: BoxDecoration(
                    color: AppColors.surface,

                    borderRadius: BorderRadius.circular(12),

                    border: Border.all(
                      color: AppColors.border,
                    ),
                  ),

                  child: Row(
                    children: [

                      const Icon(
                        Icons.calendar_month,
                        color: AppColors.primary,
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: Text(
                          selectedDueDate == null
                              ? 'Select due date'
                              : formatDate(selectedDueDate!),

                          style: AppTextStyles.bodySecondary,
                        ),
                      ),

                      const Icon(
                        Icons.arrow_drop_down,
                        color: AppColors.textSecondary,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // Buttons
              Row(
                children: [

                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },

                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.primary,

                        side: const BorderSide(
                          color: AppColors.primary,
                        ),

                        padding: const EdgeInsets.all(16),
                      ),

                      child: const Text('Cancel'),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: ElevatedButton(
                      onPressed: saveTask,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,

                        foregroundColor: AppColors.textOnMint,

                        padding: const EdgeInsets.all(16),
                      ),

                      child: Text(
                        isEditing
                            ? 'Update Task'
                            : 'Save Task',

                        style: AppTextStyles.button,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Priority Selection
  Widget _priorityItem(String title, Color color) {

    bool isSelected = selectedPriority == title;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedPriority = title;
        });
      },

      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 10,
        ),

        decoration: BoxDecoration(
          color: isSelected
              ? color.withOpacity(0.25)
              : AppColors.surface,

          borderRadius: BorderRadius.circular(20),

          border: Border.all(
            color: isSelected
                ? color
                : AppColors.border,
          ),
        ),

        child: Text(
          title,

          style: AppTextStyles.chip.copyWith(
            color: color,
          ),
        ),
      ),
    );
  }
}
