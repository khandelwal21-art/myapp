
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myapp/app/data/models/task_model.dart';
import 'dart:async';

class TaskDetailView extends StatefulWidget {
  const TaskDetailView({super.key});

  @override
  State<TaskDetailView> createState() => _TaskDetailViewState();
}

class _TaskDetailViewState extends State<TaskDetailView> {
  final Task task = Get.arguments;
  Timer? _timer;
  late Duration _timeRemaining;

  @override
  void initState() {
    super.initState();
    _calculateTimeRemaining();
    // Update the countdown every second
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _calculateTimeRemaining();
    });
  }

  void _calculateTimeRemaining() {
    final now = DateTime.now();
    if (now.isAfter(task.endTime)) {
      setState(() {
        _timeRemaining = Duration.zero;
      });
      _timer?.cancel(); // Stop the timer if the task is done
    } else {
      setState(() {
        _timeRemaining = task.endTime.difference(now);
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel(); // Cancel the timer when the widget is disposed
    super.dispose();
  }

  String _formatDuration(Duration duration) {
    // Format the duration to hh:mm:ss
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return "$hours:$minutes:$seconds;";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(task.title),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Time Remaining',
                style: Get.textTheme.headlineSmall,
              ),
              const SizedBox(height: 20),
              Text(
                _formatDuration(_timeRemaining),
                style: Get.textTheme.displayMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: _timeRemaining.inMinutes < 10 ? Colors.red : Get.theme.textTheme.displayMedium?.color,
                ),
              ),
              const SizedBox(height: 40),
              Text(
                'Description:',
                style: Get.textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                task.description,
                style: Get.textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
               Text(
                'End Time: ${task.endTime.toLocal()}',
                style: Get.textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
