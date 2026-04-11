import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; 
import '../modele/subject_model.dart';
import '../Servicii/subject_service.dart';

class SubjectsPage extends StatefulWidget {
  final int userId;
  const SubjectsPage({super.key, required this.userId});

  @override
  State<SubjectsPage> createState() => _SubjectsPageState();
}

class _SubjectsPageState extends State<SubjectsPage> {
  final SubjectService _subjectService = SubjectService();
  late Future<List<Subject>> _subjectsFuture;
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    _loadSubjects();
    
    // Ticker live pentru actualizarea numărătorii inverse în fiecare secundă
    _ticker = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  void _loadSubjects() {
    setState(() {
      _subjectsFuture = _subjectService.getAllSubjects();
    });
  }

  // Calculează timpul rămas până la finalul zilei selectate
  String _calculateTimeRemaining(DateTime deadline) {
    final now = DateTime.now();
    final difference = deadline.difference(now);

    if (difference.isNegative) return "Expirat";

    final days = difference.inDays;
    final hours = difference.inHours % 24;
    final minutes = difference.inMinutes % 60;
    final seconds = difference.inSeconds % 60;

    return "${days}z ${hours}h ${minutes}m ${seconds}s";
  }

  String _formatEffortDisplay(double totalHours) {
    int h = totalHours.floor();
    int m = ((totalHours - h) * 60).round();
    
    if (h == 0) return "$m minute";
    if (m == 0) return "$h ore";
    return "${h}h ${m}m";
  }

  Color _getTimerColor(DateTime deadline) {
    final diff = deadline.difference(DateTime.now());
    if (diff.isNegative) return Colors.black;
    if (diff.inHours < 24) return Colors.red; 
    if (diff.inDays < 3) return Colors.orange; 
    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Planificator SmartStuddy"),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<Subject>>(
        future: _subjectsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
          if (snapshot.hasError) return const Center(child: Text("Eroare la conectarea cu serverul"));
          if (!snapshot.hasData || snapshot.data!.isEmpty) return const Center(child: Text("Nu ai adăugat nicio materie."));

          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final sub = snapshot.data![index];
              final timerColor = _getTimerColor(sub.deadline);

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                elevation: 4,
                shape: RoundedRectangleBorder(
                  side: BorderSide(color: timerColor, width: 2),
                  borderRadius: BorderRadius.circular(12)
                ),
                child: ListTile(
                  title: Text(sub.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Examen: ${DateFormat('dd.MM.yyyy').format(sub.deadline)} (Finalul zilei)"),
                        const SizedBox(height: 5),
                        Text(
                          "TIMP RĂMAS: ${_calculateTimeRemaining(sub.deadline)}",
                          style: TextStyle(color: timerColor, fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        Text("Efort necesar: ${_formatEffortDisplay(sub.requiredHours)}", 
                          style: TextStyle(color: Colors.blueGrey[700], fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_sweep, color: Colors.redAccent),
                    onPressed: () async {
                      await _subjectService.deleteSubject(sub.id!);
                      _loadSubjects();
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDialog(),
        backgroundColor: Colors.indigo,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  void _showAddDialog() async {
    final nameController = TextEditingController();
    final hoursController = TextEditingController(text: "0");
    final minutesController = TextEditingController(text: "0");
    
    // Inițializare: mâine la ora 23:59
    DateTime now = DateTime.now();
    DateTime selectedDateTime = DateTime(now.year, now.month, now.day + 1, 23, 59, 59);

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text("Adaugă Materie Nouă"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController, 
                  decoration: const InputDecoration(labelText: "Nume Materie")
                ),
                const SizedBox(height: 20),
                const Text("Timp studiu:", style: TextStyle(fontWeight: FontWeight.bold)),
                Row(
                  children: [
                    Expanded(child: TextField(controller: hoursController, decoration: const InputDecoration(labelText: "Ore"), keyboardType: TextInputType.number)),
                    const SizedBox(width: 10),
                    Expanded(child: TextField(controller: minutesController, decoration: const InputDecoration(labelText: "Min"), keyboardType: TextInputType.number)),
                  ],
                ),
                const SizedBox(height: 25),
                ElevatedButton.icon(
                  icon: const Icon(Icons.calendar_month),
                  label: Text("Data: ${DateFormat('dd.MM.yyyy').format(selectedDateTime)}"),
                  onPressed: () async {
                    final pickedDate = await showDatePicker(
                      context: context,
                      initialDate: selectedDateTime,
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2030),
                    );
                    
                    if (pickedDate != null) {
                      setDialogState(() {
                        // MODIFICARE: Se ia data aleasă și se forțează ora la 23:59:59
                        selectedDateTime = DateTime(
                          pickedDate.year, 
                          pickedDate.month, 
                          pickedDate.day, 
                          23, 59, 59
                        );
                      });
                    }
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Anulează")),
            ElevatedButton(
              onPressed: () async {
                double h = double.tryParse(hoursController.text) ?? 0;
                double m = double.tryParse(minutesController.text) ?? 0;
                double totalHours = h + (m / 60.0);

                final s = Subject(
                  name: nameController.text,
                  startDate: DateTime.now(),
                  deadline: selectedDateTime,
                  requiredHours: totalHours,
                  completedHours: 0,
                );
                
                await _subjectService.createSubject(widget.userId, s);
                if (ctx.mounted) {
                  Navigator.pop(ctx);
                  _loadSubjects();
                }
              },
              child: const Text("Salvează"),
            ),
          ],
        ),
      ),
    );
  }
}