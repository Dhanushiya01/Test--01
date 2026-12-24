import 'package:flutter/material.dart';

import '../models/student_responsibility.dart';

class StudentResponsibilitiesModule {
  static const List<StudentResponsibility> all = [
    StudentResponsibility(
      id: 'discipline',
      title: 'Discipline and following campus rules',
      shortTitle: 'Discipline',
      icon: Icons.rule_outlined,
      summary:
          'Follow published campus rules and lawful instructions so that '
          'teaching, hostel life and shared spaces work for everyone.',
      simpleDefinition:
          'Discipline means behaving in an orderly way, respecting published '
          'rules, and accepting fair consequences when a rule is broken.',
      explanation:
          'Colleges and schools publish rules on classroom conduct, hostel '
          'hours, identity cards, laboratories, libraries and behaviour '
          'inside and outside campus. UGC (Grievance Redressal) Regulations, '
          '2012 require institutions to state instructions about maintaining '
          'student discipline, especially the prohibition of ragging, in '
          'their prospectus. For school students, Section 17 of the RTE Act '
          'bars physical punishment and mental harassment, so discipline '
          'cannot be enforced through hurt or humiliation. Institutional '
          'disciplinary action should follow published procedures and the '
          'principles of natural justice, and serious criminal conduct such '
          'as criminal intimidation is separately addressed by the Bharatiya '
          'Nyaya Sanhita, 2023.',
      keyPoints: [
        'Check the prospectus, student handbook and hostel rules for published expectations.',
        'UGC 2012 requires institutions to publish discipline instructions and anti-ragging rules.',
        'Discipline applies inside and outside campus where campus rules and safety are involved.',
        'Physical punishment and mental harassment are prohibited in elementary education under RTE Act Section 17.',
        'Fair process matters: grievance proceedings are to be guided by principles of natural justice.',
      ],
      exampleTitle: 'Example: A hostel curfew and a fair hearing',
      exampleBody:
          'A college hostel sets a published 10 p.m. entry rule for first-year '
          'students and warns that repeated breach leads to a written notice '
          'and a meeting before any penalty. Students who sign in late a few '
          'times for documented medical reasons can explain themselves '
          'instead of being punished automatically. By contrast, a warden '
          'who beats a student or locks them in a room for breaking curfew '
          'is using unlawful physical punishment and may also be depriving '
          'the student of personal liberty under Article 21.',
      practicalSteps: [
        'Read and save the prospectus, hostel manual and classroom code of conduct.',
        'Ask the class teacher, residence warden or student affairs office when a rule is unclear.',
        'Give written notice for unavoidable lateness or absence and keep proof.',
        'If disciplinary action seems unfair, use the institution Grievance Redressal Committee and appeal to the Ombudsman.',
      ],
      scopeAndLimits: [
        'Rules must be published and applied consistently; arbitrary or discriminatory enforcement can be challenged.',
        'Discipline cannot include physical punishment or mental harassment in elementary education (RTE Act Section 17).',
        'A student can disagree with a rule or decision through proper channels without being labelled undisciplined; institutions must not victimise complainants.',
      ],
      bases: [
        ResponsibilityBasis(
          label: 'UGC (Grievance Redressal) Regulations, 2012, Regulation 3(1)(j)',
          plainMeaning:
              'Prospectus must include instructions on maintaining student '
              'discipline within or outside campus and on prohibiting ragging.',
          sourceIds: ['ugc-grievance'],
        ),
        ResponsibilityBasis(
          label: 'RTE Act, Section 17',
          plainMeaning:
              'No child shall be subjected to physical punishment or mental harassment.',
          sourceIds: ['rte'],
        ),
        ResponsibilityBasis(
          label: 'UGC 2012, Regulation 7(6); BNS, Section 351',
          plainMeaning:
              'Grievance hearings follow principles of natural justice; '
              'criminal intimidation is a separate statutory offence.',
          sourceIds: ['ugc-grievance', 'bns'],
        ),
      ],
      whereToSeekHelp: [
        'Class teacher, faculty adviser or hostel warden for routine clarifications.',
        'Institution Grievance Redressal Committee; appeal to the University Ombudsman under UGC regulations.',
        'If physical abuse or unlawful detention occurs, approach parents or guardians, child rights bodies where applicable, or the police.',
      ],
      takeaways: [
        'Discipline is about published, fair rules, not blind obedience.',
        'Institutions must avoid physical punishment, mental harassment and arbitrary enforcement.',
        'Written records and official grievance channels protect both students and staff.',
      ],
      sourceIds: ['ugc-grievance', 'ugc-grievance-2023', 'rte', 'bns', 'constitution'],
    ),
    StudentResponsibility(
      id: 'respect-for-teachers-and-classroom',
      title: 'Respect for teachers, staff and the learning environment',
      shortTitle: 'Respect in class',
      icon: Icons.front_hand_outlined,
      summary:
          'Help keep classes and shared services orderly, listen to others, '
          'and raise disagreements calmly instead of disrupting learning.',
      simpleDefinition:
          'Respect in the classroom means treating teachers, support staff '
          'and fellow learners with courtesy and protecting everyone\'s '
          'chance to learn.',
      explanation:
          'A class works when people arrive ready to learn, avoid shouting '
          'over one another, follow lab and library instructions, and speak '
          'about disagreements without insult or intimidation. Section 29 of '
          'the RTE Act asks schools to create child-centred learning free of '
          'fear, trauma and anxiety where children can express views freely. '
          'That cuts both ways: students may ask questions and express '
          'opinions, while institutions and peers must not harass or '
          'victimise a student for doing so. UGC grievance regulations treat '
          'harassment and victimisation as grievance categories, and the UGC '
          'Sexual Harassment Regulations, 2015 require confidentiality and '
          'protection against victimisation in higher education.',
      keyPoints: [
        'Arrive prepared, listen when others speak, and follow classroom, lab and library instructions.',
        'Asking a question or politely disagreeing is part of learning, not disrespect.',
        'RTE Act Section 29 links learning with freedom from fear, trauma and anxiety and space to express views.',
        'Harassment and victimisation of students are recognised grievances under UGC regulations.',
        'Support staff such as cleaners, librarians, bus drivers and wardens deserve the same courtesy as teachers.',
      ],
      exampleTitle: 'Example: Questioning a grade without insulting anyone',
      exampleBody:
          'A student thinks a lab mark was recorded wrongly. They wait after '
          'class, show their notebook and ask the teacher to check the '
          'entry. That is respectful participation. Posting an abusive '
          'message naming the teacher on a class group, or pressuring '
          'classmates to boycott the class, crosses into harassment and '
          'disrupts other students\' learning. If the teacher refuses to '
          'review the record, the student can use the official grievance '
          'process instead of public abuse.',
      practicalSteps: [
        'Raise academic doubts after class or during office hours with specific evidence.',
        'Use "I" statements about the issue rather than personal attacks.',
        'Keep classroom, library and lab spaces usable for everyone: silence phones and clean shared equipment.',
        'Report harassment or victimisation through the designated committee or portal, not through rumour campaigns.',
      ],
      scopeAndLimits: [
        'Respect is a two-way duty: students may express views and challenge unfair treatment through proper channels.',
        'Institutions cannot use "respect" to silence legitimate complaints or punish students for protected expression within lawful limits.',
        'Citizens\' freedom of speech under Article 19(1)(a) is subject to reasonable restrictions under Article 19(2), including defamation and public order.',
      ],
      bases: [
        ResponsibilityBasis(
          label: 'RTE Act, Section 29(2)(g)',
          plainMeaning:
              'Education should help the child be free of fear, trauma and '
              'anxiety and express views freely.',
          sourceIds: ['rte'],
        ),
        ResponsibilityBasis(
          label: 'UGC (Grievance Redressal) Regulations, 2012, Regulation 2(f)(xv)–(xvi)',
          plainMeaning:
              'Includes harassment and victimisation of students among actionable grievances.',
          sourceIds: ['ugc-grievance'],
        ),
        ResponsibilityBasis(
          label: 'UGC Sexual Harassment Regulations, 2015',
          plainMeaning:
              'Requires confidentiality, protection against victimisation '
              'and a formal inquiry mechanism in higher education.',
          sourceIds: ['ugc-she'],
        ),
      ],
      whereToSeekHelp: [
        'Faculty adviser, head of department or class teacher for academic concerns.',
        'Institution Grievance Redressal Committee or Internal Complaints Committee where harassment is involved.',
        'Ombudsman under UGC regulations if the internal process does not resolve the issue.',
      ],
      takeaways: [
        'Courtesy and orderly conduct protect everyone\'s right to learn.',
        'Polite disagreement is legitimate; harassment and victimisation are not.',
        'Use official review and grievance routes when you believe an evaluation or treatment is unfair.',
      ],
      sourceIds: ['rte', 'ugc-grievance', 'ugc-she', 'constitution'],
    ),
    StudentResponsibility(
      id: 'academic-integrity',
      title: 'Academic integrity and honest work',
      shortTitle: 'Academic integrity',
      icon: Icons.edit_note_outlined,
      summary:
          'Submit your own work, credit sources, follow examination rules, '
          'and be honest about any AI or outside help you use.',
      simpleDefinition:
          'Academic integrity means intellectual honesty: your submitted '
          'work should genuinely be yours, with proper credit for ideas and '
          'words you take from others.',
      explanation:
          'The UGC (Promotion of Academic Integrity and Prevention of '
          'Plagiarism in Higher Educational Institutions) Regulations, 2018 '
          'define academic integrity as intellectual honesty in proposing, '
          'performing and reporting work that creates intellectual property, '
          'and define plagiarism as taking someone else\'s work or idea and '
          'passing it off as one\'s own. Importantly, the 2018 Regulations '
          'apply to scripts such as theses, dissertations and research '
          'papers for masters and research-level degrees, and expressly '
          'exclude routine assignments, term papers, project reports, course '
          'work, essays and answer scripts, which are governed by '
          'institutional rules instead. Using another student\'s login, '
          'sharing live exam answers, or impersonating a candidate can also '
          'raise offences under the Information Technology Act, 2000 such as '
          'identity theft (Section 66C) and cheating by personation (Section '
          '66D), apart from institutional unfair-means action.',
      keyPoints: [
        'UGC 2018 defines plagiarism as presenting someone else\'s work or idea as your own.',
        'Quote or paraphrase with attribution; common knowledge does not need citation.',
        'UGC 2018 covers masters and research-level scripts and excludes routine class assignments and answer scripts.',
        'Exam cheating and unfair means are handled under institutional examination ordinances; UGC 2023 grievance rules cover unfair evaluation.',
        'Using someone else\'s password or personating them online can attract IT Act Sections 66C and 66D.',
      ],
      exampleTitle: 'Example: A copied paragraph and an AI draft',
      exampleBody:
          'Riya pastes three paragraphs from a website into her project '
          'without quotation marks or a reference and signs her name. That '
          'is plagiarism because she presents another author\'s words as '
          'her own. In a second case, Arjun uses an AI tool to outline a '
          'lab report when the course handout bans AI drafts, then submits '
          'it as entirely his own writing. Even if no copyright is copied, '
          'this breaks the course\'s honesty rule. The honest approach is to '
          'write his own analysis, follow the stated AI policy and disclose '
          'any permitted assistance.',
      practicalSteps: [
        'Keep a simple source log: author or site, title, date and page or link for every source used.',
        'Use quotation marks for exact wording and cite paraphrased ideas.',
        'Ask the instructor before using AI tools, collaboration or reused material from an earlier course.',
        'Never share exam questions, answer keys, login IDs or OTPs during an assessment.',
      ],
      scopeAndLimits: [
        'Not every shared phrase is plagiarism: common knowledge and properly credited quotations are allowed.',
        'UGC 2018 does not directly govern school assignments or undergraduate answer scripts; check your institution\'s examination and academic-integrity rules.',
        'Allegations should be examined through the institution\'s Academic Integrity Panel or examination process, with a chance to be heard.',
      ],
      bases: [
        ResponsibilityBasis(
          label: 'UGC Academic Integrity Regulations, 2018, Regulations 2(a), 2(l), 2(o)',
          plainMeaning:
              'Defines academic integrity, plagiarism, and the scripts '
              '(masters and research level) covered, excluding routine '
              'assignments and answer scripts.',
          sourceIds: ['ugc-integrity-2018'],
        ),
        ResponsibilityBasis(
          label: 'UGC (Redressal of Grievances of Students) Regulations, 2023, Rule 3(1)(f)(xii)',
          plainMeaning:
              'Non-transparent or unfair practices in evaluating students are a grievance.',
          sourceIds: ['ugc-grievance-2023'],
        ),
        ResponsibilityBasis(
          label: 'Information Technology Act, 2000, Sections 66C and 66D',
          plainMeaning:
              'Fraudulent use of another person\'s password or electronic '
              'signature, and cheating by personation using a computer resource.',
          sourceIds: ['it-act'],
        ),
      ],
      whereToSeekHelp: [
        'Course instructor or librarian for citation guidance before submission.',
        'Departmental or Institutional Academic Integrity Panel where a plagiarism allegation is raised.',
        'Grievance Redressal Committee or Ombudsman if evaluation is non-transparent or unfair.',
      ],
      takeaways: [
        'Honest work means doing your own thinking and crediting borrowed ideas.',
        'Different rules apply to research scripts, class assignments and exams — check the exact policy.',
        'Digital credential misuse is not merely a classroom issue; it can be a statutory offence.',
      ],
      sourceIds: [
        'ugc-integrity-2018',
        'ugc-grievance-2023',
        'it-act',
        'ugc-grievance',
      ],
    ),
    StudentResponsibility(
      id: 'attendance',
      title: 'Regular attendance and punctuality',
      shortTitle: 'Attendance',
      icon: Icons.event_available_outlined,
      summary:
          'Attend classes, labs and exams on time, and communicate honestly '
          'when illness or an emergency makes attendance impossible.',
      simpleDefinition:
          'Attendance means being present and ready for scheduled learning, '
          'and telling the institution promptly when you cannot be there.',
      explanation:
          'Regular presence helps you follow lessons, complete practical '
          'work and stay connected with teachers and classmates. For '
          'children aged 6 to 14, the RTE Act prohibits expulsion and '
          'holding back during elementary education, which protects a '
          'child\'s place in school even when learning is disrupted. In '
          'higher education, minimum attendance percentages, leave '
          'application rules and exam eligibility are set by the '
          'university, college or State rules, not by a single national '
          'percentage in the official sources listed here. Institutions are '
          'also expected to provide student amenities and follow their '
          'published calendar under UGC grievance regulations. Genuine '
          'illness, disability-related needs or family emergencies should '
          'be communicated with evidence where required instead of being '
          'treated automatically as indiscipline.',
      keyPoints: [
        'Arrive on time for lectures, tutorials, labs, library sessions and examinations.',
        'RTE Act Section 16 bars holding a child back or expelling them during elementary education.',
        'College attendance requirements and eligibility come from institutional, university or State rules.',
        'Report unavoidable absence promptly and ask how to catch up on missed work.',
        'UGC 2023 lists delay in examinations or non-transparent evaluation as student grievances.',
      ],
      exampleTitle: 'Example: Fever on the day of a lab viva',
      exampleBody:
          'Meera wakes up with a fever before a practical viva. She messages '
          'the lab instructor before the session, submits a medical note '
          'later as required by the college leave rule, and requests a '
          'make-up slot under the published policy. That is responsible '
          'attendance even though she was physically absent. A student who '
          'skips classes repeatedly without informing anyone and then '
          'demands exam eligibility outside the published rule is asking '
          'for an exception the institution is not obliged to grant.',
      practicalSteps: [
        'Check the published attendance, leave and exam-eligibility rules at the start of each term.',
        'Track your own attendance and act before you fall below the notified threshold.',
        'Inform the teacher in advance when possible and follow the documented leave process.',
        'Ask for notes, recorded sessions or a catch-up plan after an approved absence.',
      ],
      scopeAndLimits: [
        'There is no single constitutional or UGC percentage guaranteeing attendance eligibility for every college course; check the applicable institutional rule.',
        'Illness, disability and genuine emergencies are not automatically misconduct, but documentation and timely communication are usually required.',
        'In elementary education, RTE Act Section 16 protects children from expulsion and being held back.',
      ],
      bases: [
        ResponsibilityBasis(
          label: 'RTE Act, Sections 3 and 16',
          plainMeaning:
              'Every child aged 6 to 14 has the right to free and compulsory '
              'education in a neighbourhood school and cannot be held back '
              'or expelled during elementary education.',
          sourceIds: ['rte'],
        ),
        ResponsibilityBasis(
          label: 'UGC (Redressal of Grievances of Students) Regulations, 2023, Rule 3(1)(f)(x), (xi), (xv)',
          plainMeaning:
              'Covers delays in exams or results, failure to provide '
              'promised amenities, and denial of quality education.',
          sourceIds: ['ugc-grievance-2023'],
        ),
        ResponsibilityBasis(
          label: 'Constitution, Article 21',
          plainMeaning:
              'Protects life and personal liberty; fair institutional '
              'processes and humane treatment matter when enforcing rules.',
          sourceIds: ['constitution'],
        ),
      ],
      whereToSeekHelp: [
        'Class teacher, course coordinator or academic adviser for leave and catch-up options.',
        'Student affairs office or Grievance Redressal Committee if an attendance penalty ignores the published rule.',
        'Disability support or equal-opportunity office where an accommodation is needed.',
      ],
      takeaways: [
        'Showing up consistently and communicating honestly are core student duties.',
        'Exact college attendance thresholds come from institutional rules, not one universal national figure.',
        'Elementary-school children are protected from expulsion and being held back under the RTE Act.',
      ],
      sourceIds: ['rte', 'ugc-grievance-2023', 'constitution'],
    ),
    StudentResponsibility(
      id: 'campus-safety',
      title: 'Campus safety and freedom from ragging',
      shortTitle: 'Campus safety',
      icon: Icons.shield_outlined,
      summary:
          'Never ragging, bully, threaten or endanger anyone; follow safety '
          'rules and report hazards or harm promptly.',
      simpleDefinition:
          'Campus safety means keeping classrooms, hostels, labs, transport '
          'and online student spaces free from ragging, violence and '
          'preventable danger.',
      explanation:
          'UGC Regulations on Curbing the Menace of Ragging in Higher '
          'Educational Institutions, 2009 define ragging and require '
          'Anti-Ragging Committees and Squads, with sanctions that can '
          'include suspension from classes, hostel suspension, withholding '
          'results, cancellation of admission and expulsion. Students also '
          'have duties in laboratories, hostels, sports fields and campus '
          'transport: follow safety instructions, do not bring weapons or '
          'hazardous substances, and report broken equipment, fires or '
          'unsafe behaviour. Criminal conduct such as outraging modesty '
          '(BNS Section 74), sexual harassment (BNS Section 75) and '
          'criminal intimidation (BNS Section 351) is handled by law '
          'separately from institutional discipline. For children, POCSO '
          'adds specific protections and confidentiality.',
      keyPoints: [
        'Ragging is prohibited in higher education; UGC 2009 requires Anti-Ragging Committees and prescribes penalties.',
        'Do not haze, intimidate, confine, assault or humiliate junior students in any form.',
        'Follow lab, hostel, fire and transport safety instructions and report hazards.',
        'BNS Sections 74, 75 and 351 and the POCSO Act address serious offences separately from campus rules.',
        'Reporting a safety concern in good faith is encouraged; UGC 2012 also provides for action against false or frivolous complaints.',
      ],
      exampleTitle: 'Example: "Just a welcome ritual" in a hostel',
      exampleBody:
          'Senior students tell first-years to kneel in the corridor and '
          'shout personal details before they can enter the mess, calling it '
          'a tradition. That is ragging, not a harmless welcome. A junior '
          'student can contact the Anti-Ragging Squad or helpline, submit a '
          'written complaint and request hostel protection. Institutions '
          'are expected to act under the UGC 2009 Regulations, and if '
          'physical intimidation or assault occurred, criminal law may also '
          'apply.',
      practicalSteps: [
        'Never take part in, record or circulate ragging videos; bystanders can also be charged under institutional rules.',
        'Save anti-ragging helpline, warden, campus security and committee contacts in your phone.',
        'Report unsafe equipment, fires, leaks or unsecured premises immediately.',
        'In an emergency, prioritise safety and call emergency services or campus security first, then document what happened.',
      ],
      scopeAndLimits: [
        'Ordinary disagreement or mutual sports competition is not ragging unless it involves harassment, humiliation, intimidation or harm.',
        'Safety rules bind students, but institutions also carry legal and regulatory duties to provide a safe environment and functioning redressal bodies.',
        'Complaints should be made in good faith; UGC 2012 Regulation 7(14) allows action against false or frivolous complaints.',
      ],
      bases: [
        ResponsibilityBasis(
          label: 'UGC Anti-Ragging Regulations, 2009, Regulation 9',
          plainMeaning:
              'Requires institutional action against students found guilty '
              'of ragging, including suspension, withholding results, '
              'hostel suspension, cancellation of admission and expulsion.',
          sourceIds: ['ugc-ragging'],
        ),
        ResponsibilityBasis(
          label: 'BNS, Sections 74, 75 and 351; POCSO Act',
          plainMeaning:
              'Address outraging modesty, sexual harassment, criminal '
              'intimidation, and child sexual offences with confidentiality.',
          sourceIds: ['bns', 'pocso'],
        ),
        ResponsibilityBasis(
          label: 'RTE Act, Section 17',
          plainMeaning:
              'Prohibits physical punishment and mental harassment of children in school.',
          sourceIds: ['rte'],
        ),
      ],
      whereToSeekHelp: [
        'Anti-Ragging Committee or Squad, warden, or campus security.',
        'Institution Grievance Redressal Committee, Internal Complaints Committee, or State Commission for Protection of Child Rights for children.',
        'Police or emergency services for immediate danger or a criminal offence.',
      ],
      takeaways: [
        'Ragging is never a tradition or rite of passage; it is prohibited and punishable.',
        'Safety is shared: follow rules and report hazards or harm early.',
        'Serious incidents can trigger both institutional action and criminal law.',
      ],
      sourceIds: ['ugc-ragging', 'bns', 'pocso', 'rte', 'ugc-grievance'],
    ),
    StudentResponsibility(
      id: 'respect-for-others',
      title: 'Respect for peers, diversity and dignity',
      shortTitle: 'Respect for others',
      icon: Icons.diversity_3_outlined,
      summary:
          'Treat classmates equally, reject discrimination and slurs, '
          'respect privacy and consent, and make room for different '
          'backgrounds and abilities.',
      simpleDefinition:
          'Respect for others means recognising every student\'s equal '
          'dignity and avoiding conduct that humiliates, excludes or targets '
          'someone because of who they are.',
      explanation:
          'Constitutional guarantees of equality (Articles 14 and 15) and '
          'life with dignity (Article 21) shape how students should treat '
          'one another, while specific campus rules translate that into '
          'day-to-day conduct. The UGC (Promotion of Equity in Higher '
          'Educational Institutions) Regulations, 2012 define prohibited '
          'discrimination and require an Anti-Discrimination Officer; the '
          'UGC Sexual Harassment Regulations, 2015 require confidentiality '
          'and bar victimisation. Respect covers caste, religion, gender, '
          'sexual orientation, disability, language, region, appearance and '
          'economic background, as well as consent and privacy in personal '
          'matters. It does not mean everyone must agree: students may '
          'debate ideas firmly, but disagreement must not become '
          'discrimination, harassment, outing or threats.',
      keyPoints: [
        'Equal dignity applies to every student regardless of caste, religion, sex, disability, language or background.',
        'UGC Equity Regulations, 2012 address prohibited discrimination and provide an Anti-Discrimination Officer.',
        'UGC 2015 Sexual Harassment Regulations require confidentiality and protection against victimisation.',
        'Respect includes consent before sharing someone\'s photo, marks, address or personal story.',
        'Firm disagreement on ideas is allowed; targeted harassment is not.',
      ],
      exampleTitle: 'Example: A group chat "joke" about caste',
      exampleBody:
          'A class group chat circulates a meme mocking students from a '
          'particular caste, and one student says it is just a joke. For '
          'the targeted classmates it creates a hostile environment and '
          'falls within prohibited discrimination on caste grounds. A '
          'responsible bystander does not forward it: they object, support '
          'the affected student, and report it to the Anti-Discrimination '
          'Officer or Grievance Redressal Committee. The same care applies '
          'to sharing a classmate\'s private medical information or photos '
          'without permission.',
      practicalSteps: [
        'Use people\'s chosen names and pronouns; avoid slurs, stereotypes and public "rankings" of communities.',
        'Ask before posting or forwarding anyone\'s image, marks, identity details or private conversation.',
        'Make study groups, labs and events accessible: consider ramps, captions, seating and clear language.',
        'If you witness discrimination, do not amplify it; support the affected person and use official reporting channels.',
      ],
      scopeAndLimits: [
        'Respect for others does not ban honest academic or ideological debate; citizens also have Article 19(1)(a) speech subject to reasonable restrictions under Article 19(2).',
        'Private conduct is not governed only by Fundamental Rights; ordinary laws, UGC regulations and institutional codes also apply.',
        'Institutions must respond to complaints of discrimination and harassment, and cannot victimise those who report in good faith.',
      ],
      bases: [
        ResponsibilityBasis(
          label: 'Constitution, Articles 14, 15 and 21',
          plainMeaning:
              'Equality before law, non-discrimination on specified grounds, '
              'and protection of life and personal liberty with dignity.',
          sourceIds: ['constitution', 'adr-2024', 'maneka-gandhi'],
        ),
        ResponsibilityBasis(
          label: 'UGC Equity Regulations, 2012; UGC Sexual Harassment Regulations, 2015',
          plainMeaning:
              'Prohibit discrimination and sexual harassment and require '
              'designated officers, confidentiality and no victimisation.',
          sourceIds: ['ugc-equity', 'ugc-she'],
        ),
        ResponsibilityBasis(
          label: 'DPDP Act, Section 9; BNS, Section 75',
          plainMeaning:
              'Child data duties and protections against sexual harassment.',
          sourceIds: ['dpdp', 'bns'],
        ),
      ],
      whereToSeekHelp: [
        'Anti-Discrimination Officer, Internal Complaints Committee or Grievance Redressal Committee.',
        'Student support or counselling services and trusted faculty advisers.',
        'Ombudsman under UGC regulations; NCPCR/SCPCR for children where applicable.',
      ],
      takeaways: [
        'Equal dignity is a daily practice in how students speak, share and include others.',
        'Consent and privacy matter as much as politeness.',
        'Debate is allowed; targeted discrimination and harassment are not.',
      ],
      sourceIds: [
        'constitution',
        'ugc-equity',
        'ugc-she',
        'dpdp',
        'bns',
        'adr-2024',
        'maneka-gandhi',
      ],
    ),
    StudentResponsibility(
      id: 'responsible-use-of-technology',
      title: 'Responsible use of technology and personal data',
      shortTitle: 'Responsible technology',
      icon: Icons.devices_outlined,
      summary:
          'Protect passwords and data, do not impersonate or cyberbully, '
          'respect consent and copyright, and use AI tools honestly.',
      simpleDefinition:
          'Responsible technology use means treating devices, accounts and '
          'other people\'s personal information with care and following '
          'honesty and safety rules online.',
      explanation:
          'Student life runs on phones, laptops, learning portals and group '
          'chats. Under the Digital Personal Data Protection Act, 2023, a '
          'child is a person under 18 (Section 2(f)), and Section 9 sets '
          'duties for verifiable parental consent and processing of a '
          'child\'s data in a manner that is not detrimental to the '
          'child\'s well-being and without tracking or behavioural '
          'monitoring. The Information Technology Act, 2000 makes identity '
          'theft (Section 66C) and cheating by personation using a computer '
          'resource (Section 66D) punishable offences. Sharing private '
          'photos, marks or addresses, circulating leaked exam papers, '
          'posting threats or using someone\'s login can therefore have '
          'institutional, civil or criminal consequences. Free speech for '
          'citizens under Article 19(1)(a) continues to apply online, '
          'subject to reasonable restrictions such as defamation, public '
          'order and incitement to an offence under Article 19(2).',
      keyPoints: [
        'Never share passwords, OTPs, exam portal logins or answer keys.',
        'DPDP Act Section 2(f) defines a child as under 18; Section 9 sets child-data duties.',
        'IT Act Sections 66C and 66D address identity theft and impersonation using computer resources.',
        'Ask consent before posting or forwarding someone\'s photo, marks, address or private chat.',
        'Follow course rules on AI, cite digital sources, and do not share pirated or leaked material.',
      ],
      exampleTitle: 'Example: A forwarded screenshot and a borrowed login',
      exampleBody:
          'A student forwards a screenshot of a classmate\'s exam marks and '
          'home address to a group chat as a joke, and another student '
          'borrows a friend\'s portal login to submit a late assignment. '
          'The first act violates the classmate\'s privacy and can amount '
          'to harassment; the second is unauthorised use of another '
          'person\'s unique identification feature and can fall under IT '
          'Act Section 66C as well as institutional unfair-means rules. '
          'The responsible choice is to keep marks private and submit work '
          'through your own account, asking for a leave or extension if '
          'needed.',
      practicalSteps: [
        'Use unique passwords, enable two-factor authentication, and log out of shared devices.',
        'Check app permissions and avoid uploading personal documents to unverified sites or AI tools.',
        'Pause before forwarding: verify the source and confirm consent if a person is identifiable.',
        'Report phishing, account takeover, cyberbullying or leaked exam material to the institution and, where appropriate, cybercrime authorities.',
      ],
      scopeAndLimits: [
        'Not every careless post is a crime; many issues are handled through institutional rules or civil remedies, while serious threats, impersonation or harassment may invoke criminal law.',
        'Citizens\' online expression is protected by Article 19(1)(a) but subject to reasonable restrictions under Article 19(2).',
        'DPDP Act duties apply to data fiduciaries processing personal data; students should still practise privacy and consent in their own sharing.',
      ],
      bases: [
        ResponsibilityBasis(
          label: 'DPDP Act, Sections 2(f) and 9',
          plainMeaning:
              'Defines a child as under 18 and requires verifiable parental '
              'consent and child-safe data processing without tracking or '
              'behavioural monitoring.',
          sourceIds: ['dpdp'],
        ),
        ResponsibilityBasis(
          label: 'Information Technology Act, 2000, Sections 66C and 66D',
          plainMeaning:
              'Punishes fraudulent use of another person\'s electronic '
              'signature, password or unique identification feature, and '
              'cheating by personation through a computer resource.',
          sourceIds: ['it-act'],
        ),
        ResponsibilityBasis(
          label: 'Constitution, Article 19(1)(a) and 19(2); BNS, Sections 75 and 351',
          plainMeaning:
              'Online speech is subject to reasonable restrictions, and '
              'sexual harassment or criminal intimidation remain punishable.',
          sourceIds: ['constitution', 'bns'],
        ),
      ],
      whereToSeekHelp: [
        'Institution IT helpdesk, Grievance Redressal Committee or Internal Complaints Committee.',
        'Cybercrime reporting portal or local police for identity theft, threats or impersonation.',
        'Parent or guardian and child rights bodies where a minor\'s data or safety is affected.',
      ],
      takeaways: [
        'Your digital footprint and others\' privacy deserve the same care as physical campus conduct.',
        'Borrowing a login or forwarding private marks is not a harmless shortcut.',
        'Online expression is real expression: free for citizens, but subject to lawful limits.',
      ],
      sourceIds: ['dpdp', 'it-act', 'constitution', 'bns', 'ugc-grievance-2023'],
    ),
  ];
}
