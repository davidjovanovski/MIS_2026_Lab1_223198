import 'package:flutter/material.dart';
import 'package:raspored_ispiti/models/exam.dart';
import '../widgets/exam_card.dart';

class HomeScreen extends StatefulWidget{
  final String title;

  const HomeScreen({
    super.key,
    required this.title
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>{
  final List<Exam> _exams = [
    Exam(subject: "БП", dt: DateTime.now().add(const Duration(days: 5, hours: 3)), labs: ['Lab 215']),
    Exam(subject: 'ООП', dt: DateTime.now().add(const Duration(days: 1, hours: 1)), labs: ['Lab 117']),
    Exam(subject: 'ООАИД', dt: DateTime.now().add(const Duration(days: 10, hours: 2)), labs: ['Lab 138']),
    Exam(subject: 'ВНП', dt: DateTime.now().add(const Duration(days: 9, hours: 4)), labs: ['Lab 2', 'AMF FINKI Golem']),
    Exam(subject: 'ИТОМ ПИТ', dt: DateTime.now().subtract(const Duration(days: 25, hours: 5)), labs: ['Lab 13']),
    Exam(subject: 'ИТОМ СИИС', dt: DateTime.now().add(const Duration(days: 14, hours: 3)), labs: ['Lab 12', 'AMF Pedagoshka']),
    Exam(subject: 'МИС', dt: DateTime.now().subtract(const Duration(days: 30, hours: 4)), labs: ['Lab 3']),
    Exam(subject: 'Калкулус 1', dt: DateTime.now().subtract(const Duration(days: 13, hours: 2)), labs: ['AMF MF']),
    Exam(subject: 'Калкулус 2', dt: DateTime.now().add(const Duration(days: 23, hours: 2)), labs: ['AMF FINKI', 'Baraka 2']),
    Exam(subject: 'СП', dt: DateTime.now().add(const Duration(days: 15, hours: 1)), labs: ['Lab 117']),
    Exam(subject: 'ОС', dt: DateTime.now().subtract(const Duration(days: 27, hours: 3)), labs: ['Lab 200AB', 'Baraka 1']),
    Exam(subject: 'СИ', dt: DateTime.now().add(const Duration(days: 5, hours: 3)), labs: ['Lab 315']),
    Exam(subject: 'БС', dt: DateTime.now().subtract(const Duration(days: 2, hours: 4)), labs: ['Lab 315']),
    Exam(subject: 'Е-Влада', dt: DateTime.now().add(const Duration(days: 3, hours: 2)), labs: ['Lab 117']),
    Exam(subject: 'Маркетинг', dt: DateTime.now().add(const Duration(days: 4, hours: 1)), labs: ['Lab 2']),
  ];

  @override
  Widget build(BuildContext context) {
    final sortedExams = List<Exam>.from(_exams)
      ..sort((a, b) => a.dt.compareTo(b.dt));

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: sortedExams.length,
              itemBuilder: (context, index) {
                return ExamCard(exam: sortedExams[index]);
              },
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            color: const Color.fromARGB(255, 169, 208, 180),
            child: Center(
              child: Chip(
                avatar: const Icon(Icons.school, color: Colors.white, size: 18),
                label: Text(
                  'Вкупно испити: ${sortedExams.length}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                backgroundColor: Colors.blue.shade800,
              ),
            ),
          ),
        ],
      ),
    );
}
}