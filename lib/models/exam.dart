class Exam{
  String subject;
  DateTime dt;
  List<String> labs;

  Exam({ required this.subject, required this.dt, required this.labs});

  Exam.fromJson(Map<String, dynamic> data) : subject = data['subject'],
                                             dt = DateTime.parse(data['dt']),
                                             labs = List<String>.from(data['labs']);

  Map<String, dynamic> toJson() => { 'subject' : subject,
                                      'dt' : dt.toIso8601String(),
                                      'labs' : labs};

  bool get isPast => dt.isBefore(DateTime.now());
}