import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class JobJournalModel {
  final String jobTitle;
  final String jobDescription;
  final String jobExperience;

  JobJournalModel({
    required this.jobTitle,
    required this.jobDescription,
    required this.jobExperience,
  });

  static final _firestore = FirebaseFirestore.instance;
  static final _auth = FirebaseAuth.instance;

  static Future<List<JobJournalModel>> fetchJobJournals() async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return [];

    final snapshot = await _firestore.collection('journals').where('userId', isEqualTo: userId).get();
    final List<JobJournalModel> jobJournals2 = [];

    for (var doc in snapshot.docs) {
      final data = doc.data();
      jobJournals2.add(JobJournalModel(
        jobTitle: data['jobTitle'],
        jobDescription: data['jobDescription'],
        jobExperience: data['jobExperience'],
      ));
    }
    return jobJournals2;
  }

  static Future<void> addJobJournal(String jobTitle, String jobDescription, String jobExperience) async {
    final userId = _auth.currentUser?.uid;
    if (userId == null) return;
  
    await _firestore.collection('journals').add({
      'jobTitle': jobTitle,
      'jobDescription': jobDescription,
      'jobExperience': jobExperience,
      'userId': userId,
    });
  }
}