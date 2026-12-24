import '../data/legal_glossary.dart';
import '../models/glossary_entry.dart';
import '../models/topic.dart';
import '../models/topic_detail_extra.dart';

class LegalDetailExtras {
  static const GlossaryEntry freedomOfExpression = GlossaryEntry(
    term: 'Freedom of expression',
    definition:
        'The right to hold and share opinions and ideas without coercion or '
        'unfair censorship, subject to lawful limits that prevent harm, '
        'harassment or serious disruption.',
    category: 'Fundamental Rights',
  );

  static const GlossaryEntry freedomOfConscience = GlossaryEntry(
    term: 'Freedom of conscience',
    definition:
        'The right to hold any belief, or no belief, and to live according to '
        'conscience without being forced to conform.',
    category: 'Fundamental Rights',
  );

  static const GlossaryEntry academicIntegrity = GlossaryEntry(
    term: 'Academic integrity',
    definition:
        'Honesty in study and assessment: submitting your own work, crediting '
        'sources and following agreed rules on collaboration and tools.',
    category: 'Student Responsibilities',
  );

  static const GlossaryEntry negligence = GlossaryEntry(
    term: 'Negligence',
    definition:
        'Failure to take reasonable care that causes harm or creates a serious '
        'risk of harm to another person.',
    category: 'Legal Concepts',
  );

  static const GlossaryEntry legalCapacity = GlossaryEntry(
    term: 'Legal capacity',
    definition:
        'A person’s legal ability to enter binding agreements, which may be '
        'limited for minors depending on the agreement and local law.',
    category: 'Legal Concepts',
  );

  static const GlossaryEntry evidence = GlossaryEntry(
    term: 'Evidence',
    definition:
        'Facts, documents, messages or witness accounts that help establish '
        'what happened in a complaint, inquiry or legal process.',
    category: 'Legal Concepts',
  );

  static const GlossaryEntry confidentiality = GlossaryEntry(
    term: 'Confidentiality',
    definition:
        'The duty to keep shared personal information private and disclose it '
        'only where necessary and permitted.',
    category: 'Student Rights',
  );

  static const GlossaryEntry victimisation = GlossaryEntry(
    term: 'Victimisation',
    definition:
        'Unfair treatment of a person because they reported a concern or '
        'exercised a right.',
    category: 'Student Rights',
  );

  static const GlossaryEntry accessibility = GlossaryEntry(
    term: 'Accessibility',
    definition:
        'Designing spaces, materials and services so people with different '
        'abilities can use them without unnecessary barriers.',
    category: 'Education Rights',
  );

  static const String provisionsNote =
      'Provision names differ by country, state and institution; check your '
      'local law or school policy for the exact rules that apply to you.';

  static final Map<String, TopicDetailExtra> byTopic = {
    'right-to-education': _extra(
      definitionTerms: ['Right to education', 'Reasonable accommodation'],
      provisions: [
        'Constitutional guarantees of the right to education',
        'Education statutes and school admission and retention rules',
      ],
      studentRights: [
        'Enrol and attend without unfair exclusion',
        'Receive reasonable support for additional learning needs',
      ],
      responsibilities: [
        'Attend regularly and participate respectfully',
        'Use school facilities and resources responsibly',
      ],
      takeaways: [
        'Education is a right, not a privilege',
        'Serious exclusion requires notice and a fair process',
        'Ask for support early when barriers appear',
      ],
    ),
    'safe-environment': _extra(
      definitionTerms: ['Duty of care', 'Harassment', 'Cyberbullying'],
      provisions: [
        'Child protection and safeguarding legislation',
        'School safety, discipline and anti-bullying policies',
      ],
      studentRights: [
        'Learn in a safe setting free from bullying and humiliation',
        'Report harm without unfair retaliation',
      ],
      responsibilities: [
        'Treat classmates and staff with dignity',
        'Report safety concerns instead of joining in',
      ],
      takeaways: [
        'Bullying includes online conduct',
        'Adults have a duty to act on reports',
        'Physical punishment and degrading treatment are not acceptable',
      ],
    ),
    'student-expression': _extra(
      definitionTerms: ['Discrimination'],
      extraDefinitions: [freedomOfExpression],
      provisions: [
        'Constitutional protection for speech and expression',
        'School rules on time, place and substantial disruption',
      ],
      studentRights: [
        'Ask questions and express opinions respectfully',
        'Take part in clubs, debates and student publications',
      ],
      responsibilities: [
        'Avoid threats, hate speech and harassment',
        'Respect the right of others to disagree',
      ],
      takeaways: [
        'Opinion is protected; harassment is not',
        'Limits on expression must be clear and fairly applied',
        'A calm written request is an effective way to be heard',
      ],
    ),
    'equality-non-discrimination': _extra(
      definitionTerms: [
        'Equality before law',
        'Discrimination',
        'Reasonable accommodation',
      ],
      provisions: [
        'Constitutional equality and non-discrimination guarantees',
        'Education and anti-discrimination statutes',
      ],
      studentRights: [
        'Equal access and treatment at school',
        'Protection from bias and from retaliation for complaining',
      ],
      responsibilities: [
        'Respect differences and include peers',
        'Challenge unfair rules through proper channels',
      ],
      takeaways: [
        'Equal treatment is the default rule',
        'Rules that indirectly disadvantage a group can be unfair',
        'Accommodations remove barriers without lowering standards',
      ],
    ),
    'freedom-of-conscience': _extra(
      extraDefinitions: [freedomOfConscience],
      provisions: [
        'Constitutional protection of thought, belief and conscience',
        'School policies on assemblies and respectful alternatives',
      ],
      studentRights: [
        'Hold any belief or no belief without coercion',
        'Ask for a neutral alternative to a compulsory ritual',
      ],
      responsibilities: [
        'Respect the beliefs of classmates and teachers',
        'Raise requests calmly with a parent or trusted staff member',
      ],
      takeaways: [
        'Belief and non-belief are personal choices',
        'No student should be penalised for conscience',
        'Schools should accommodate diversity respectfully',
      ],
    ),
    'fair-hearing': _extra(
      definitionTerms: ['Due process', 'Natural justice'],
      provisions: [
        'Constitutional and statutory due process guarantees',
        'School discipline, notice and appeal procedures',
      ],
      studentRights: [
        'Receive clear notice of any allegation',
        'Explain your side and appeal a serious decision',
      ],
      responsibilities: [
        'Present facts honestly and on time',
        'Respect the outcome of a fair process',
      ],
      takeaways: [
        'No serious punishment without a fair hearing',
        'Decisions should rest on evidence, not rumours',
        'Keep written copies of notices and appeal outcomes',
      ],
    ),
    'respect-others': _extra(
      definitionTerms: ['Consent', 'Harassment'],
      provisions: [
        'School codes of conduct and dignity policies',
        'Privacy rules covering personal photos and messages',
      ],
      studentRights: [
        'Personal dignity, privacy and consent',
        'Expect permission before being recorded or posted',
      ],
      responsibilities: [
        'Ask before recording or sharing someone else',
        'Include peers and avoid harassment',
      ],
      takeaways: [
        'Rights are shared by everyone',
        'Disagreement is fine; intimidation is not',
        'Consent matters online as much as offline',
      ],
    ),
    'academic-honesty': _extra(
      definitionTerms: ['Plagiarism'],
      extraDefinitions: [academicIntegrity],
      provisions: [
        'School and examination integrity regulations',
        'Intellectual property and copyright law',
      ],
      studentRights: [
        'Be assessed fairly on work that is genuinely yours',
        'Know the rules on collaboration and AI tools in advance',
      ],
      responsibilities: [
        'Credit sources and submit original work',
        'Never share or receive exam questions or answers',
      ],
      takeaways: [
        'Copying without credit is plagiarism',
        'Asking to learn differs from asking for answers to submit',
        'Honest work protects fair assessment for all',
      ],
    ),
    'school-rules-safety': _extra(
      definitionTerms: ['Duty of care'],
      extraDefinitions: [negligence],
      provisions: [
        'Education, laboratory and transport safety regulations',
        'School attendance, conduct and protective-equipment policies',
      ],
      studentRights: [
        'A safe physical learning environment',
        'Rules that are clear, lawful and applied equally',
      ],
      responsibilities: [
        'Follow safety instructions and attendance rules',
        'Question unfair rules respectfully rather than breaking them',
      ],
      takeaways: [
        'Safety instructions exist to prevent real harm',
        'Fair rules should be written and consistently enforced',
        'Raise concerns through the proper channel',
      ],
    ),
    'rule-of-law': _extra(
      definitionTerms: ['Rule of law', 'Equality before law', 'Due process'],
      provisions: [
        'Constitutional limits on official and institutional power',
        'Published administrative and school regulations',
      ],
      studentRights: [
        'Be governed by published, fair rules',
        'Challenge arbitrary or discriminatory decisions',
      ],
      responsibilities: [
        'Follow lawful rules and procedures',
        'Respect fair decisions even when you disagree',
      ],
      takeaways: [
        'No person or official is above the law',
        'Rules should be public and applied consistently',
        'A way to challenge decisions is essential',
      ],
    ),
    'contracts-and-minors': _extra(
      definitionTerms: ['Consumer rights'],
      extraDefinitions: [legalCapacity],
      provisions: [
        'Contract law and rules on the legal capacity of minors',
        'Consumer protection and unfair contract terms legislation',
      ],
      studentRights: [
        'Clear information about price, renewal and terms',
        'Protection from unfair or deceptive contract terms',
      ],
      responsibilities: [
        'Read terms before clicking accept',
        'Ask a parent or guardian before major commitments',
      ],
      takeaways: [
        'Free trials can turn into paid subscriptions',
        'Age affects which agreements are binding',
        'Check renewal dates and cancel unwanted trials in time',
      ],
    ),
    'privacy-and-data': _extra(
      definitionTerms: ['Personal data', 'Consent'],
      provisions: [
        'Data protection and privacy legislation',
        'School student-record and platform privacy policies',
      ],
      studentRights: [
        'Know how your personal data is collected and used',
        'Ask to access and correct inaccurate records',
      ],
      responsibilities: [
        'Use strong unique passwords and two-step verification',
        'Check app permissions before granting access',
      ],
      takeaways: [
        'Personal data includes photos, grades and location',
        'Deny permissions an app does not need',
        'Limit what you share on forms and public profiles',
      ],
    ),
    'inclusive-education': _extra(
      definitionTerms: [
        'Reasonable accommodation',
        'Discrimination',
        'Right to education',
      ],
      extraDefinitions: [accessibility],
      provisions: [
        'Education law on inclusive education and reasonable adjustment',
        'Disability rights and accessibility regulations',
      ],
      studentRights: [
        'Learn alongside peers with appropriate support',
        'Accessible materials, spaces and assessment arrangements',
      ],
      responsibilities: [
        'Respect different learning needs and styles',
        'Support inclusive practices in class',
      ],
      takeaways: [
        'Adjustments remove barriers without lowering standards',
        'Students and families should be consulted about support',
        'Segregation should not be the default option',
      ],
    ),
    'fair-assessment': _extra(
      definitionTerms: ['Due process', 'Natural justice'],
      provisions: [
        'Education and examination regulations',
        'School assessment rubrics, review and appeal policies',
      ],
      studentRights: [
        'Know assessment criteria before being graded',
        'Receive consistent marking and a route to request review',
      ],
      responsibilities: [
        'Submit your own work by the stated deadline',
        'Use the appeal process respectfully and with evidence',
      ],
      takeaways: [
        'Criteria and rubrics should be shared in advance',
        'Similar work should receive similar marks',
        'Misconduct findings need evidence and a fair process',
      ],
    ),
    'school-information-rights': _extra(
      definitionTerms: ['Personal data', 'Due process'],
      provisions: [
        'Right to information and administrative transparency laws',
        'Data protection rules for student records',
        'School governance and student or parent representation policies',
      ],
      studentRights: [
        'See published rules and information about decisions',
        'Request access to and correction of your own records',
      ],
      responsibilities: [
        'Respect the privacy of other students’ records',
        'Use official channels for information requests',
      ],
      takeaways: [
        'Ask for serious decisions in writing',
        'Student councils give your views a legitimate voice',
        'Inaccurate records should be corrected promptly',
      ],
    ),
    'child-protection-basics': _extra(
      definitionTerms: [
        'Safeguarding',
        'Duty of care',
        'Mandatory reporting',
      ],
      provisions: [
        'Child protection and safeguarding legislation',
        'Mandatory reporting duties for teachers and other professionals',
      ],
      studentRights: [
        'Protection from abuse, neglect and exploitation',
        'Be listened to and taken seriously when disclosing harm',
      ],
      responsibilities: [
        'Tell a trusted adult as soon as you feel unsafe',
        'Support a friend without keeping harmful secrets',
      ],
      takeaways: [
        'Asking for help is not tattling',
        'Secrets about touch or private messages are a warning sign',
        'Call emergency services when in immediate danger',
      ],
    ),
    'reporting-child-harm': _extra(
      definitionTerms: ['Mandatory reporting', 'Safeguarding'],
      extraDefinitions: [confidentiality],
      provisions: [
        'Child protection reporting laws and helplines',
        'School safeguarding referral procedures',
      ],
      studentRights: [
        'Safe and confidential reporting channels',
        'Protection from retaliation after raising a concern',
      ],
      responsibilities: [
        'Share the facts you know honestly',
        'Record dates safely without putting yourself at risk',
      ],
      takeaways: [
        'You do not have to prove harm before reporting',
        'Professionals assess the concern and decide on action',
        'Immediate danger warrants emergency help first',
      ],
    ),
    'child-labour-and-exploitation': _extra(
      definitionTerms: ['Exploitation', 'Safeguarding'],
      provisions: [
        'Child labour prohibition and hazardous-work laws',
        'Anti-trafficking and child protection statutes',
      ],
      studentRights: [
        'Protection from forced, hazardous or exploitative work',
        'Access to education, safety and support',
      ],
      responsibilities: [
        'Report exploitation to a trusted adult or authority',
        'Distinguish safe learning opportunities from coercion',
      ],
      takeaways: [
        'Work that endangers health or blocks school is a serious concern',
        'Forced labour, debt bondage and trafficking are never acceptable',
        'Schools, helplines and authorities can help families',
      ],
    ),
    'women-safety-campus': _extra(
      definitionTerms: ['Gender-based violence', 'Harassment', 'Consent'],
      provisions: [
        'Laws against sexual harassment and gender-based violence',
        'Campus safety and complaint committee policies',
      ],
      studentRights: [
        'Safe access to classes, hostels and campus spaces',
        'Confidential, prompt and fair handling of complaints',
      ],
      responsibilities: [
        'Respect boundaries and consent',
        'Support peers and report misconduct safely',
      ],
      takeaways: [
        'Unwanted comments, stalking and touching are misconduct',
        'Keep evidence and report patterns of behaviour',
        'Bystanders can help without escalating risk',
      ],
    ),
    'consent-and-boundaries': _extra(
      definitionTerms: ['Consent', 'Harassment', 'Personal data'],
      provisions: [
        'Laws on assault, harassment and privacy',
        'School conduct and digital-sharing policies',
      ],
      studentRights: [
        'Bodily autonomy, privacy and dignity',
        'Withdraw consent at any time',
      ],
      responsibilities: [
        'Ask clearly and accept no without pressure',
        'Never share private images or messages without permission',
      ],
      takeaways: [
        'Silence, fear or pressure is not consent',
        'Consent is voluntary, informed, specific and revocable',
        'Forwarding private content is a serious harm',
      ],
    ),
    'reporting-harassment': _extra(
      definitionTerms: ['Harassment'],
      extraDefinitions: [evidence, victimisation],
      provisions: [
        'Anti-harassment and online harassment laws',
        'School complaint and student welfare procedures',
      ],
      studentRights: [
        'A safe environment and a fair investigation',
        'Protection from victimisation after reporting',
      ],
      responsibilities: [
        'Record dates, facts and witnesses safely',
        'Accompany a friend to seek help when needed',
      ],
      takeaways: [
        'Document incidents while details are fresh',
        'Do not confront an aggressive person alone',
        'Use trusted adults and official reporting channels',
      ],
    ),
    'safe-online-conduct': _extra(
      definitionTerms: ['Cyberbullying', 'Defamation'],
      provisions: [
        'Cyberbullying and online harassment laws',
        'Defamation, privacy and school digital-conduct policies',
      ],
      studentRights: [
        'Protection from online abuse and harassment',
        'Privacy of personal information',
      ],
      responsibilities: [
        'Verify information before sharing it',
        'Do not post insults, threats or someone else’s private details',
      ],
      takeaways: [
        'Online actions have real-world consequences',
        'Screenshots outlive disappearing messages',
        'Report abuse and block harmful accounts',
      ],
    ),
    'phishing-and-scams': _extra(
      definitionTerms: ['Phishing', 'Personal data', 'Consumer rights'],
      provisions: [
        'Consumer protection and fraud legislation',
        'Cybercrime and data protection laws',
      ],
      studentRights: [
        'Protection from deceptive and unfair practices',
        'Recourse and reporting routes when defrauded',
      ],
      responsibilities: [
        'Never share passwords, OTPs or verification codes',
        'Verify unexpected requests through official channels',
      ],
      takeaways: [
        'Urgency and secrecy are common scam tactics',
        'Check sender addresses and links before tapping',
        'Report suspicious messages to the platform and an adult',
      ],
    ),
    'digital-footprint': _extra(
      definitionTerms: ['Personal data', 'Consent'],
      provisions: [
        'Data protection and privacy legislation',
        'Platform terms and content-removal procedures',
      ],
      studentRights: [
        'Manage privacy settings and personal data',
        'Request removal of harmful or non-consensual content',
      ],
      responsibilities: [
        'Think before posting or tagging others',
        'Use strong unique passwords and two-step verification',
      ],
      takeaways: [
        'Public posts can be permanent and searchable',
        'Review app permissions and old profiles regularly',
        'Build a respectful online reputation',
      ],
    ),
    'anti-ragging-basics': _extra(
      definitionTerms: ['Ragging', 'Harassment', 'Cyberbullying'],
      provisions: [
        'Anti-ragging regulations and institutional codes of conduct',
        'Education law duties on student safety',
      ],
      studentRights: [
        'Freedom from hazing, humiliation and intimidation',
        'A safe hostel, classroom and campus environment',
      ],
      responsibilities: [
        'Never take part in coercive initiation rituals',
        'Check on peers who are targeted',
      ],
      takeaways: [
        'Ragging is misconduct, not harmless tradition',
        'It includes hostel, classroom and online behaviour',
        'Peer pressure is not a defence',
      ],
    ),
    'anti-ragging-reporting': _extra(
      definitionTerms: ['Ragging'],
      extraDefinitions: [confidentiality],
      provisions: [
        'Anti-ragging helpline and complaint committee rules',
        'Institutional disciplinary and protective procedures',
      ],
      studentRights: [
        'Confidential and prompt reporting',
        'Protection from retaliation after reporting',
      ],
      responsibilities: [
        'Report incidents as a victim or a witness',
        'Preserve messages and note dates and witnesses safely',
      ],
      takeaways: [
        'Report early before harm escalates',
        'Witnesses play a vital role in prevention',
        'Know your institution’s anti-ragging contacts',
      ],
    ),
    'anti-ragging-policy': _extra(
      definitionTerms: ['Ragging', 'Duty of care', 'Due process'],
      provisions: [
        'Anti-ragging regulations requiring visible helplines',
        'Institutional duty-of-care and inquiry duties',
      ],
      studentRights: [
        'Accessible complaint channels and written rules',
        'A prompt and impartial inquiry',
      ],
      responsibilities: [
        'Follow campus conduct rules',
        'Use official review and appeal routes',
      ],
      takeaways: [
        'Policies and helpline contacts should be visible',
        'Complaints deserve a fair, documented inquiry',
        'Students can ask to see the written policy',
      ],
    ),
  };

  static TopicDetailExtra forTopic(Topic topic) {
    final extra = byTopic[topic.id];
    if (extra != null) return extra;
    return _extra(
      definitionTerms: topic.relatedTerms,
      provisions: const [
        'Relevant constitutional, statutory and institutional rules',
      ],
      studentRights: topic.keyPoints.take(2).toList(),
      responsibilities: const [
        'Respect the rights and dignity of others',
        'Follow fair rules and seek help from trusted adults',
      ],
      takeaways: topic.keyPoints.take(3).toList(),
    );
  }

  static TopicDetailExtra _extra({
    required List<String> definitionTerms,
    List<GlossaryEntry> extraDefinitions = const <GlossaryEntry>[],
    required List<String> provisions,
    required List<String> studentRights,
    required List<String> responsibilities,
    required List<String> takeaways,
  }) {
    final definitions = <GlossaryEntry>[];
    final seen = <String>{};
    for (final term in [...definitionTerms.map((t) => LegalGlossary.byTerm(t)), ...extraDefinitions]
        .whereType<GlossaryEntry>()) {
      if (seen.add(term.term.toLowerCase())) definitions.add(term);
    }
    return TopicDetailExtra(
      definitions: definitions,
      provisions: provisions,
      studentRights: studentRights,
      responsibilities: responsibilities,
      takeaways: takeaways,
    );
  }
}
