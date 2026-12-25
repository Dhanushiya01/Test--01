import 'package:flutter/material.dart';

import '../models/quiz_question.dart';

class QuizBank {
  static const List<QuizSet> all = [
    QuizSet(
      id: 'student-rights-quiz',
      title: 'Student Rights at School',
      description:
          'Education, dignity, safety, anti-ragging and child data protection.',
      categoryLabel: 'Student Rights',
      icon: Icons.badge_outlined,
      questions: [
        QuizQuestion(
          id: 'sr-1',
          prompt:
              'Under the Right to Education Act, 2009, who is covered by the right to free and compulsory education?',
          options: [
            'Every citizen of any age',
            'Children aged 6 to 14 years',
            'Only students in government schools',
            'Only students who pass an entrance exam',
          ],
          correctIndex: 1,
          explanation:
              'Section 3 of the RTE Act gives children aged 6 to 14 the right to free and compulsory education in a neighbourhood school, with related duties on the State and schools. It is a specific statutory guarantee, not a right for every age.',
          sourceIds: ['rte', 'constitution'],
          topicId: 'right-to-education',
        ),
        QuizQuestion(
          id: 'sr-2',
          prompt:
              'Which constitutional amendment inserted Article 21A on the right to education?',
          options: [
            '42nd Amendment, 1976',
            '44th Amendment, 1978',
            '73rd Amendment, 1992',
            '86th Amendment, 2002',
          ],
          correctIndex: 3,
          explanation:
              'The 86th Amendment, 2002 inserted Article 21A, making education a Fundamental Right for children aged 6 to 14, later operationalised through the RTE Act, 2009.',
          sourceIds: ['constitution', 'rte'],
          topicId: 'right-to-education',
        ),
        QuizQuestion(
          id: 'sr-3',
          prompt: 'Is corporal punishment permitted as a school disciplinary measure?',
          options: [
            'Yes, if a teacher writes it in the rules',
            'Yes, if a parent gives written permission',
            'No, physical punishment and mental harassment are prohibited',
            'Yes, but only for boys above age 14',
          ],
          correctIndex: 2,
          explanation:
              'Section 17 of the RTE Act, 2009 prohibits physical punishment and mental harassment. Schools may maintain fair discipline, but not through degrading or violent punishment.',
          sourceIds: ['rte', 'constitution'],
          topicId: 'safe-environment',
        ),
        QuizQuestion(
          id: 'sr-4',
          prompt:
              'Which UGC regulations specifically require higher educational institutions to prevent and penalise ragging?',
          options: [
            'UGC Academic Integrity Regulations, 2018',
            'UGC Anti-Ragging Regulations, 2009',
            'UGC Grievance Redressal Regulations, 2012',
            'UGC Equity Regulations, 2012',
          ],
          correctIndex: 1,
          explanation:
              'The UGC (Prevention, Prohibition and Redressal of Ragging in Higher Educational Institutions) Regulations, 2009 require an Anti-Ragging Committee, helpline and inquiry process. Other UGC regulations cover different issues.',
          sourceIds: ['ugc-ragging'],
          topicId: 'anti-ragging-basics',
        ),
        QuizQuestion(
          id: 'sr-5',
          prompt:
              'A student at a university reports repeated sexually coloured remarks by a senior. Which framework is directly relevant?',
          options: [
            'Only general school discipline rules',
            'UGC regulations on sexual harassment prevention and redressal',
            'Cyber safety rules because remarks are always online',
            'No framework applies unless physical contact occurred',
          ],
          correctIndex: 1,
          explanation:
              'The UGC (Prevention, Prohibition and Redressal of Sexual Harassment of Women Employees and Students in Higher Educational Institutions) Regulations, 2015 build on the Supreme Court’s Vishaka guidelines. Sexual harassment includes verbal conduct and does not require physical contact.',
          sourceIds: ['ugc-she', 'vishaka'],
          topicId: 'reporting-harassment',
        ),
        QuizQuestion(
          id: 'sr-6',
          prompt:
              'Under the DPDP Act, 2023, processing a child’s personal data generally requires:',
          options: [
            'No consent because children do not have data rights',
            'Verifiable consent of a parent or guardian, subject to exceptions',
            'Consent from the child’s classmates',
            'Only a school notice displayed on a noticeboard',
          ],
          correctIndex: 1,
          explanation:
              'Section 9 of the DPDP Act, 2023 generally requires verifiable consent of a parent or guardian before processing a child’s personal data, with narrow exemptions for certain purposes notified by government.',
          sourceIds: ['dpdp'],
          topicId: 'privacy-and-data',
        ),
      ],
    ),
    QuizSet(
      id: 'fundamental-rights-quiz',
      title: 'Fundamental Rights Essentials',
      description:
          'Articles 14, 15, 19, 21, 21A, 25 and 32, including their limits.',
      categoryLabel: 'Fundamental Rights',
      icon: Icons.account_balance_outlined,
      questions: [
        QuizQuestion(
          id: 'fr-1',
          prompt: 'What does Article 14 of the Constitution guarantee?',
          options: [
            'Identical treatment for everyone in every situation',
            'Equality before law and equal protection of laws',
            'Free education for all ages',
            'A guarantee that no law can ever be challenged',
          ],
          correctIndex: 1,
          explanation:
              'Article 14 guarantees equality before law and equal protection of laws. It permits reasonable classification and does not mean everyone must be treated identically; arbitrary or manifestly arbitrary state action can be struck down.',
          sourceIds: ['constitution', 'adr-2024'],
        ),
        QuizQuestion(
          id: 'fr-2',
          prompt: 'What happened to the right to property as a Fundamental Right?',
          options: [
            'It was never part of the Constitution',
            'It was removed by the 42nd Amendment, 1976',
            'It was omitted by the 44th Amendment, 1979 and is now Article 300A',
            'It remains Article 19(1)(f) today',
          ],
          correctIndex: 2,
          explanation:
              'Article 19(1)(f) was omitted by the 44th Amendment, 1979 with effect from 20 June 1979. Property is now a constitutional right under Article 300A, not a Fundamental Right under Part III.',
          sourceIds: ['constitution'],
        ),
        QuizQuestion(
          id: 'fr-3',
          prompt:
              'According to Maneka Gandhi v. Union of India (1978), a law depriving a person of life or personal liberty under Article 21 must have a procedure that is:',
          options: [
            'Any procedure passed by the legislature',
            'Fair, just and reasonable and not arbitrary',
            'Approved by the school principal',
            'Applicable only to Indian citizens, not non-citizens',
          ],
          correctIndex: 1,
          explanation:
              'Maneka Gandhi held that the “procedure established by law” in Article 21 must be fair, just and reasonable, and linked Article 21 with the guarantees of Articles 14 and 19.',
          sourceIds: ['maneka-gandhi', 'constitution'],
        ),
        QuizQuestion(
          id: 'fr-4',
          prompt: 'Article 21A guarantees free and compulsory education for:',
          options: [
            'All persons regardless of age',
            'Children aged 6 to 14 years',
            'Only college students',
            'Only children who are already enrolled in private schools',
          ],
          correctIndex: 1,
          explanation:
              'Article 21A is limited to children aged 6 to 14, with the manner and delivery of education left to legislation (the RTE Act, 2009). It should not be described as an unconditional right for all ages.',
          sourceIds: ['constitution', 'rte'],
        ),
        QuizQuestion(
          id: 'fr-5',
          prompt: 'Which statement best describes Article 25 on freedom of religion?',
          options: [
            'It is absolute and cannot be limited for any reason',
            'It protects freedom of conscience and religious practice, subject to public order, morality, health and other Part III rights',
            'It applies only to majority religious communities',
            'It allows any practice even if it violates another person’s fundamental rights',
          ],
          correctIndex: 1,
          explanation:
              'Article 25(1) protects freedom of conscience and the right freely to profess, practise and propagate religion, but is expressly made subject to public order, morality and health and the other provisions of Part III. Articles 25(2)(a) and (b) also allow regulation of secular activities and social welfare reform.',
          sourceIds: ['constitution'],
        ),
        QuizQuestion(
          id: 'fr-6',
          prompt:
              'During a National Emergency, Articles 20 and 21 have a special protection under:',
          options: [
            'Article 358',
            'Article 359(1)',
            'Article 300A',
            'Article 19(2)',
          ],
          correctIndex: 1,
          explanation:
              'Article 359(1) allows suspension of enforcement of Fundamental Rights during an Emergency, but expressly excludes Articles 20 and 21. Article 358 relates to suspension of Article 19 during a war or external-aggression Emergency.',
          sourceIds: ['constitution', 'satender-kumar-antil'],
        ),
      ],
    ),
    QuizSet(
      id: 'responsibilities-safety-quiz',
      title: 'Responsibilities, Safety and Digital Life',
      description:
          'Academic integrity, online conduct, workplace fairness and consumer awareness.',
      categoryLabel: 'Legal Awareness and Responsibilities',
      icon: Icons.volunteer_activism_outlined,
      questions: [
        QuizQuestion(
          id: 'rs-1',
          prompt:
              'Under the UGC Academic Integrity Regulations, 2018, which work is specifically covered by the plagiarism definition?',
          options: [
            'Every classroom quiz and homework sheet without exception',
            'Thesis, dissertation and research claims at masters and research levels, while routine assignments and answer scripts are excluded',
            'Only published newspaper articles',
            'Only group projects in school',
          ],
          correctIndex: 1,
          explanation:
              'The 2018 UGC Regulations define plagiarism with reference to a student’s thesis, dissertation or research claim for masters and higher qualifications, expressly excluding routine assignments, answer scripts and similar non-research work from that definition.',
          sourceIds: ['ugc-integrity-2018'],
          topicId: 'academic-honesty',
        ),
        QuizQuestion(
          id: 'rs-2',
          prompt:
              'Which provision of the Information Technology Act, 2000 addresses cheating by personation using a computer resource?',
          options: ['Section 66A', 'Section 66C', 'Section 66D', 'Section 43A'],
          correctIndex: 2,
          explanation:
              'Section 66D penalises cheating by personation by using a computer resource. Section 66C deals with identity theft, while Section 66A was omitted by the Jan Vishwas Act, 2023.',
          sourceIds: ['it-act'],
          topicId: 'safe-online-conduct',
        ),
        QuizQuestion(
          id: 'rs-3',
          prompt:
              'Under the Bharatiya Nyaya Sanhita, 2023, which section defines sexual harassment including unwelcome physical contact, demand for sexual favours and sexually coloured remarks?',
          options: ['Section 74', 'Section 75', 'Section 351', 'Section 303'],
          correctIndex: 1,
          explanation:
              'BNS Section 75 covers sexual harassment through unwelcome physical contact and advances, demand or request for sexual favours, showing pornography against the will of a woman, or sexually coloured remarks. Section 74 covers assault or criminal force with intent to outrage modesty.',
          sourceIds: ['bns'],
          topicId: 'reporting-harassment',
        ),
        QuizQuestion(
          id: 'rs-4',
          prompt:
              'Under the POSH Act, 2013, an employer generally must constitute an Internal Complaints Committee at a workplace employing:',
          options: [
            '10 or more workers',
            '100 or more workers',
            'Only government offices',
            'No workplace is required to constitute one',
          ],
          correctIndex: 0,
          explanation:
              'Section 4 of the POSH Act, 2013 requires an Internal Complaints Committee at every workplace employing 10 or more workers. Where it is not constituted (for example, fewer than 10 workers or a complaint against the employer), the Local Complaints Committee under Section 6 handles complaints.',
          sourceIds: ['posh-act'],
        ),
        QuizQuestion(
          id: 'rs-5',
          prompt:
              'A student buys a defective laptop for personal use. Under the Consumer Protection Act, 2019, which body generally hears a consumer dispute at the district level, subject to pecuniary limits?',
          options: [
            'The District Consumer Disputes Redressal Commission',
            'The Election Commission',
            'A criminal trial court only',
            'The school disciplinary committee',
          ],
          correctIndex: 0,
          explanation:
              'Sections 34 and 35 of the Consumer Protection Act, 2019 establish the District Consumer Disputes Redressal Commission and allow a consumer to file a complaint, subject to the applicable pecuniary jurisdiction. A personal-use purchase is generally a “consumer” transaction; commercial-purpose purchases are excluded except for self-employment livelihood.',
          sourceIds: ['consumer-protection-act'],
        ),
        QuizQuestion(
          id: 'rs-6',
          prompt:
              'Section 3 of the Code on Wages, 2019 prohibits discrimination in wages on which ground?',
          options: [
            'Gender',
            'Only age',
            'Only place of residence',
            'No ground, because wages are entirely private contracts',
          ],
          correctIndex: 0,
          explanation:
              'Section 3 of the Code on Wages, 2019 prohibits discrimination on the ground of gender in matters relating to wages by the same employer for the same work or work of a similar nature, subject to the Code’s provisions and exemptions.',
          sourceIds: ['code-on-wages', 'constitution'],
        ),
      ],
    ),
  ];

  static QuizSet? byId(String id) {
    for (final quiz in all) {
      if (quiz.id == id) return quiz;
    }
    return null;
  }

  static int get totalQuestions =>
      all.fold(0, (sum, quiz) => sum + quiz.questions.length);
}
