import '../models/topic.dart';

class LegalContent {
  static const String disclaimer =
      'Learna offers general legal awareness for education only. It is not '
      'legal advice. Rules vary by country, state and school; ask a qualified '
      'professional or a trusted adult about your specific situation.';

  static const List<Topic> topics = [
    Topic(
      id: 'right-to-education',
      category: TopicCategory.studentRights,
      title: 'The Right to Education',
      summary: 'Every child and student has the right to attend school and learn in a safe setting.',
      explanation:
          'Education is a basic right, not a privilege. Schools must allow eligible '
          'students to enrol, attend classes and take part in learning activities without '
          'unfair exclusion. Many education laws also require reasonable support for '
          'students with disabilities and protections against arbitrary expulsion.',
      keyPoints: [
        'Enrolment and attendance must be open without discrimination.',
        'Discipline should be fair, explained and proportionate.',
        'Reasonable accommodations help students with different needs learn.',
        'Schools have a duty to provide a safe, respectful environment.',
      ],
      exampleTitle: 'Example: Being sent home without a reason',
      exampleBody:
          'A student is told to leave class for the rest of the week with no written '
          'reason and no chance to respond. Fair process means the student and a parent '
          'should be informed of the concern, allowed to explain, and told how to appeal.',
      relatedTerms: ['Due process', 'Right to education', 'Discrimination'],
      readingMinutes: 4,
    ),
    Topic(
      id: 'safe-environment',
      category: TopicCategory.studentRights,
      title: 'Safety, Bullying and Dignity',
      summary: 'You have the right to learn without harassment, bullying or humiliating punishment.',
      explanation:
          'A safe school covers physical safety, emotional well-being and protection '
          'from bullying, including online bullying. Many schools are required to have '
          'clear reporting channels and to act when a student reports harm. Corporal '
          'punishment and degrading treatment are prohibited in many jurisdictions.',
      keyPoints: [
        'Bullying includes repeated intimidation, exclusion and cyberbullying.',
        'Report incidents to a trusted teacher, counsellor or parent.',
        'Schools should investigate complaints promptly and protect the reporter.',
        'No one should face physical punishment or public humiliation.',
      ],
      exampleTitle: 'Example: Group chat harassment',
      exampleBody:
          'Classmates share mocking edits of a student in a group chat every day. Even '
          'though it happens outside class, it affects the student at school. Saving '
          'screenshots and reporting it to a teacher or parent helps the school act.',
      relatedTerms: ['Harassment', 'Cyberbullying', 'Duty of care'],
      readingMinutes: 4,
    ),
    Topic(
      id: 'student-expression',
      category: TopicCategory.studentRights,
      title: 'Expression and Opinion at School',
      summary: 'You may hold and share views, while respecting others and school rules on disruption.',
      explanation:
          'Students do not leave their freedom of thought and expression at the school '
          'gate. You can ask questions, join debates and express opinions. At the same '
          'time, expression can be reasonably limited when it incites harm, harasses '
          'others, or substantially disrupts learning. Rules must be applied fairly.',
      keyPoints: [
        'Asking questions and disagreeing respectfully is protected in spirit.',
        'Schools may set narrow rules about time, place and disruption.',
        'Threats, hate speech and harassment are not the same as opinion.',
        'School publications and clubs are often spaces for lawful expression.',
      ],
      exampleTitle: 'Example: A letter to the student council',
      exampleBody:
          'A student writes a calm letter asking the school to improve canteen hygiene. '
          'Disagreeing with a policy through a respectful letter is legitimate expression, '
          'even if administrators dislike the message.',
      relatedTerms: ['Freedom of expression', 'Public order', 'Censorship'],
      readingMinutes: 5,
    ),
    Topic(
      id: 'equality-non-discrimination',
      category: TopicCategory.fundamentalRights,
      title: 'Equality and Non-Discrimination',
      summary: 'Everyone is entitled to equal treatment and protection from unfair bias.',
      explanation:
          'Equality means that people in similar situations are treated alike unless '
          'there is a fair and lawful reason for a difference. Discrimination on grounds '
          'such as gender, religion, disability, race, caste, language or family background '
          'is prohibited in many constitutional and education frameworks. Equal treatment '
          'can also require positive steps to include those historically excluded.',
      keyPoints: [
        'Equal protection of the law applies to students as much as adults.',
        'Indirect rules that unfairly disadvantage a group can also be discriminatory.',
        'Reasonable accommodation is not special treatment; it removes barriers.',
        'Everyone has the right to complain about bias without retaliation.',
      ],
      exampleTitle: 'Example: A rule that excludes one group',
      exampleBody:
          'A club forbids members from wearing religious symbols while allowing other '
          'decorations. A blanket ban with no safety justification may amount to '
          'discrimination and should be questioned through a trusted adult or forum.',
      relatedTerms: ['Equality before law', 'Discrimination', 'Reasonable accommodation'],
      readingMinutes: 5,
    ),
    Topic(
      id: 'freedom-of-conscience',
      category: TopicCategory.fundamentalRights,
      title: 'Freedom of Thought and Conscience',
      summary: 'Your beliefs and conscience are your own, and schools should not force conformity.',
      explanation:
          'Freedom of conscience protects the right to hold any belief, or no belief, '
          'without coercion. In a diverse classroom, schools usually set common activities '
          'for learning while allowing respectful opt-outs or alternatives where '
          'conscience is deeply affected. No student should be penalised for their beliefs.',
      keyPoints: [
        'Belief, non-belief and changing your mind are personal choices.',
        'Mandatory participation in a religious act may be challengeable.',
        'Respect for others beliefs is part of a plural classroom.',
        'Ask about alternative arrangements through a parent or teacher.',
      ],
      exampleTitle: 'Example: A mandatory ceremony',
      exampleBody:
          'A school requires every student to attend a religious assembly with no '
          'alternative. A student who is uncomfortable can ask, with a parent, for a '
          'neutral option that does not single them out for punishment.',
      relatedTerms: ['Conscience', 'Pluralism', 'Coercion'],
      readingMinutes: 4,
    ),
    Topic(
      id: 'fair-hearing',
      category: TopicCategory.fundamentalRights,
      title: 'Fair Hearing and Due Process',
      summary: 'Before a serious decision is made about you, you deserve notice and a chance to be heard.',
      explanation:
          'Due process is the idea that decisions affecting your rights must follow fair '
          'steps: clear notice of the allegation, a reasonable opportunity to respond, '
          'an impartial decision-maker and a way to appeal. It applies to school '
          'discipline as well as formal courts and public bodies.',
      keyPoints: [
        'Know what you are accused of and who is deciding.',
        'You generally have a right to explain your side.',
        'Decisions should be based on evidence, not rumours.',
        'Ask about the appeal process in writing.',
      ],
      exampleTitle: 'Example: A suspension without notice',
      exampleBody:
          'A student is suspended immediately for an alleged fight without being told '
          'what happened or given a chance to speak. Requesting a written notice and a '
          'meeting with a parent is a reasonable first step.',
      relatedTerms: ['Due process', 'Natural justice', 'Appeal'],
      readingMinutes: 5,
    ),
    Topic(
      id: 'respect-others',
      category: TopicCategory.responsibilities,
      title: 'Respecting the Rights of Others',
      summary: 'Your rights work best when you protect the same rights for classmates and teachers.',
      explanation:
          'Rights are shared. Speaking freely does not include insulting or threatening '
          'someone; using a device does not include recording or posting others without '
          'consent. Respect means listening, keeping people safe and treating differences '
          'with dignity, both in person and online.',
      keyPoints: [
        'Disagreement is fine; harassment and threats are not.',
        'Ask before recording, photographing or sharing someone else.',
        'Include classmates who are often left out.',
        'Standing up safely for someone being bullied matters.',
      ],
      exampleTitle: 'Example: Sharing a class photo',
      exampleBody:
          'You take a funny photo of a classmate and post it publicly. Even if it was '
          'meant as a joke, the person may feel humiliated. Ask permission first and '
          'remove anything that makes someone uncomfortable.',
      relatedTerms: ['Dignity', 'Consent', 'Harassment'],
      readingMinutes: 3,
    ),
    Topic(
      id: 'academic-honesty',
      category: TopicCategory.responsibilities,
      title: 'Academic Honesty and Integrity',
      summary: 'Honest work builds trust and protects the value of your qualifications.',
      explanation:
          'Academic honesty means submitting work that is genuinely yours and giving '
          'credit when you use someone else’s ideas, words or images. Copying, plagiarised '
          'text, sharing exam answers or using unapproved AI-generated work can lead to '
          'serious consequences and undermines fair assessment for everyone.',
      keyPoints: [
        'Cite sources and use quotation marks for copied wording.',
        'Understand the rules on collaboration and AI tools before using them.',
        'Do not share or receive exam questions or answers.',
        'Asking for help to learn is different from asking for answers to submit.',
      ],
      exampleTitle: 'Example: Copying from a website',
      exampleBody:
          'A student pastes paragraphs from an article without quotation marks or a '
          'reference. Even if the facts are correct, presenting another person’s writing '
          'as your own is plagiarism and can be marked as misconduct.',
      relatedTerms: ['Plagiarism', 'Intellectual property', 'Academic integrity'],
      readingMinutes: 4,
    ),
    Topic(
      id: 'school-rules-safety',
      category: TopicCategory.responsibilities,
      title: 'School Rules, Attendance and Safety',
      summary: 'Following fair rules and attending regularly supports everyone’s learning and safety.',
      explanation:
          'Schools set rules to keep students safe and learning orderly, such as attendance, '
          'dress standards, device use and laboratory safety. Students are expected to '
          'follow lawful, fairly applied rules, and they may also raise concerns when a '
          'rule seems unsafe, unfair or discriminatory through the proper channel.',
      keyPoints: [
        'Regular attendance helps you and your class keep up.',
        'Safety instructions in labs, sports and transport protect lives.',
        'Rules should be clear, written and applied equally.',
        'You can question a rule respectfully instead of breaking it.',
      ],
      exampleTitle: 'Example: Ignoring lab safety gear',
      exampleBody:
          'A student skips protective goggles during a chemistry practical and causes '
          'an accident. Safety rules exist to prevent harm, and refusing them can affect '
          'both the student and the whole class.',
      relatedTerms: ['Duty of care', 'Negligence', 'Regulation'],
      readingMinutes: 3,
    ),
    Topic(
      id: 'rule-of-law',
      category: TopicCategory.legalConcepts,
      title: 'The Rule of Law',
      summary: 'Everyone, including officials and schools, must follow published and fair rules.',
      explanation:
          'The rule of law means that power is limited by law: rules are made openly, '
          'applied consistently, and enforced through fair procedures. No person is above '
          'the law, and decisions should be based on established rules rather than '
          'arbitrary personal discretion.',
      keyPoints: [
        'Laws and rules should be public and understandable.',
        'The same rules should apply to similar cases.',
        'Decision-makers must have lawful authority.',
        'There must be a way to challenge an unfair decision.',
      ],
      exampleTitle: 'Example: Unequal enforcement',
      exampleBody:
          'Two students break the same rule, but only one is punished because of who '
          'their parents are. Unequal enforcement undermines the rule of law and can be '
          'raised with a teacher, head of school or relevant authority.',
      relatedTerms: ['Due process', 'Arbitrary action', 'Accountability'],
      readingMinutes: 4,
    ),
    Topic(
      id: 'contracts-and-minors',
      category: TopicCategory.legalConcepts,
      title: 'Agreements, Contracts and Being a Minor',
      summary: 'Not every promise is a binding contract, and age affects what you can agree to.',
      explanation:
          'A simple contract needs an offer, acceptance, something of value exchanged and '
          'an intention to create legal relations. People under the legal age of majority '
          'often have limited capacity to enter binding contracts, and consumer laws may '
          'protect young buyers from unfair terms. Small everyday purchases are usually '
          'valid, but large commitments need care and adult advice.',
      keyPoints: [
        'Read terms before clicking accept on apps, tickets or subscriptions.',
        'Minors may not be bound by certain contracts, but rules vary by place.',
        'Free trials can turn into paid subscriptions if you do not cancel.',
        'Ask a parent or guardian before paying for big items or signing up.',
      ],
      exampleTitle: 'Example: An in-app subscription',
      exampleBody:
          'A game offers a "free" seven-day trial that auto-renews monthly. The small '
          'print matters: check the renewal terms, cancel before the trial ends, and ask '
          'an adult if a charge appears unexpectedly.',
      relatedTerms: ['Consent', 'Consumer rights', 'Terms of service'],
      readingMinutes: 5,
    ),
    Topic(
      id: 'privacy-and-data',
      category: TopicCategory.legalConcepts,
      title: 'Privacy and Personal Data',
      summary: 'Your personal information deserves care, both offline and on school platforms.',
      explanation:
          'Personal data includes your name, address, photos, location, grades and online '
          'identifiers. Data protection principles generally require organisations to '
          'collect only what they need, keep it secure, explain how it is used and respect '
          'reasonable requests to access or correct it. Strong passwords and privacy '
          'settings are practical habits that protect you every day.',
      keyPoints: [
        'Share only what is necessary on forms and apps.',
        'Use unique, strong passwords and enable two-step verification.',
        'Check permissions before granting location, camera or microphone access.',
        'Ask a teacher or administrator how school platforms store your data.',
      ],
      exampleTitle: 'Example: An app requesting contacts',
      exampleBody:
          'A spelling game asks for access to your entire contact list. That is not needed '
          'for the game to work. Deny the permission and look for safer alternatives.',
      relatedTerms: ['Personal data', 'Consent', 'Security'],
      readingMinutes: 4,
    ),
  ];

  static List<Topic> byCategory(TopicCategory category) =>
      topics.where((topic) => topic.category == category).toList(growable: false);

  static Topic? byId(String id) {
    for (final topic in topics) {
      if (topic.id == id) return topic;
    }
    return null;
  }

  static List<TopicCategory> get categories => TopicCategory.values;
}
