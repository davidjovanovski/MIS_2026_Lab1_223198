import 'package:flutter/material.dart';
import '../models/exam.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  String _formatDate(DateTime dt) {
    final day = dt.day.toString().padLeft(2, '0');
    final month = dt.month.toString().padLeft(2, '0');
    return '$day.$month.${dt.year}';
  }

  String _formatTime(DateTime dt) {
    final hour = dt.hour.toString().padLeft(2, '0');
    final minute = dt.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  String _remainingTime(DateTime examDate) {
    final now = DateTime.now();
    
    final diff = examDate.difference(now);
    final days = diff.inDays;
    final hours = diff.inHours % 24;
    return '$days дена, $hours часа';
  }

  @override
  Widget build(BuildContext context) {
    final exam = ModalRoute.of(context)!.settings.arguments as Exam;
    final isPast = exam.isPast;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F5F0),
      appBar: AppBar(
        title: const Text(
          'Детали за испитот',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: const Color(0xFF1A365D),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Card(
          color: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: const BorderSide(color: Color(0xFFE2E8F0)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  exam.subject,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A202C),
                  ),
                ),
                const Divider(height: 28, color: Color(0xFFE2E8F0)),
                Row(
                  children: [
                    const Icon(Icons.event, color: Color(0xFF1E4E8C)),
                    const SizedBox(width: 10),
                    Text(
                      'Датум: ${_formatDate(exam.dt)}',
                      style: const TextStyle(fontSize: 16),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    const Icon(Icons.schedule, color: Color(0xFF1E4E8C)),
                    const SizedBox(width: 10),
                    Text(
                      'Време: ${_formatTime(exam.dt)}',
                      style: const TextStyle(fontSize: 16),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.meeting_room_outlined,
                      color: Color(0xFF1E4E8C),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Лаборатории: ${exam.labs.join(', ')}',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                ),
                const Divider(height: 28, color: Color(0xFFE2E8F0)),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isPast
                        ? const Color(0xFFECEAE4)
                        : const Color(0xFFFEF3C7),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: isPast
                          ? const Color(0xFFD0CCC2)
                          : const Color(0xFFF59E0B),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        isPast
                            ? Icons.check_circle_outline
                            : Icons.timer_outlined,
                        color: isPast
                            ? const Color(0xFF4B5563)
                            : const Color(0xFFB45309),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          isPast ? 'Испитот е завршен' : 'До почеток: ${_remainingTime(exam.dt)}',
                          style: TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w700,
                            color: isPast
                                ? const Color(0xFF374151)
                                : const Color(0xFF92400E),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}