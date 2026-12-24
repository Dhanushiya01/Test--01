import 'package:flutter/material.dart';

import '../models/student_right.dart';

class StudentRightsModule {
  static const List<StudentRight> all = [
    StudentRight(
      id: 'right-to-education',
      title: 'The Right to Education',
      shortTitle: 'Right to education',
      icon: Icons.menu_book_outlined,
      summary:
          'Free and compulsory elementary education for children aged 6 to 14, '
          'and a protected learning environment at every stage.',
      explanation:
          'The Constitution promises free and compulsory education to all '
          'children aged six to fourteen (Article 21A). The Right to Education '
          '(RTE) Act, 2009 turns this into specific duties for schools and '
          'authorities: no child in this age group may be charged fees that '
          'stop them from studying, and no child may be held back or expelled '
          'before completing elementary education. Schools must also make '
          'learning child-friendly, free of fear, trauma and anxiety, and let '
          'children express their views freely. For students above 14, including '
          'college students, the RTE Act does not itself guarantee free '
          'education; their protection comes from the right to life and dignity '
          '(Article 21), equality (Articles 14 and 15), and education-specific '
          'rules and regulations.',
      keyPoints: [
        'Article 21A covers children aged 6 to 14; the RTE Act defines '
            'elementary education as Classes 1 to 8.',
        'Section 3 of the RTE Act bars fees or charges that prevent a child '
            'from pursuing and completing elementary education.',
        'Section 16 prohibits holding a child back or expelling them during '
            'elementary education.',
        'Section 17 prohibits physical punishment and mental harassment, with '
            'disciplinary action under service rules.',
        'Section 29 asks for child-centred learning free of fear, trauma and '
            'anxiety, with space to express views.',
      ],
      exampleTitle: 'Example: Sent home until an extra fee is paid',
      exampleBody:
          'A Class 7 student is told to stay home until the family pays an '
          'unofficial "exam charge". For a child aged 6 to 14 in a recognised '
          'school, a charge that prevents completion of elementary education '
          'conflicts with Section 3(2) of the RTE Act, and keeping the child '
          'out conflicts with Section 16. The parent or child can make a '
          'written complaint to the local authority under Section 32, which '
          'must decide within three months after hearing both sides, and '
          'appeal to the State Commission for Protection of Child Rights.',
      rightsYouCanExpect: [
        'Admission and attendance in a neighbourhood school without fees that '
            'block elementary education (ages 6–14).',
        'Protection from being held back, expelled, or made to pass a board '
            'exam before completing elementary education.',
        'A learning environment free of physical punishment and mental '
            'harassment.',
        'Equal access for children with disability under Section 3(3) of the '
            'RTE Act.',
      ],
      responsibilities: [
        'Attend school regularly and take part in class activities.',
        'Treat classmates and teachers with respect and report barriers to '
            'learning instead of staying silent.',
        'Keep copies of school communication and fee receipts when raising a '
            'grievance.',
      ],
      provisions: [
        StudentRightProvision(
          label: 'Constitution, Article 21A',
          plainMeaning:
              'The State shall provide free and compulsory education to all '
              'children aged six to fourteen.',
          sourceIds: ['constitution'],
        ),
        StudentRightProvision(
          label: 'RTE Act, Section 3',
          plainMeaning:
              'Every child aged 6 to 14 has the right to free and compulsory '
              'education in a neighbourhood school; no fee or charge may '
              'prevent completion of elementary education.',
          sourceIds: ['rte'],
        ),
        StudentRightProvision(
          label: 'RTE Act, Sections 16, 17 and 29(2)(g)',
          plainMeaning:
              'No holding back or expulsion; no physical punishment or mental '
              'harassment; education should help the child be free of fear, '
              'trauma and anxiety and express views freely.',
          sourceIds: ['rte'],
        ),
      ],
      grievancePath: [
        'Raise the issue in writing with the class teacher or head of school.',
        'For RTE violations, complain in writing to the local authority '
            '(Section 32); it must decide within three months after a hearing.',
        'Appeal to the State Commission for Protection of Child Rights '
            '(Sections 31–32); NCPCR/SCPCR can inquire into child rights '
            'complaints under the CPCR Act, 2005.',
        'In higher education, use the institution Grievance Redressal '
            'Committee and Ombudsman under the UGC (Grievance Redressal) '
            'Regulations, 2012.',
      ],
      takeaways: [
        'Free and compulsory education is a constitutional promise for ages '
            '6 to 14, implemented through the RTE Act.',
        'Fees that block schooling, expulsion, and physical or mental '
            'harassment are not allowed in elementary education.',
        'Written complaints and official timelines make a grievance easier '
            'to pursue.',
      ],
      sourceIds: ['constitution', 'rte', 'cpcr', 'ugc-grievance'],
    ),
    StudentRight(
      id: 'equality-before-law',
      title: 'Equality Before Law',
      shortTitle: 'Equality',
      icon: Icons.balance_outlined,
      summary:
          'Every student must be treated with equal respect and protected by '
          'fair, consistent rules.',
      explanation:
          'Article 14 guarantees equality before the law and equal protection '
          'of the laws. In school life this means rules must be applied '
          'fairly, without arbitrary favouritism or punishment. Article 15(1) '
          'prohibits the State from discriminating against a citizen only on '
          'grounds of religion, race, caste, sex or place of birth. Articles '
          '15(3), 15(4) and 15(5) also allow special provisions for women, '
          'children and socially and educationally backward classes, including '
          'reservations in educational institutions; these are measures to '
          'advance equality, not a licence for private prejudice. For college '
          'students, UGC equity regulations require institutions to safeguard '
          'every student without prejudice to caste, creed, religion, language, '
          'ethnicity, gender or disability.',
      keyPoints: [
        'Article 14 protects against arbitrary and unequal treatment.',
        'Article 15(1) lists prohibited grounds: religion, race, caste, sex '
            'and place of birth.',
        'Special provisions for women, children and disadvantaged groups are '
            'expressly permitted by Article 15(3)–(5).',
        'UGC Equity Regulations, 2012 forbid unequal treatment in admissions, '
            'evaluation, fellowships, hostels and facilities.',
        'Fairness does not mean identical treatment for every need; it means '
            'no unfair exclusion or penalty.',
      ],
      exampleTitle: 'Example: Same mistake, different punishment',
      exampleBody:
          'Two students are late to the same lecture. One is warned, while the '
          'other is suspended after a teacher makes a remark about their '
          'community. Unequal enforcement of a rule raises an Article 14 '
          'concern, and a caste-based remark or differential treatment can be '
          'reported to the Anti-Discrimination Officer under the UGC Equity '
          'Regulations, 2012.',
      rightsYouCanExpect: [
        'Consistent application of published rules and disciplinary procedures.',
        'Admission, evaluation, scholarships and facilities without unfair '
            'distinction on prohibited grounds.',
        'A meaningful opportunity to be heard before a penalty is imposed.',
      ],
      responsibilities: [
        'Follow the same rules you expect others to follow.',
        'Do not use a position of seniority or popularity to deny someone '
            'equal treatment.',
        'Raise concerns through official channels with specific facts and '
            'dates.',
      ],
      provisions: [
        StudentRightProvision(
          label: 'Constitution, Articles 14 and 15',
          plainMeaning:
              'Equality before the law and equal protection; prohibition of '
              'discrimination on religion, race, caste, sex or place of birth, '
              'while permitting special provisions for women, children and '
              'disadvantaged groups.',
          sourceIds: ['constitution'],
        ),
        StudentRightProvision(
          label: 'UGC Equity Regulations, 2012, Regulation 3',
          plainMeaning:
              'Higher educational institutions must safeguard interests of '
              'students without prejudice to caste, creed, religion, language, '
              'ethnicity, gender and disability and eliminate discrimination '
              'and harassment.',
          sourceIds: ['ugc-equity'],
        ),
      ],
      grievancePath: [
        'Write to the Anti-Discrimination Officer (required in higher '
            'educational institutions under the UGC Equity Regulations, 2012).',
        'The institution must decide a discrimination complaint within a '
            'maximum of 60 days from receipt; an appeal lies to the Head of '
            'the institution within 90 days.',
        'Use the institutional Grievance Redressal Committee and, thereafter, '
            'the Ombudsman under the UGC (Grievance Redressal) Regulations, '
            '2012.',
        'For a fundamental rights violation, Article 32 (Supreme Court) and '
            'Article 226 (High Court) provide constitutional remedies.',
      ],
      takeaways: [
        'Equality means fair rules applied without arbitrary or biased '
            'distinction.',
        'Reservations and special protections for disadvantaged groups are '
            'constitutionally permitted.',
        'Colleges must have an Anti-Discrimination Officer and a published '
            'complaint procedure.',
      ],
      sourceIds: ['constitution', 'ugc-equity', 'ugc-grievance'],
    ),
    StudentRight(
      id: 'dignity-and-harassment',
      title: 'Dignity and Freedom from Harassment',
      shortTitle: 'Dignity',
      icon: Icons.spa_outlined,
      summary:
          'Every student has a right to life with dignity, safety and a '
          'campus free from sexual harassment and intimidation.',
      explanation:
          'Article 21 protects life and personal liberty, and the Supreme '
          'Court in Vishaka v. State of Rajasthan described the right to life '
          'as "life with dignity" and linked a safe environment to gender '
          'equality. Vishaka directed institutions to prevent sexual '
          'harassment, set up time-bound complaint mechanisms and committees, '
          'protect confidentiality and ensure victims and witnesses are not '
          'victimised. The UGC Regulations of 2015 apply these duties to '
          'higher educational institutions: they define sexual harassment, '
          'require an Internal Complaints Committee (ICC) with student '
          'members when students are involved, bar retaliation, and fix '
          'timelines for inquiry and action. Criminal conduct may also fall '
          'under the Bharatiya Nyaya Sanhita, 2023, including sexual '
          'harassment (Section 75), outraging modesty (Section 74) and '
          'criminal intimidation (Section 351).',
      keyPoints: [
        'The Supreme Court in Vishaka held that the right to life means life '
            'with dignity and directed binding workplace/institutional '
            'guidelines under Article 32.',
        'Unwelcome physical, verbal or non-verbal conduct of a sexual nature, '
            'sexual remarks, pornography or demands for sexual favours count '
            'as harassment under the UGC 2015 Regulations.',
        'The ICC must include at least half women and three student members '
            'when students are involved; senior administrators are excluded '
            'to protect autonomy.',
        'Inquiry must be completed within 90 days, with confidentiality and '
            'protection against victimisation or retaliation.',
        'BNS Sections 74, 75 and 351 address criminal abuse, sexual '
            'harassment and threats.',
      ],
      exampleTitle: 'Example: Unwelcome remarks and threats in a hostel',
      exampleBody:
          'A senior student repeatedly makes sexually coloured remarks to a '
          'first-year student, shows explicit material and threatens '
          'consequences if they complain. This may amount to sexual '
          'harassment under the UGC 2015 Regulations and Section 75 of the '
          'BNS, with threats potentially amounting to criminal intimidation '
          'under Section 351. The student can file a written complaint with '
          'the ICC within three months of the last incident (extendable by '
          'three months for good reason), seek assistance if unable to write '
          'it, and ask for attendance relaxation or transfer while the case '
          'is pending.',
      rightsYouCanExpect: [
        'A campus that prohibits harassment and displays the ICC contact '
            'details and complaint procedure.',
        'Confidential handling of your identity during inquiry, with no '
            'victimisation or retaliation for complaining or being a witness.',
        'Relief such as sanctioned leave, attendance relaxation or transfer '
            'during the complaint, and compensation when harassment is '
            'established.',
        'Assistance from the ICC if you choose to file a police complaint.',
      ],
      responsibilities: [
        'Respect personal boundaries, consent and privacy of classmates.',
        'Do not circulate private messages, images or rumours about others.',
        'If you witness harassment, support the person safely and report '
            'through proper channels rather than escalating the situation.',
      ],
      provisions: [
        StudentRightProvision(
          label: 'Constitution, Article 21 + Vishaka (1997)',
          plainMeaning:
              'Life with dignity and a safe environment; institutions have a '
              'duty to prevent sexual harassment and provide time-bound '
              'redressal with confidentiality and no victimisation.',
          sourceIds: ['constitution', 'vishaka'],
        ),
        StudentRightProvision(
          label: 'UGC (Prevention of Sexual Harassment) Regulations, 2015',
          plainMeaning:
              'Apply to all higher educational institutions; define sexual '
              'harassment, require an ICC, 90-day inquiry, confidentiality, '
              'relief and protection against retaliation.',
          sourceIds: ['ugc-she'],
        ),
        StudentRightProvision(
          label: 'Bharatiya Nyaya Sanhita, 2023, Sections 74, 75 and 351',
          plainMeaning:
              'Criminal provisions covering outraging modesty, sexual '
              'harassment and criminal intimidation.',
          sourceIds: ['bns'],
        ),
      ],
      grievancePath: [
        'Submit a written complaint to the Internal Complaints Committee '
            '(ICC) within three months of the incident or last incident; the '
            'ICC can extend this by up to three months for recorded reasons.',
        'The ICC sends a copy to the respondent within 7 days, completes '
            'inquiry within 90 days and submits its report within 10 days; '
            'the Executive Authority acts within 30 days unless appealed.',
        'Appeal to the Executive Authority within 30 days of the '
            'recommendations; approach the police for criminal offences.',
        'If fundamental rights are violated, seek writ remedies under '
            'Article 32 or Article 226.',
      ],
      takeaways: [
        'Dignity and a harassment-free campus are protected by constitutional '
            'law, Supreme Court directions and UGC regulations.',
        'Complaints are confidential, time-bound and protected against '
            'retaliation.',
        'Criminal behaviour can be reported to the police in addition to the '
            'institutional complaint.',
      ],
      sourceIds: ['constitution', 'vishaka', 'ugc-she', 'bns'],
    ),
    StudentRight(
      id: 'privacy-and-personal-data',
      title: 'Privacy and Personal Data',
      shortTitle: 'Privacy',
      icon: Icons.lock_outlined,
      summary:
          'Your personal information, messages and identity deserve privacy '
          'and careful handling online and at school.',
      explanation:
          'In Justice K. S. Puttaswamy v. Union of India (2017), a nine-judge '
          'Bench of the Supreme Court held that privacy is a constitutionally '
          'protected right intrinsic to Article 21, including informational '
          'privacy. For digital data, the Digital Personal Data Protection Act, '
          '2023 defines a "child" as anyone under 18 (Section 2(f)) and '
          'requires a Data Fiduciary to obtain verifiable consent of a parent '
          'or lawful guardian before processing a child\'s personal data '
          '(Section 9(1)). It also bars processing likely to cause detriment '
          'to a child\'s well-being (Section 9(2)) and bars tracking, '
          'behavioural monitoring and targeted advertising directed at '
          'children (Section 9(3)), subject to exemptions that may be '
          'prescribed (Section 9(4)). The POCSO Act, 2012 expressly recognises '
          'a child\'s right to privacy and confidentiality through judicial '
          'proceedings, and requires in-camera trials (Section 37).',
      keyPoints: [
        'Puttaswamy (2017) recognises privacy, including informational '
            'privacy, as part of Article 21.',
        'Under the DPDP Act, 2023 a child is a person under 18 years of age.',
        'Processing a child\'s digital personal data generally needs '
            'verifiable parental consent, with prescribed exceptions.',
        'Tracking, behavioural monitoring and targeted advertising directed '
            'at children are prohibited, subject to prescribed exemptions.',
        'POCSO protects child privacy and confidentiality in cases involving '
            'sexual offences, including in-camera trials.',
      ],
      exampleTitle: 'Example: A class list published with marks',
      exampleBody:
          'A school posts a photo of the class noticeboard online showing '
          'students\' full names, addresses and exam marks, or a study app '
          'asks a 15-year-old to upload phone contacts to join a group. '
          'Students and parents can ask the institution what data is needed, '
          'why it is collected and who can see it; under the DPDP Act, '
          'entities handling a child\'s data must obtain verifiable parental '
          'consent where required and avoid processing likely to harm the '
          'child\'s well-being.',
      rightsYouCanExpect: [
        'Privacy of your body, personal space, messages and identity.',
        'Careful, purpose-limited handling of your digital personal data, '
            'with parental/guardian consent where the DPDP Act requires it.',
        'Protection from tracking, behavioural monitoring and targeted '
            'advertising directed at children, subject to prescribed '
            'exemptions.',
        'Privacy and confidentiality throughout a POCSO judicial process and '
            'in-camera trials.',
      ],
      responsibilities: [
        'Do not share someone else\'s photos, marks, address or private '
            'messages without permission.',
        'Check app permissions and avoid giving unnecessary personal data.',
        'Use strong passwords and log out of shared devices.',
      ],
      provisions: [
        StudentRightProvision(
          label: 'Constitution, Article 21 + Puttaswamy (2017)',
          plainMeaning:
              'Right to privacy is an intrinsic part of the right to life and '
              'personal liberty, including informational privacy.',
          sourceIds: ['constitution', 'puttaswamy'],
        ),
        StudentRightProvision(
          label: 'DPDP Act, 2023, Sections 2(f) and 9',
          plainMeaning:
              'A child is under 18; verifiable parental consent before '
              'processing child data, no detrimental processing, and no '
              'tracking, behavioural monitoring or targeted advertising '
              'directed at children, subject to prescribed exemptions.',
          sourceIds: ['dpdp'],
        ),
        StudentRightProvision(
          label: 'POCSO Act, 2012 (preamble and Section 37)',
          plainMeaning:
              'The Act recognises the child\'s right to privacy and '
              'confidentiality at all stages of the judicial process and '
              'provides for in-camera trials.',
          sourceIds: ['pocso'],
        ),
      ],
      grievancePath: [
        'Ask the school, college or app provider in writing what personal '
            'data is collected, why, and how to correct or remove it.',
        'For a child\'s digital data, a parent or lawful guardian can raise '
            'a concern with the Data Fiduciary about consent or harmful '
            'processing.',
        'Use the institution\'s Grievance Redressal Committee / Ombudsman '
            '(UGC 2012) and, where a child\'s right is affected, approach '
            'NCPCR/SCPCR.',
        'For serious violations of fundamental rights, approach the High '
            'Court (Article 226) or Supreme Court (Article 32).',
      ],
      takeaways: [
        'Privacy is a fundamental right and applies to digital student data.',
        'Under the DPDP Act, children are persons under 18 and get special '
            'data protection duties.',
        'Respecting others\' privacy is as important as protecting your own.',
      ],
      sourceIds: ['constitution', 'puttaswamy', 'dpdp', 'pocso', 'ugc-grievance'],
    ),
    StudentRight(
      id: 'safety-and-anti-ragging',
      title: 'Safety, Bullying and Anti-Ragging',
      shortTitle: 'Safety',
      icon: Icons.shield_outlined,
      summary:
          'Schools and colleges must prevent ragging, bullying, physical '
          'punishment and violence against students.',
      explanation:
          'Article 21 protects life and personal liberty, and the Supreme '
          'Court in Vishaka emphasised the need for a safe environment where '
          'dignity is protected. In elementary schools, Section 17 of the RTE '
          'Act prohibits physical punishment and mental harassment. In higher '
          'education, the UGC Regulations on Curbing the Menace of Ragging '
          'in Higher Educational Institutions, 2009 prohibit ragging across '
          'campus, hostels, playgrounds, canteens and student transport. '
          'Ragging is defined broadly: teasing or rudeness, causing fear, '
          'shame or psychological harm, forcing a student to do something '
          'they would not normally do, disrupting studies, financial '
          'extortion, physical or sexual abuse, and derogatory spoken or '
          'online conduct. Where sexual offences involve a child under 18, '
          'the POCSO Act, 2012 applies; threats and assault may also be '
          'offences under the Bharatiya Nyaya Sanhita, 2023.',
      keyPoints: [
        'RTE Act Section 17 bans physical punishment and mental harassment '
            'in elementary education.',
        'UGC Anti-Ragging Regulations, 2009 cover conduct on campus, in '
            'hostels and in student transport, including online abuse.',
        'Forcing humiliating tasks, extortion, physical abuse and disrupting '
            'classes are all within the definition of ragging.',
        'Institutions must have Anti-Ragging Committees, Anti-Ragging Squads '
            'and publicised helpline numbers.',
        'POCSO (under-18 sexual offences) and BNS Sections 74, 75 and 351 '
            'may apply alongside institutional action.',
      ],
      exampleTitle: 'Example: A hostile welcome ritual',
      exampleBody:
          'Seniors corner a fresher in the hostel, make them perform '
          'humiliating errands, demand money for a "welcome party" and warn '
          'them not to tell staff. This falls within the UGC 2009 definition '
          'of ragging, and the threats may amount to criminal intimidation '
          'under BNS Section 351. The student can report to the Anti-Ragging '
          'Squad/Committee or helpline, seek protection, pursue the college '
          'Grievance Redressal Committee and Ombudsman, and contact the '
          'police where a criminal offence is involved.',
      rightsYouCanExpect: [
        'A campus and hostel environment where ragging and bullying are '
            'prohibited and actively monitored.',
        'Prompt, confidential reporting through an Anti-Ragging Committee, '
            'Squad or displayed helpline.',
        'Protection for complainants and witnesses, and action against '
            'students or staff found guilty, including suspension or '
            'expulsion under the regulations.',
        'Criminal law protection where conduct amounts to an offence under '
            'BNS or POCSO.',
      ],
      responsibilities: [
        'Never participate in, encourage or record ragging for entertainment.',
        'Report bullying safely rather than joining in or staying silent.',
        'Look out for a newcomer who is being targeted and help them reach '
            'an adult or official committee.',
      ],
      provisions: [
        StudentRightProvision(
          label: 'Constitution, Article 21 + Vishaka (1997)',
          plainMeaning:
              'Right to life and personal liberty includes safety and dignity '
              'in educational and working environments.',
          sourceIds: ['constitution', 'vishaka'],
        ),
        StudentRightProvision(
          label: 'RTE Act, Section 17',
          plainMeaning:
              'No child in elementary school may be subjected to physical '
              'punishment or mental harassment.',
          sourceIds: ['rte'],
        ),
        StudentRightProvision(
          label: 'UGC Anti-Ragging Regulations, 2009',
          plainMeaning:
              'Broad definition of ragging, prohibition across institution '
              'premises and transport, institutional duties, committees and '
              'punishment after due procedure.',
          sourceIds: ['ugc-ragging'],
        ),
        StudentRightProvision(
          label: 'POCSO Act, 2012 + BNS, 2023 (ss. 74, 75, 351)',
          plainMeaning:
              'Special child protection for sexual offences and criminal '
              'provisions for modesty, sexual harassment and intimidation.',
          sourceIds: ['pocso', 'bns'],
        ),
      ],
      grievancePath: [
        'Report immediately to the Anti-Ragging Squad, Anti-Ragging '
            'Committee, warden or the helpline displayed by the institution.',
        'For elementary school punishment or harassment, complain to the '
            'head of school and the local authority under RTE Section 32.',
        'Use the college Grievance Redressal Committee and appeal to the '
            'Ombudsman (decision normally within one month under UGC 2012).',
        'Contact the police for criminal threats, assault or sexual offences; '
            'children may also approach NCPCR/SCPCR.',
      ],
      takeaways: [
        'Ragging is not a harmless tradition; UGC regulations cover '
            'humiliation, extortion, disruption and abuse.',
        'Elementary schools cannot use physical punishment or mental '
            'harassment.',
        'Report early, keep evidence and use both institutional and legal '
            'remedies when needed.',
      ],
      sourceIds: ['constitution', 'vishaka', 'rte', 'ugc-ragging', 'ugc-grievance', 'pocso', 'bns', 'cpcr'],
    ),
    StudentRight(
      id: 'non-discrimination-and-inclusion',
      title: 'Non-Discrimination and Inclusion',
      shortTitle: 'Non-discrimination',
      icon: Icons.diversity_3_outlined,
      summary:
          'No student should be excluded, segregated or humiliated because '
          'of caste, religion, gender, disability, language or background.',
      explanation:
          'Article 15(1) prohibits discrimination on grounds only of religion, '
          'race, caste, sex or place of birth, while Article 15(4) and 15(5) '
          'permit special provisions for the advancement of socially and '
          'educationally backward classes, Scheduled Castes and Scheduled '
          'Tribes, including in admissions to private educational '
          'institutions (except minority institutions under Article 30(1)). '
          'The UGC (Promotion of Equity in Higher Educational Institutions) '
          'Regulations, 2012 define discrimination to include denying access '
          'to education, imposing conditions incompatible with human dignity, '
          'or maintaining separate systems on grounds of caste, creed, '
          'religion, language, ethnicity, gender or disability. They '
          'specifically prohibit announcing a student\'s caste or religion in '
          'class, labelling students as "reserved category", derogatory '
          'remarks about performance, separate seating in reading halls, '
          'segregation in hostels or messes, and bias in evaluation or '
          'fellowships. In elementary education, Section 3(3) of the RTE Act '
          'secures the same rights to children with disability.',
      keyPoints: [
        'Article 15(1) lists prohibited grounds; Article 15(3)–(5) permits '
            'affirmative measures for disadvantaged groups.',
        'UGC Equity Regulations, 2012 cover caste, creed, religion, language, '
            'ethnicity, gender and disability.',
        'Naming caste in class, separate seating, segregated hostels/mess, '
            'withholding fellowships and biased evaluation are listed as '
            'prohibited practices.',
        'Institutions must set up an Equal Opportunity Cell and an '
            'Anti-Discrimination Officer.',
        'RTE Act Section 3(3) protects children with disability in '
            'elementary education.',
      ],
      exampleTitle: 'Example: Segregation in a college hostel',
      exampleBody:
          'A college allots separate hostel rooms and reading-hall seats to '
          'students from a particular community, and a teacher announces '
          'their category in class while criticising their marks. These are '
          'specific forms of discrimination listed in Regulation 3(2) of the '
          'UGC Equity Regulations, 2012. A student or parent can complain in '
          'writing to the Anti-Discrimination Officer; the institution must '
          'decide within 60 days, with an appeal within 90 days to the Head '
          'of the institution.',
      rightsYouCanExpect: [
        'Equal access to admissions, classes, libraries, laboratories, '
            'hostels, messes, sports and scholarships.',
        'Freedom from caste- or community-based labelling, derogatory '
            'remarks and segregation.',
        'Fair evaluation and timely declaration of results without bias.',
        'An Equal Opportunity Cell and Anti-Discrimination Officer in higher '
            'educational institutions.',
      ],
      responsibilities: [
        'Reject stereotypes and do not exclude classmates on identity grounds.',
        'Use respectful language in person and online.',
        'Support peers who face discrimination by documenting facts and '
            'helping them reach official complaint channels.',
      ],
      provisions: [
        StudentRightProvision(
          label: 'Constitution, Article 15',
          plainMeaning:
              'Prohibits discrimination on listed grounds and permits special '
              'provisions for women, children and disadvantaged classes, '
              'including admissions to educational institutions.',
          sourceIds: ['constitution'],
        ),
        StudentRightProvision(
          label: 'UGC Equity Regulations, 2012, Regulations 2(b), 3 and 5',
          plainMeaning:
              'Defines discrimination and harassment, prohibits specific '
              'practices in admissions, evaluation, fellowships and campus '
              'facilities, and requires an Anti-Discrimination Officer and '
              'written complaint procedure.',
          sourceIds: ['ugc-equity'],
        ),
        StudentRightProvision(
          label: 'RTE Act, Section 3(3)',
          plainMeaning:
              'Children with disability have the same rights to pursue free '
              'and compulsory elementary education.',
          sourceIds: ['rte'],
        ),
      ],
      grievancePath: [
        'File a written complaint with the Anti-Discrimination Officer '
            '(student or parent may complain, whether the act occurred inside '
            'or outside the institution).',
        'The institution must decide the complaint within a maximum of 60 '
            'days; appeal to the Head of the institution within 90 days.',
        'Use the Grievance Redressal Committee and Ombudsman under the UGC '
            '(Grievance Redressal) Regulations, 2012.',
        'For constitutional violations, approach the High Court (Article 226) '
            'or Supreme Court (Article 32); children may also approach '
            'NCPCR/SCPCR.',
      ],
      takeaways: [
        'Non-discrimination covers both direct exclusion and humiliating or '
            'segregating conditions.',
        'Special provisions for disadvantaged groups are constitutionally '
            'allowed to promote real equality.',
        'Universities and colleges must publish their anti-discrimination '
            'measures and complaint procedure.',
      ],
      sourceIds: ['constitution', 'ugc-equity', 'ugc-grievance', 'rte', 'cpcr'],
    ),
    StudentRight(
      id: 'access-to-grievance-procedures',
      title: 'Access to Grievance Procedures',
      shortTitle: 'Grievance access',
      icon: Icons.feedback_outlined,
      summary:
          'Every student has a right to be heard through clear, time-bound '
          'complaint systems and, if needed, constitutional remedies.',
      explanation:
          'A right is meaningful only when there is a way to enforce it. For '
          'elementary education, Section 32 of the RTE Act allows any person '
          'with a grievance relating to a child\'s right to make a written '
          'complaint to the local authority, which must decide within three '
          'months after giving both sides a reasonable opportunity to be '
          'heard; an appeal lies to the State Commission for Protection of '
          'Child Rights. The NCPCR and SCPCR can inquire into child rights '
          'violations under the CPCR Act, 2005. In higher education, the UGC '
          '(Grievance Redressal) Regulations, 2012 require institutions to '
          'publish a grievance registry on notice boards, in the prospectus '
          'and on the website, provide a Grievance Redressal Committee '
          '(college committee decision within 10 days; appeal to the '
          'Ombudsman within 6 days), and have the Ombudsman dispose of '
          'applications within a month guided by natural justice. Separate '
          'specialised routes exist for sexual harassment (ICC, 90-day '
          'inquiry), discrimination (Anti-Discrimination Officer, 60 days) '
          'and ragging (Anti-Ragging Committee). Ultimately, Articles 32 and '
          '226 guarantee access to the Supreme Court and High Courts for '
          'enforcement of fundamental rights.',
      keyPoints: [
        'RTE Section 32: written complaint to local authority, decision '
            'within three months, appeal to SCPCR.',
        'UGC Grievance Redressal Regulations, 2012: published registry, '
            'Grievance Redressal Committee and Ombudsman (disposal within '
            'one month, natural justice).',
        'Specialised routes: ICC for sexual harassment, Anti-Discrimination '
            'Officer for bias, Anti-Ragging Committee for ragging.',
        'NCPCR/SCPCR can inquire into child rights complaints under the '
            'CPCR Act, 2005.',
        'Articles 32 and 226 provide writ remedies for fundamental rights.',
      ],
      exampleTitle: 'Example: A complaint that goes unanswered',
      exampleBody:
          'A student submits a written complaint about irregular exam '
          'evaluation and improper fee demands, but the department does not '
          'reply for months. The student can approach the institution\'s '
          'published grievance registry and Grievance Redressal Committee; '
          'a college committee communicates its decision within 10 days of '
          'receipt, with an appeal to the Ombudsman within 6 days, and the '
          'Ombudsman is expected to dispose of the matter within a month. '
          'For fundamental rights violations, the High Court or Supreme '
          'Court can be approached under Article 226 or 32.',
      rightsYouCanExpect: [
        'A visible, published complaint procedure and registry, not an '
            'informal or secret process.',
        'A reasonable opportunity to be heard and decisions guided by '
            'natural justice.',
        'Time-bound handling: three months under RTE Section 32, 60 days for '
            'UGC discrimination complaints, 90 days for UGC ICC inquiries, '
            'and about one month for the Ombudsman.',
        'Protection from retaliation for using a complaint mechanism in good '
            'faith.',
      ],
      responsibilities: [
        'Make complaints in writing with dates, names and supporting '
            'documents where possible.',
        'Follow the institution\'s stated channels and appeal timelines.',
        'Avoid false or malicious complaints; good-faith reporting is '
            'protected.',
      ],
      provisions: [
        StudentRightProvision(
          label: 'Constitution, Articles 32 and 226',
          plainMeaning:
              'Right to move the Supreme Court and High Courts for enforcement '
              'of fundamental rights through writs.',
          sourceIds: ['constitution'],
        ),
        StudentRightProvision(
          label: 'RTE Act, Sections 31 and 32 + CPCR Act, 2005, Section 13',
          plainMeaning:
              'NCPCR/SCPCR examine safeguards and inquire into child rights '
              'complaints; written grievance to local authority decided '
              'within three months with appeal to SCPCR.',
          sourceIds: ['rte', 'cpcr'],
        ),
        StudentRightProvision(
          label: 'UGC (Grievance Redressal) Regulations, 2012',
          plainMeaning:
              'Published registry, Grievance Redressal Committee, Ombudsman, '
              'natural justice and disposal within one month.',
          sourceIds: ['ugc-grievance'],
        ),
        StudentRightProvision(
          label: 'UGC Regulations, 2012 (Equity) and 2015 (Sexual Harassment)',
          plainMeaning:
              'Specialised time-bound routes: Anti-Discrimination Officer '
              '(60 days) and Internal Complaints Committee (90-day inquiry).',
          sourceIds: ['ugc-equity', 'ugc-she'],
        ),
      ],
      grievancePath: [
        'Start with the relevant institutional body: class teacher/head of '
            'school, Grievance Redressal Committee, ICC, Anti-Discrimination '
            'Officer or Anti-Ragging Committee.',
        'Use the appeal routes stated in the regulations: Ombudsman (UGC '
            '2012), Head of institution (UGC Equity 2012), Executive '
            'Authority (UGC 2015) or SCPCR (RTE Section 32).',
        'For child rights, approach NCPCR/SCPCR; for criminal conduct, '
            'approach the police.',
        'For fundamental rights violations, file a writ petition under '
            'Article 226 (High Court) or Article 32 (Supreme Court).',
      ],
      takeaways: [
        'Use written complaints so there is a record of dates and decisions.',
        'Different issues have different official routes and timelines.',
        'Constitutional remedies under Articles 32 and 226 back up '
            'institutional mechanisms.',
      ],
      sourceIds: ['constitution', 'rte', 'cpcr', 'ugc-grievance', 'ugc-equity', 'ugc-she', 'ugc-ragging'],
    ),
  ];

  static const Map<String, StudentRight> byId = {
    for (final right in all) right.id: right,
  };
}
