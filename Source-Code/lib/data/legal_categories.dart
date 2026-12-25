import 'package:flutter/material.dart';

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
        'anti-ragging-basics',
        'anti-ragging-reporting',
        'anti-ragging-policy',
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
      ],
    ),
    LegalCategory(
      id: 'consumer-rights',
      title: 'Consumer Rights',
      description:
          'Fair dealing, honest advertising and redressal when you buy goods or services.',
      icon: Icons.shopping_bag_outlined,
      topicIds: [
        'consumer-rights-basics',
        'online-consumer-rights',
        'consumer-grievance-redressal',
      ],
    ),
    LegalCategory(
      id: 'women-and-child-rights',
      title: 'Women and Child Rights',
      description:
          'Dignity, safety and protection from harassment, neglect and exploitation.',
      icon: Icons.family_restroom_outlined,
      topicIds: [
        'child-protection-basics',
        'reporting-child-harm',
        'child-labour-and-exploitation',
        'women-safety-campus',
        'consent-and-boundaries',
        'reporting-harassment',
      ],
    ),
    LegalCategory(
      id: 'cyber-safety-and-digital-rights',
      title: 'Cyber Safety and Digital Rights',
      description:
          'Protecting your data, recognising scams and practising respectful digital citizenship.',
      icon: Icons.wifi_outlined,
      topicIds: [
        'privacy-and-data',
        'safe-online-conduct',
        'phishing-and-scams',
        'digital-footprint',
      ],
    ),
    LegalCategory(
      id: 'education-laws',
      title: 'Education Laws',
      description:
          'Fair access, inclusive support, transparent assessment and the right to learn.',
      icon: Icons.school_outlined,
      topicIds: [
        'inclusive-education',
        'fair-assessment',
        'school-information-rights',
        'right-to-education',
      ],
    ),
    LegalCategory(
      id: 'workplace-rights',
      title: 'Workplace Rights',
      description:
          'Fair pay, written expectations and safe redressal in internships and jobs.',
      icon: Icons.business_center_outlined,
      topicIds: [
        'workplace-rights-basics',
        'internships-and-fair-work',
        'workplace-harassment-redressal',
      ],
    ),
    LegalCategory(
      id: 'legal-awareness-and-responsibilities',
      title: 'Legal Awareness and Responsibilities',
      description:
          'Respecting others, academic honesty, safety rules, legal concepts and getting help.',
      icon: Icons.balance_outlined,
      topicIds: [
        'respect-others',
        'academic-honesty',
        'school-rules-safety',
        'rule-of-law',
        'contracts-and-minors',
        'legal-aid-and-helplines',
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
