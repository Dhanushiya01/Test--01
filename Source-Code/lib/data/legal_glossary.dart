import '../models/glossary_entry.dart';

class LegalGlossary {
  static const List<GlossaryEntry> entries = [
    GlossaryEntry(
      term: 'Due process',
      definition:
          'Fair steps that must be followed before a decision affects your rights, '
          'including notice, a chance to be heard, an impartial decision-maker and '
          'a way to appeal.',
      category: 'Fundamental Rights',
    ),
    GlossaryEntry(
      term: 'Natural justice',
      definition:
          'The principle that decisions should be made fairly, without bias, after '
          'hearing both sides and considering relevant evidence.',
      category: 'Fundamental Rights',
    ),
    GlossaryEntry(
      term: 'Equality before law',
      definition:
          'Everyone is subject to the same law and entitled to equal protection, '
          'without arbitrary favouritism or discrimination.',
      category: 'Fundamental Rights',
    ),
    GlossaryEntry(
      term: 'Discrimination',
      definition:
          'Unfair treatment based on a protected characteristic such as gender, '
          'religion, disability, race, caste, language or family background.',
      category: 'Fundamental Rights',
    ),
    GlossaryEntry(
      term: 'Reasonable accommodation',
      definition:
          'Practical adjustments, such as extra exam time or accessible materials, '
          'that remove barriers for a student with different needs without unfairly '
          'lowering standards.',
      category: 'Education Rights',
    ),
    GlossaryEntry(
      term: 'Right to education',
      definition:
          'The right of every child and student to access school and learning in a '
          'safe, inclusive environment without unfair exclusion.',
      category: 'Education Rights',
    ),
    GlossaryEntry(
      term: 'Duty of care',
      definition:
          'A legal responsibility to take reasonable steps to prevent harm to '
          'others, such as a school’s obligation to keep students safe.',
      category: 'Child Protection',
    ),
    GlossaryEntry(
      term: 'Safeguarding',
      definition:
          'Policies and actions that protect children and young people from abuse, '
          'neglect, exploitation and other harm.',
      category: 'Child Protection',
    ),
    GlossaryEntry(
      term: 'Mandatory reporting',
      definition:
          'A legal duty on certain professionals, such as teachers and doctors, to '
          'report reasonable concerns about child abuse or neglect to authorities.',
      category: 'Child Protection',
    ),
    GlossaryEntry(
      term: 'Exploitation',
      definition:
          'Taking unfair advantage of someone, especially a child, through forced '
          'work, coercion, trafficking or abuse of trust.',
      category: 'Child Protection',
    ),
    GlossaryEntry(
      term: 'Consent',
      definition:
          'A clear, voluntary, informed and specific agreement. Silence, pressure '
          'or fear is not consent, and consent can be withdrawn at any time.',
      category: 'Women Safety',
    ),
    GlossaryEntry(
      term: 'Harassment',
      definition:
          'Unwanted conduct that humiliates, intimidates or creates a hostile '
          'environment, including comments, threats, messages or unwanted touching.',
      category: 'Women Safety',
    ),
    GlossaryEntry(
      term: 'Gender-based violence',
      definition:
          'Harm directed at a person because of their gender, including physical, '
          'sexual, verbal or online abuse and stalking.',
      category: 'Women Safety',
    ),
    GlossaryEntry(
      term: 'Cyberbullying',
      definition:
          'Repeated bullying, humiliation or threats carried out through messages, '
          'social media, gaming or other online spaces.',
      category: 'Cyber Safety',
    ),
    GlossaryEntry(
      term: 'Personal data',
      definition:
          'Any information that identifies or can reasonably identify you, such as '
          'your name, address, photos, location, grades or online identifiers.',
      category: 'Cyber Safety',
    ),
    GlossaryEntry(
      term: 'Phishing',
      definition:
          'A scam where fake messages or websites impersonate trusted organisations '
          'to steal passwords, OTPs, money or personal information.',
      category: 'Cyber Safety',
    ),
    GlossaryEntry(
      term: 'Defamation',
      definition:
          'Making and sharing a false statement that harms someone’s reputation; '
          'online rumours and posts can fall under this.',
      category: 'Cyber Safety',
    ),
    GlossaryEntry(
      term: 'Ragging',
      definition:
          'Any conduct that humiliates, intimidates, coerces or harms a student, '
          'whether in person, in hostels or online, often disguised as a ritual.',
      category: 'Anti-Ragging',
    ),
    GlossaryEntry(
      term: 'Plagiarism',
      definition:
          'Presenting someone else’s words, ideas, images or work as your own '
          'without proper acknowledgement.',
      category: 'Student Responsibilities',
    ),
    GlossaryEntry(
      term: 'Rule of law',
      definition:
          'The principle that everyone, including officials and institutions, must '
          'follow published, fair and consistently applied rules.',
      category: 'Legal Concepts',
    ),
    GlossaryEntry(
      term: 'Consumer rights',
      definition:
          'Protections for buyers against unsafe goods, misleading claims and '
          'unfair contract terms, including protections relevant to young buyers.',
      category: 'Legal Concepts',
    ),
  ];

  static GlossaryEntry? byTerm(String term) {
    for (final entry in entries) {
      if (entry.term.toLowerCase() == term.toLowerCase()) return entry;
    }
    return null;
  }
}
