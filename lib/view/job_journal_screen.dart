import 'package:flutter/material.dart';
import '../presenter/job_journal_presenter.dart';

class JobJournalScreen extends StatefulWidget {
  const JobJournalScreen({super.key});

  @override State<JobJournalScreen> createState() => _JobJournalScreenState();
}

class _JobJournalScreenState extends State<JobJournalScreen> {
  final JobJournalPresenter _presenter = JobJournalPresenter();

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadJobJournals();
  }

  Future<void> _loadJobJournals() async {
    await _presenter.loadJobJournals();
    setState(() => _isLoading = false);
  }

  void _showAddJobJournalDialog() {
    String title = '';
    String description = '';
    String experience = '';
    
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add Job Journal'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                decoration: const InputDecoration(labelText: 'Title'),
                onChanged: (value) => title = value,
              ),
              TextField(
                decoration: const InputDecoration(labelText: 'Description'),
                onChanged: (value) => description = value,
              ),
              TextField(
                decoration: const InputDecoration(labelText: 'Experience'),
                onChanged: (value) => experience = value,
              ),
            ]
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                if (title.trim().isNotEmpty) {
                  await _presenter.addJobJournal(title.trim(), description.trim(), experience.trim());
                  setState(() {});
                  Navigator.pop(context);
                }
              },
              child: const Text('Add'),
            )
          ]
        );
      }
    );
  }

  @override
  Widget build(BuildContext context) {
    final jobJournals = _presenter.jobJournals;

    return Scaffold(
      appBar: AppBar(title: const Text ('Journals')),
      body: _isLoading ? const Center(child: CircularProgressIndicator()) : ListView.builder(
        itemCount: jobJournals.length,
        itemBuilder: (context, index) {
          final jobJournal = jobJournals[index];
          return ListTile(
            title: Text(jobJournal.jobTitle),
            subtitle: Text(jobJournal.jobDescription),
            onTap: () async {
              await _presenter.loadJobJournals();
              setState(() {});
            }
          );;
        }
      )
    );
  }

}