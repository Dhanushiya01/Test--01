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
    Topic(
      id: 'inclusive-education',
      category: TopicCategory.studentRights,
      title: 'Inclusive Education and Support',
      summary: 'Students with different abilities or needs have the right to learn with appropriate support.',
      explanation:
          'Inclusive education means children and students with disabilities or '
          'additional learning needs are educated alongside their peers whenever '
          'possible, with reasonable adjustments such as accessible materials, '
          'extra time, assistive technology or support staff. Excluding a student '
          'solely because of a disability is unfair and may breach education and '
          'equality protections.',
      keyPoints: [
        'Reasonable adjustments remove barriers without lowering standards.',
        'Accessibility covers ramps, readable materials and classroom practices.',
        'Parents and students should be consulted about support plans.',
        'Segregation should not be the default option.',
      ],
      exampleTitle: 'Example: Accessible exam arrangements',
      exampleBody:
          'A student with a visual impairment asks for large-print papers and extra '
          'time. These adjustments let the student show their knowledge fairly '
          'without giving an unfair advantage.',
      relatedTerms: ['Reasonable accommodation', 'Discrimination', 'Accessibility'],
      readingMinutes: 4,
    ),
    Topic(
      id: 'fair-assessment',
      category: TopicCategory.studentRights,
      title: 'Fair Assessment and Examinations',
      summary: 'Tests and grading should be transparent, consistent and free from bias.',
      explanation:
          'Students have an interest in being assessed by clear criteria that are '
          'communicated in advance. Exam rules, marking schemes and appeal routes '
          'should be applied consistently. Accusations of cheating should be '
          'investigated with notice and a chance to respond, not decided on suspicion.',
      keyPoints: [
        'Assessment criteria and grading rubrics should be shared beforehand.',
        'Similar work should receive similar marking.',
        'You should be told how to request a review or appeal a result.',
        'Disciplinary findings need evidence and a fair process.',
      ],
      exampleTitle: 'Example: A disputed exam mark',
      exampleBody:
          'A student believes a marked answer was overlooked. Requesting a formal '
          'recheck under the school’s published appeal process is a legitimate way '
          'to seek a fair review.',
      relatedTerms: ['Due process', 'Transparency', 'Natural justice'],
      readingMinutes: 4,
    ),
    Topic(
      id: 'school-information-rights',
      category: TopicCategory.fundamentalRights,
      title: 'Information and Participation at School',
      summary: 'Students and families can ask about rules, records and decisions that affect them.',
      explanation:
          'Transparency builds trust. Students and parents may reasonably ask to see '
          'school rules, fee and assessment information, and their own records, and '
          'to understand the basis of decisions such as discipline or placement. '
          'Student councils and parent bodies are practical ways to raise issues '
          'collectively and respectfully.',
      keyPoints: [
        'Ask for policies and decisions in writing when the matter is serious.',
        'You can request correction of inaccurate personal records.',
        'Student representation gives your views a legitimate channel.',
        'Respect privacy when discussing other students’ records.',
      ],
      exampleTitle: 'Example: Unclear disciplinary rules',
      exampleBody:
          'A notice mentions a "code of conduct" that was never shared. Asking a '
          'teacher or the school office for the written policy clarifies what is '
          'expected and how decisions are made.',
      relatedTerms: ['Transparency', 'Personal data', 'Participation'],
      readingMinutes: 3,
    ),
    Topic(
      id: 'child-protection-basics',
      category: TopicCategory.studentRights,
      title: 'Child Protection: Your Right to Safety',
      summary: 'Children and young students have the right to be protected from harm, neglect and abuse.',
      explanation:
          'Child protection covers safety from physical, emotional and sexual harm, '
          'as well as neglect. Adults such as teachers, counsellors and school staff '
          'have a duty of care and, in many places, a legal obligation to report '
          'reasonable concerns. Seeking help is not tattling; it is a step toward '
          'safety, and you should not be blamed for disclosing harm.',
      keyPoints: [
        'Harm includes abuse, exploitation, neglect and intimidating behaviour.',
        'Tell a trusted adult immediately if you feel unsafe.',
        'In an emergency, contact local emergency services.',
        'You have the right to be listened to and taken seriously.',
      ],
      exampleTitle: 'Example: A secret request from an adult',
      exampleBody:
          'An adult asks a student to keep an inappropriate private interaction '
          'secret. Secrets about touch, gifts or private messages are a warning '
          'sign; tell a trusted adult right away.',
      relatedTerms: ['Duty of care', 'Mandatory reporting', 'Safeguarding'],
      readingMinutes: 4,
    ),
    Topic(
      id: 'reporting-child-harm',
      category: TopicCategory.studentRights,
      title: 'How to Report Concerns Safely',
      summary: 'Knowing where and how to report harm can help protect you or a friend.',
      explanation:
          'Reports can be made to a trusted teacher, school counsellor, parent, '
          'child helpline or local child-protection authority. Keep a simple record '
          'of what happened, when and who was involved if it is safe to do so. '
          'You do not have to prove a concern before reporting it; professionals '
          'will assess the information and decide what action is needed.',
      keyPoints: [
        'Choose a trusted adult and speak up as soon as you can.',
        'Write down dates and facts while they are fresh.',
        'Save messages or images only if doing so is safe for you.',
        'If you are in immediate danger, call emergency services first.',
      ],
      exampleTitle: 'Example: Worried about a classmate',
      exampleBody:
          'A classmate confides that they are being hurt at home. Encouraging them '
          'to speak with a counsellor and informing a trusted adult can connect '
          'them with help without breaking their trust unnecessarily.',
      relatedTerms: ['Safeguarding', 'Mandatory reporting', 'Confidentiality'],
      readingMinutes: 4,
    ),
    Topic(
      id: 'child-labour-and-exploitation',
      category: TopicCategory.fundamentalRights,
      title: 'Protection from Exploitation and Child Labour',
      summary: 'Children should not be forced into harmful work, begging or dangerous activities.',
      explanation:
          'Child-protection and labour laws in many places restrict hazardous work '
          'by minors and prohibit trafficking, forced labour and exploitation. Light '
          'age-appropriate chores or genuine learning apprenticeships are different '
          'from work that endangers health, blocks education or involves coercion. '
          'If a child is being exploited, trusted adults or authorities can intervene.',
      keyPoints: [
        'Work that is hazardous, forced or stops education is a serious concern.',
        'Coercion, debt bondage and trafficking are never acceptable.',
        'Safe, voluntary learning opportunities differ from exploitation.',
        'Help is available through schools, helplines and local authorities.',
      ],
      exampleTitle: 'Example: Being pulled out of school for work',
      exampleBody:
          'A student is repeatedly kept out of class to work long hours in an '
          'unsafe workshop. A teacher or counsellor can help the family access '
          'support and ensure the child’s education and safety come first.',
      relatedTerms: ['Exploitation', 'Child labour', 'Duty of care'],
      readingMinutes: 4,
    ),
    Topic(
      id: 'women-safety-campus',
      category: TopicCategory.studentRights,
      title: 'Women’s Safety on Campus',
      summary: 'Everyone has the right to study and move around without gender-based intimidation or violence.',
      explanation:
          'Women and girls are entitled to the same safety, dignity and access to '
          'education as everyone else. Gender-based harassment, stalking, '
          'unwanted touching and threats are serious misconduct, not normal '
          ' behaviour. Schools and campuses are expected to provide safe spaces, '
          'clear reporting channels and prompt, fair responses to complaints.',
      keyPoints: [
        'Harassment includes unwanted comments, staring, messages and touching.',
        'Use campus safety services, trusted staff or helplines when needed.',
        'Complaints should be taken seriously and handled confidentially.',
        'Bystanders can help safely without putting themselves at risk.',
      ],
      exampleTitle: 'Example: Repeated unwanted attention',
      exampleBody:
          'A student is followed and repeatedly messaged after saying no. Keeping '
          'the messages and reporting the pattern to a trusted staff member helps '
          'the school act to protect the student.',
      relatedTerms: ['Gender-based violence', 'Harassment', 'Duty of care'],
      readingMinutes: 4,
    ),
    Topic(
      id: 'consent-and-boundaries',
      category: TopicCategory.studentRights,
      title: 'Consent, Boundaries and Respect',
      summary: 'Consent must be clear, voluntary and can be withdrawn at any time.',
      explanation:
          'Consent means a freely given, informed and specific yes. Silence, '
          'pressure, fear or being under the influence of alcohol or drugs is not '
          'consent. Consent to one thing does not imply consent to another, and '
          'anyone may change their mind. Respecting boundaries applies to '
          'friendships, photos, messages and physical contact alike.',
      keyPoints: [
        'Ask clearly and accept no without arguing or pressuring.',
        'Consent must be voluntary, informed and specific.',
        'You can withdraw consent at any moment.',
        'Sharing or forwarding private images without consent is a serious harm.',
      ],
      exampleTitle: 'Example: Sharing a private message',
      exampleBody:
          'A friend shows you a private message in confidence. Forwarding it to a '
          'group chat violates their trust and privacy; respect the boundary and '
          'do not share it.',
      relatedTerms: ['Consent', 'Privacy', 'Harassment'],
      readingMinutes: 4,
    ),
    Topic(
      id: 'reporting-harassment',
      category: TopicCategory.responsibilities,
      title: 'Reporting Harassment and Standing Up Safely',
      summary: 'Documenting and reporting misconduct helps protect yourself and others.',
      explanation:
          'If you experience or witness harassment, you can tell a trusted adult, '
          'use a school complaint mechanism or contact a helpline. Keeping dated '
          'notes and screenshots of messages can help an investigation. Look after '
          'your own safety first: do not confront an aggressive person alone, and '
          'support a friend by going with them to report.',
      keyPoints: [
        'Record what happened, when and who witnessed it.',
        'Save relevant messages where it is safe to do so.',
        'Report through trusted adults or official channels.',
        'Supporting a friend means listening and helping them seek help.',
      ],
      exampleTitle: 'Example: A pattern of threatening messages',
      exampleBody:
          'A student receives repeated threats from an unknown account. Saving '
          'the messages, blocking the account and reporting it to a teacher and '
          'the platform creates a clear record for action.',
      relatedTerms: ['Harassment', 'Evidence', 'Accountability'],
      readingMinutes: 4,
    ),
    Topic(
      id: 'safe-online-conduct',
      category: TopicCategory.legalConcepts,
      title: 'Safe Online Conduct and Digital Citizenship',
      summary: 'Your online actions have real-world consequences and should respect others.',
      explanation:
          'Being online does not remove laws or school rules. Posting insults, '
          'threats, private information or manipulated images can harm others and '
          'may lead to disciplinary or legal consequences. Pause before posting: '
          'check whether it is true, necessary and respectful, and remember that '
          'screenshots outlive disappearing messages.',
      keyPoints: [
        'Do not post someone else’s private details or images.',
        'Threats and harassment online are still harassment.',
        'Verify information before sharing it.',
        'Report abusive content and block harmful accounts.',
      ],
      exampleTitle: 'Example: A viral rumour',
      exampleBody:
          'A false rumour about a classmate spreads through a group chat. Sharing '
          'it, even "just for fun", deepens the harm; refusing to forward it and '
          'reporting the abuse helps stop it.',
      relatedTerms: ['Cyberbullying', 'Defamation', 'Digital citizenship'],
      readingMinutes: 4,
    ),
    Topic(
      id: 'phishing-and-scams',
      category: TopicCategory.legalConcepts,
      title: 'Phishing, Scams and Online Fraud',
      summary: 'Learn to spot fake messages and protect your accounts and money.',
      explanation:
          'Scammers impersonate schools, banks, delivery services or friends to '
          'trick you into revealing passwords, one-time codes or money. Warning '
          'signs include urgent threats, unusual sender addresses, links to '
          'lookalike websites and requests for OTPs or gift cards. Never share '
          'codes or passwords, and verify unexpected requests through a known '
          'official channel.',
      keyPoints: [
        'Never share passwords, OTPs or verification codes.',
        'Check sender addresses and links before tapping.',
        'Urgency and secrecy are common manipulation tactics.',
        'Report suspicious messages to the platform and a trusted adult.',
      ],
      exampleTitle: 'Example: A fake scholarship message',
      exampleBody:
          'A message promises a scholarship but asks for a "processing fee" and '
          'your bank OTP. Real scholarships do not ask for OTPs; verify with the '
          'school office and report the message.',
      relatedTerms: ['Fraud', 'Phishing', 'Personal data'],
      readingMinutes: 4,
    ),
    Topic(
      id: 'digital-footprint',
      category: TopicCategory.legalConcepts,
      title: 'Your Digital Footprint and Reputation',
      summary: 'What you post and share can follow you into further study and work.',
      explanation:
          'A digital footprint is the trail of posts, comments, photos and accounts '
          'linked to you. Even deleted items may have been screenshotted or copied. '
          'Review privacy settings, use strong unique passwords and think about '
          'how a future teacher, employer or examiner might view your public '
          'profile. You can also ask platforms to remove content that violates '
          'their rules or your rights.',
      keyPoints: [
        'Assume public posts are permanent and searchable.',
        'Review app permissions and privacy settings regularly.',
        'Use strong, unique passwords and two-step verification.',
        'Report and remove harmful or non-consensual content.',
      ],
      exampleTitle: 'Example: An old careless post',
      exampleBody:
          'A student finds an old insulting post resurfaced during a college '
          'application check. Deleting harmful content early and building a '
          'respectful online presence reduces future risk.',
      relatedTerms: ['Personal data', 'Reputation', 'Consent'],
      readingMinutes: 4,
    ),
    Topic(
      id: 'anti-ragging-basics',
      category: TopicCategory.studentRights,
      title: 'Anti-Ragging: What Counts as Ragging',
      summary: 'Ragging is harassment or intimidation of students, not harmless fun.',
      explanation:
          'Ragging includes any conduct that humiliates, intimidates, pressures or '
          'harms a student, whether physically, verbally, socially or online. '
          'Common examples are forced introductions, abusive nicknames, threats, '
          'confiscating belongings, isolating someone or coercing humiliating '
          'tasks. It can happen in classrooms, hostels, transport, trips or group '
          'chats, and consent is not a defence when conduct is degrading or coercive.',
      keyPoints: [
        'Humiliating, threatening or coercive initiation is misconduct.',
        'Online group chats and hostels are covered too.',
        'Peer pressure does not make forced participation acceptable.',
        'Many institutions and laws treat ragging as a serious offence.',
      ],
      exampleTitle: 'Example: A so-called welcome ritual',
      exampleBody:
          'Senior students force newcomers to perform embarrassing dares in a '
          'hostel and film it for a group chat. Even if called a tradition, it is '
          'harassment and should be reported.',
      relatedTerms: ['Harassment', 'Bullying', 'Institutional duty'],
      readingMinutes: 4,
    ),
    Topic(
      id: 'anti-ragging-reporting',
      category: TopicCategory.responsibilities,
      title: 'Reporting Ragging and Protecting Peers',
      summary: 'Speak up early and help keep campuses safe for everyone.',
      explanation:
          'Most institutions have an anti-ragging helpline, complaint committee or '
          'designated staff member. Reports can be made by the student affected or '
          'by a witness, and should be handled promptly and confidentially. Keeping '
          'dated notes, messages or witness details supports a fair inquiry. '
          'Bystanders play an important role: do not join in, check on the person '
          'targeted and help them reach a trusted adult.',
      keyPoints: [
        'Know your school or college anti-ragging contact points.',
        'Report incidents early, even if you are a witness.',
        'Save messages and note dates, places and witnesses safely.',
        'Do not retaliate or join in; seek adult or official help.',
      ],
      exampleTitle: 'Example: Witnessing intimidation in a hostel',
      exampleBody:
          'A student sees newcomers being cornered and threatened. Checking on '
          'them afterwards and encouraging a report to the warden or anti-ragging '
          'committee can stop the behaviour before it escalates.',
      relatedTerms: ['Bystander intervention', 'Accountability', 'Confidentiality'],
      readingMinutes: 4,
    ),
    Topic(
      id: 'anti-ragging-policy',
      category: TopicCategory.legalConcepts,
      title: 'Institutional Duties and Anti-Ragging Policies',
      summary: 'Schools and colleges are expected to prevent ragging and act on complaints.',
      explanation:
          'Education institutions generally have a duty to provide a safe '
          'environment, publish clear anti-ragging rules, display helpline contacts '
          'and inquire into complaints fairly. Consequences for those found '
          'responsible can include warnings, suspension, expulsion or referral to '
          'authorities depending on severity. Students can ask to see the policy '
          'and know how complaints are handled.',
      keyPoints: [
        'Policies and helpline numbers should be visible and accessible.',
        'Complaints deserve prompt, impartial investigation.',
        'Protecting the person reporting is part of a fair process.',
        'Students can ask for the written rules and appeal outcomes.',
      ],
      exampleTitle: 'Example: No visible complaint channel',
      exampleBody:
          'A college never posts its anti-ragging helpline. Students can ask the '
          'student council or administration to publish the contact details and '
          'complaint procedure so everyone knows where to turn.',
      relatedTerms: ['Duty of care', 'Due process', 'Institutional accountability'],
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
