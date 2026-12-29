/// A customer's level, worked out from the job title.
enum Seniority {
  cLevel('C-level'),
  manager('Managers'),
  staff('Staff');

  const Seniority(this.label);

  final String label;

  static Seniority fromJobTitle(String jobTitle) {
    final title = jobTitle.trim().toLowerCase();
    if (title.startsWith('chief')) return cLevel;
    if (title.endsWith('manager')) return manager;
    return staff;
  }
}
