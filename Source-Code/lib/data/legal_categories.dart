import '../models/legal_category.dart';
import '../models/topic.dart';
import 'legal_content.dart';

class LegalCategories {
  static const List<LegalCategory> all = [
    LegalCategory(
      id: 'student-rights',
      title: 'Student Rights',
      description:
          'The protections that apply to you at school, in class and in student life.',
      icon: Icons.badge_outlined,
      topicIds: [
        'right-to-education',
        'safe-environment',
        'student-expression',
        'consent-and-boundaries',
      ],
    ),
    LegalCategory(
      id: 'fundamental-rights',
      title: 'Fundamental Rights',
      description:
          'Core rights every person holds, from equality and conscience to a fair hearing.',
      icon: Icons.privacy_tip_outlined,
      topicIds: [
        'equality-non-discrimination',
        'freedom-of-conscience',
        'fair-hearing',
        'school-information-rights',
      ],
    ),
    LegalCategory(
      id: 'education-rights',
      title: 'Education Rights',
      description:
          'Fair access, inclusive support, transparent assessment and the right to learn.',
      icon: Icons.school_outlined,
      topicIds: [
        'inclusive-education',
        'fair-assessment',
        'right-to-education',
        'school-information-rights',
      ],
    ),
    LegalCategory(
      id: 'child-protection',
      title: 'Child Protection',
      description:
          'Staying safe from harm, neglect and exploitation, and knowing how to report it.',
      icon: Icons.health_and_safety_outlined,
      topicIds: [
        'child-protection-basics',
        'reporting-child-harm',
        'child-labour-and-exploitation',
        'safe-environment',
      ],
    ),
    LegalCategory(
      id: 'women-safety',
      title: 'Women Safety',
      description:
          'Dignity, consent and protection from gender-based harassment on campus.',
      icon: Icons.shield_outlined,
      topicIds: [
        'women-safety-campus',
        'consent-and-boundaries',
        'reporting-harassment',
      ],
    ),
    LegalCategory(
      id: 'cyber-safety',
      title: 'Cyber Safety',
      description:
          'Protecting your data, recognising scams and practising respectful digital citizenship.',
      icon: Icons.wifi_protected_station_outlined,
      topicIds: [
        'privacy-and-data',
        'safe-online-conduct',
        'phishing-and-scams',
        'digital-footprint',
      ],
    ),
    LegalCategory(
      id: 'anti-ragging',
      title: 'Anti-Ragging',
      description:
          'Recognising intimidation and hazing, reporting it and understanding campus duties.',
      icon: Icons.gpp_good_outlined,
      topicIds: [
        'anti-ragging-basics',
        'anti-ragging-reporting',
        'anti-ragging-policy',
        'safe-environment',
      ],
    ),
    LegalCategory(
      id: 'student-responsibilities',
      title: 'Student Responsibilities',
      description:
          'Respecting others, academic honesty, safety rules and speaking up responsibly.',
      icon: Icons.volunteer_activism_outlined,
      topicIds: [
        'respect-others',
        'academic-honesty',
        'school-rules-safety',
        'reporting-harassment',
      ],
    ),
  ];

  static List<Topic> topicsFor(LegalCategory category) => category.topicIds
      .map(LegalContent.byId)
      .whereType<Topic>()
      .toList(growable: false);

  static LegalCategory? byId(String id) {
    for (final category in all) {
      if (category.id == id) return category;
    }
    return null;
  }
}
