import '../model/job_journal_model.dart';

class JobJournalPresenter {
  final List<JobJournalModel> _jobJournals = [];
  List<JobJournalModel> get jobJournals => _jobJournals;

  Future<void> loadJobJournals() async {
    final fetched = await JobJournalModel.fetchJobJournals();
    _jobJournals..clear()..addAll(fetched);
  }

  Future<void> addJobJournal(String jobTitle, String jobDescription, String jobExperience) async {
    await JobJournalModel.addJobJournal(jobTitle, jobDescription, jobExperience);
    _jobJournals.add(JobJournalModel(jobTitle: jobTitle, jobDescription: jobDescription, jobExperience: jobExperience));
  }


}