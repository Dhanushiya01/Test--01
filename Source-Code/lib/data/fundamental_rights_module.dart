import 'package:flutter/material.dart';

import '../models/fundamental_right.dart';

class FundamentalRightsModule {
  static const List<FundamentalRight> all = [
    FundamentalRight(
      id: 'article-14',
      article: '14',
      title: 'Equality before law and equal protection of laws',
      shortTitle: 'Art. 14 — Equality',
      group: 'Right to Equality',
      icon: Icons.balance_outlined,
      summary:
          'The State must not deny any person equality before the law or equal '
          'protection of the laws, and must not act arbitrarily.',
      simpleDefinition:
          'Equality before the law means nobody is above the law. Equal '
          'protection of the laws means people in similar situations should be '
          'governed by fair and consistent rules.',
      explanation:
          'Article 14 has two parts. "Equality before the law" is a formal '
          'guarantee against special privileges. "Equal protection of the '
          'laws" looks at whether the law actually protects similarly placed '
          'people in a fair way. It binds the State, including authorities '
          'under Article 12, and reaches both laws and executive action. '
          'Article 14 does not require identical treatment in every situation: '
          'the Supreme Court allows reasonable classification, meaning the '
          'groups must be distinguished by an intelligible differentia with a '
          'rational nexus to the object of the law. Arbitrary or capricious '
          'State action is also struck down under Article 14. Special '
          'provisions for women, children and disadvantaged groups permitted '
          'by Articles 15 and 16 are consistent with this guarantee because '
          'formal sameness can leave real inequality untouched.',
      appliesTo: 'Any person, citizen or non-citizen, within the territory of India.',
      againstWhom:
          'The State as defined in Article 12: the Union and State '
          'Governments, Parliaments and Legislatures, and local or other '
          'authorities under the control of the Government of India.',
      keyPoints: [
        'Two guarantees: equality before the law and equal protection of the laws.',
        'Covers any person, but restrains State action rather than purely private conduct.',
        'Reasonable classification is allowed if it has an intelligible differentia and a rational nexus to the law\'s object.',
        'Manifest arbitrariness in State action can violate Article 14.',
        'Affirmative special provisions under Articles 15(3)–(5) and 16(4) are constitutionally permitted.',
      ],
      exampleTitle: 'Example: One library rule for two similar students',
      exampleBody:
          'A State college library says students from one neighbourhood may '
          'not enter, while otherwise similar students from another '
          'neighbourhood may. That distinction has no clear connection to any '
          'legitimate library objective and can be challenged under Article 14. '
          'By contrast, a rule allowing only students who finished a lab '
          'safety course to use a chemistry lab rests on a real safety '
          'objective and is generally a reasonable classification.',
      limitsAndExceptions: [
        'Not a promise of identical treatment in all cases; reasonable classification is permitted.',
        'Special provisions for women, children, socially and educationally backward classes, SCs and STs are expressly allowed.',
        'Article 14 mainly controls State action; purely private conduct is addressed by ordinary laws and provisions such as Article 15(2).',
      ],
      citations: [
        FundamentalRightCitation(
          label: 'Constitution, Article 14',
          plainMeaning:
              'The State shall not deny to any person equality before the law '
              'or the equal protection of the laws within the territory of India.',
          sourceIds: ['constitution'],
        ),
        FundamentalRightCitation(
          label: 'Constitution, Article 12',
          plainMeaning:
              'Defines "the State" for Part III, including local or other '
              'authorities under the control of the Government of India.',
          sourceIds: ['constitution'],
        ),
        FundamentalRightCitation(
          label: 'Association for Democratic Reforms v. Union of India (2024)',
          plainMeaning:
              'Explains the reasonable classification test (intelligible '
              'differentia and rational nexus), non-arbitrariness and '
              'substantive equality under Article 14.',
          sourceIds: ['adr-2024'],
        ),
      ],
      takeaways: [
        'Article 14 protects both formal equality and fair treatment by the State.',
        'Different rules are not automatically unconstitutional; the test is whether the classification is reasonable and non-arbitrary.',
        'It applies to any person, but the duty is on the State and its authorities.',
      ],
      sourceIds: ['constitution', 'adr-2024'],
    ),
    FundamentalRight(
      id: 'article-15',
      article: '15',
      title: 'Prohibition of discrimination on specified grounds',
      shortTitle: 'Art. 15 — Non-discrimination',
      group: 'Right to Equality',
      icon: Icons.block_outlined,
      summary:
          'The State cannot discriminate against citizens only on religion, '
          'race, caste, sex or place of birth; barriers in specified public '
          'places are barred even for private operators.',
      simpleDefinition:
          'Article 15(1) bars the State from treating a citizen worse solely '
          'because of religion, race, caste, sex or place of birth. Article '
          '15(2) bars those same grounds from blocking access to specified '
          'shops, public eateries, entertainment venues and public resorts.',
      explanation:
          'There are two different reaches in Article 15. Clause (1) protects '
          'citizens against the State and uses the words "on grounds only of" '
          'the listed grounds, so not every distinction is prohibited. Clause '
          '(2) goes further horizontally: no citizen may be subjected to a '
          'disability, liability, restriction or condition in access to shops, '
          'public restaurants, hotels and places of public entertainment, or '
          'in using wells, tanks, bathing ghats, roads and places of public '
          'resort maintained wholly or partly out of State funds or dedicated '
          'to the general public, even if the operator is private. Clauses (3) '
          'to (5) create express exceptions allowing special provision for '
          'women and children and for the advancement of socially and '
          'educationally backward classes, Scheduled Castes and Scheduled '
          'Tribes, including admission to private unaided educational '
          'institutions other than Article 30(1) minority institutions. '
          'Grounds not listed here, such as disability, may be protected by '
          'other constitutional provisions or statutes.',
      appliesTo:
          'Citizens. Clause (1) protects against State discrimination; clause '
          '(2) protects citizens against discrimination in the listed public '
          'places, including those run by private persons.',
      againstWhom:
          'Clause (1): the State. Clause (2): any person or authority '
          'maintaining a covered shop, restaurant, hotel, place of public '
          'entertainment, or publicly funded or dedicated public resort.',
      keyPoints: [
        'Clause (1) lists five grounds: religion, race, caste, sex and place of birth, and uses the words "on grounds only of".',
        'Clause (2) reaches private operators of specified public places and public resorts.',
        'Clause (3) allows special provisions for women and children.',
        'Clause (4) allows special provision for socially and educationally backward classes, SCs and STs.',
        'Clause (5) extends that special provision to admissions in educational institutions, including private unaided ones except Article 30(1) minority institutions.',
      ],
      exampleTitle: 'Example: A hotel refuses entry, and a girls scholarship',
      exampleBody:
          'A hotel open to the general public refuses to serve a student '
          'because of the student\'s caste. Article 15(2)(a) forbids that '
          'disability even though the hotel is privately owned. At the same '
          'time, a State scholarship open only to girls is not a violation: '
          'Article 15(3) expressly permits special provisions for women and '
          'children.',
      limitsAndExceptions: [
        'Clause (1) applies only to citizens and only to discrimination on grounds "only of" the five listed grounds.',
        'Clauses (3), (4) and (5) permit affirmative special provisions; these are not breaches of Article 15.',
        'Article 15 does not list every possible ground of discrimination; other provisions such as Article 14, RTE Act Section 3(3) on disability, and UGC equity regulations may apply.',
      ],
      citations: [
        FundamentalRightCitation(
          label: 'Constitution, Article 15(1)–(2)',
          plainMeaning:
              'Bars State discrimination on the five listed grounds and bars '
              'related disabilities in specified public places and public resorts.',
          sourceIds: ['constitution'],
        ),
        FundamentalRightCitation(
          label: 'Constitution, Article 15(3)–(5) and Article 30(1)',
          plainMeaning:
              'Permits special provisions for women and children and for the '
              'advancement of backward classes, SCs and STs, including in '
              'private unaided educational institutions other than minority '
              'institutions under Article 30(1).',
          sourceIds: ['constitution'],
        ),
        FundamentalRightCitation(
          label: 'RTE Act, Section 3(3) and UGC Equity Regulations, 2012',
          plainMeaning:
              'Provide additional protections for children with disability '
              'and against prohibited discrimination in higher education.',
          sourceIds: ['rte', 'ugc-equity'],
        ),
      ],
      takeaways: [
        'Article 15(1) restricts the State; Article 15(2) also reaches specified public places run privately.',
        'The listed grounds and the word "only" define the scope of clause (1).',
        'Special provisions for women, children and disadvantaged groups are constitutionally allowed.',
      ],
      sourceIds: ['constitution', 'rte', 'ugc-equity'],
    ),
    FundamentalRight(
      id: 'article-16',
      article: '16',
      title: 'Equality of opportunity in public employment',
      shortTitle: 'Art. 16 — Public jobs',
      group: 'Right to Equality',
      icon: Icons.work_outline,
      summary:
          'All citizens have equal opportunity for employment or appointment '
          'to any office under the State, with constitutionally permitted '
          'reservations for backward classes.',
      simpleDefinition:
          'Article 16 guarantees equal opportunity to citizens for jobs and '
          'offices under the State and forbids disqualifying a citizen on '
          'grounds only of religion, race, caste, sex, descent, place of birth '
          'or residence.',
      explanation:
          'Article 16 is narrower than Article 14 in two ways: it protects '
          'only citizens, and it applies only to employment or appointment to '
          'an office under the State. It is wider than Article 15(1) in its '
          'grounds because it also names descent and residence. Clause (3) '
          'lets Parliament prescribe a residence requirement for a class of '
          'employment in a particular State or Union Territory. Clause (4) '
          'expressly permits the State to provide reservation of appointments '
          'or posts for a backward class of citizens that, in the opinion of '
          'the State, is not adequately represented in its services.',
      appliesTo: 'Citizens only.',
      againstWhom:
          'The State and public authorities under Article 12, in matters of '
          'employment or appointment to any office under the State.',
      keyPoints: [
        'Guarantees equality of opportunity for citizens in public employment and office.',
        'Bars exclusion on grounds only of religion, race, caste, sex, descent, place of birth or residence.',
        'Does not apply to private-sector employment.',
        'Parliament may prescribe a residence requirement for a class of public employment under clause (3).',
        'Clause (4) permits reservation for backward classes not adequately represented in State services.',
      ],
      exampleTitle: 'Example: University recruitment versus a private company',
      exampleBody:
          'A State university advertising for lecturers must give all eligible '
          'citizens an equal chance and cannot reject an applicant because of '
          'caste, sex or place of birth. A private firm\'s hiring is not '
          'directly governed by Article 16, though ordinary employment laws '
          'may still apply. A notified reservation for a backward class under '
          'Article 16(4) is an express constitutional exception, not a '
          'violation of equality of opportunity.',
      limitsAndExceptions: [
        'Applies only to citizens and only to employment or office under the State, not private jobs.',
        'Prohibits exclusion "on grounds only of" the listed grounds; genuine qualifications and a valid parliamentary residence requirement under clause (3) are permissible.',
        'Reservation under clause (4) for backward classes not adequately represented in State services is expressly allowed.',
      ],
      citations: [
        FundamentalRightCitation(
          label: 'Constitution, Article 16(1)–(2)',
          plainMeaning:
              'Guarantees equality of opportunity for citizens in public '
              'employment and bars discrimination on the eight listed grounds.',
          sourceIds: ['constitution'],
        ),
        FundamentalRightCitation(
          label: 'Constitution, Article 16(3)–(4)',
          plainMeaning:
              'Allows a parliamentary residence requirement for a class of '
              'public employment and reservation for backward classes not '
              'adequately represented in State services.',
          sourceIds: ['constitution'],
        ),
        FundamentalRightCitation(
          label: 'Constitution, Article 12',
          plainMeaning:
              'Identifies which bodies count as "the State" for Part III.',
          sourceIds: ['constitution'],
        ),
      ],
      takeaways: [
        'Article 16 is about equal access to public jobs, not every job in the economy.',
        'It adds descent and residence to the forbidden grounds listed in Article 15(1).',
        'Reservations for adequately represented backward classes are a constitutional exception, not a contradiction.',
      ],
      sourceIds: ['constitution'],
    ),
    FundamentalRight(
      id: 'article-19',
      article: '19',
      title: 'Freedoms of speech, assembly, association, movement and work',
      shortTitle: 'Art. 19 — Freedoms',
      group: 'Right to Freedom',
      icon: Icons.campaign_outlined,
      summary:
          'Six freedoms for citizens, each subject to the reasonable '
          'restrictions listed in Article 19(2)–(6); the old property freedom '
          'in 19(1)(f) was removed by the 44th Amendment.',
      simpleDefinition:
          'Article 19(1) gives citizens six specific freedoms: speech and '
          'expression; peaceable assembly without arms; forming associations '
          'or unions; moving freely throughout India; residing and settling '
          'anywhere in India; and practising any profession, occupation, trade '
          'or business.',
      explanation:
          'Only citizens can claim Article 19, and it restrains the State. '
          'Every freedom in clause (1) is paired with a separate '
          'reasonable-restriction clause in (2) to (6), so none of them is '
          'unconditional. For speech, clause (2) permits reasonable '
          'restrictions in the interests of the sovereignty and integrity of '
          'India, the security of the State, friendly relations with foreign '
          'States, public order, decency or morality, or in relation to '
          'contempt of court, defamation or incitement to an offence. Assembly '
          'and association have their own public-order and related limits; '
          'movement and residence can be reasonably restricted in the general '
          'public interest or to protect Scheduled Tribe interests; and work '
          'can be reasonably restricted in the general public interest, '
          'including professional or technical qualifications and State-run '
          'services. Sub-clause (f), the right to acquire, hold and dispose of '
          'property, was omitted with effect from 20 June 1979 by the 44th '
          'Amendment; property is now protected by Article 300A as a '
          'constitutional right against deprivation save by authority of law. '
          'Under Article 358, while a Proclamation of Emergency on grounds of '
          'war or external aggression is in force, Article 19 does not '
          'restrict the State\'s power to make laws or take executive action '
          'that would otherwise be barred by it.',
      appliesTo:
          'Citizens only. Non-citizens do not have Article 19 rights, though '
          'they can rely on other Fundamental Rights such as Articles 14 and 21.',
      againstWhom:
          'The State as defined in Article 12. Private individuals are not '
          'directly bound by Article 19, though ordinary laws may regulate '
          'their conduct.',
      keyPoints: [
        'Six live freedoms: (a) speech and expression, (b) peaceable unarmed assembly, (c) associations or unions, (d) free movement, (e) residence and settlement, (g) profession, occupation, trade or business.',
        'Sub-clause (f) on property was omitted by the 44th Amendment; property now sits in Article 300A.',
        'Reasonable restrictions are written into clauses (2)–(6) and differ for each freedom.',
        'Article 19(2) lists interests such as sovereignty and integrity of India, security of the State, public order, defamation and incitement to an offence.',
        'Article 358 allows Article 19 to be overridden during a war or external-aggression Emergency.',
      ],
      exampleTitle: 'Example: A campus poster and a peaceable meeting',
      exampleBody:
          'Students put up a poster criticising a college decision. That is '
          'speech and expression under Article 19(1)(a). A State law may '
          'restrict speech to prevent public disorder or defamation, but the '
          'restriction must be reasonable under Article 19(2), not a blanket '
          'ban on criticism. A peaceable, unarmed meeting on campus is covered '
          'by Article 19(1)(b); participants cannot use it to block public '
          'roads or resort to force, and reasonable restrictions in the '
          'interests of public order are permitted under Article 19(3).',
      limitsAndExceptions: [
        'No freedom in Article 19(1) is absolute; each has its own reasonable-restriction clause in (2)–(6).',
        'The right to property is no longer a Fundamental Right under Article 19(1)(f); Article 300A protects property against deprivation save by authority of law.',
        'Article 358 permits State law and executive action inconsistent with Article 19 while a war or external-aggression Emergency Proclamation is in force.',
      ],
      citations: [
        FundamentalRightCitation(
          label: 'Constitution, Article 19(1)(a)–(g) and 19(2)–(6)',
          plainMeaning:
              'Lists the six surviving freedoms for citizens and the '
              'reasonable restrictions that may be imposed on each.',
          sourceIds: ['constitution'],
        ),
        FundamentalRightCitation(
          label: 'Constitution, Article 300A',
          plainMeaning:
              'No person shall be deprived of property save by authority of law, '
              'following the omission of Article 19(1)(f).',
          sourceIds: ['constitution'],
        ),
        FundamentalRightCitation(
          label: 'Constitution, Article 358',
          plainMeaning:
              'While a Proclamation of Emergency for war or external '
              'aggression is in operation, Article 19 does not restrict the '
              'State power to make laws or take executive action.',
          sourceIds: ['constitution'],
        ),
      ],
      takeaways: [
        'Article 19 protects six named freedoms for citizens against the State.',
        'Every freedom is qualified by reasonable restrictions tailored to that freedom.',
        'Property is protected by Article 300A, not Article 19(1)(f), after the 44th Amendment.',
      ],
      sourceIds: ['constitution'],
    ),
    FundamentalRight(
      id: 'article-21',
      article: '21',
      title: 'Protection of life and personal liberty',
      shortTitle: 'Art. 21 — Life and liberty',
      group: 'Right to Freedom',
      icon: Icons.health_and_safety_outlined,
      summary:
          'No person may be deprived of life or personal liberty except '
          'according to procedure established by law; the Supreme Court '
          'requires that procedure to be fair, just and reasonable.',
      simpleDefinition:
          'Article 21 says the State cannot take away a person\'s life or '
          'personal liberty unless a valid law lays down a procedure and that '
          'procedure is followed.',
      explanation:
          'Article 21 protects "any person", so citizens and non-citizens are '
          'both covered, and it binds the State. The text says "procedure '
          'established by law", not the American phrase "due process of law". '
          'In Maneka Gandhi v. Union of India (1978), the Supreme Court held '
          'that the procedure cannot be arbitrary, unfair or unreasonable and '
          'must be read with Articles 14 and 19. Later decisions have read '
          'fair trial, speedy trial, legal aid, privacy and humane treatment '
          'into Article 21. This does not mean nobody can ever be detained: '
          'lawful arrest, trial and sentence under a valid, fair procedure are '
          'permitted. Article 359(1) expressly excludes Articles 20 and 21 '
          'from the rights whose court enforcement can be suspended during an '
          'Emergency.',
      appliesTo:
          'Any person, whether a citizen or a non-citizen, within the territory of India.',
      againstWhom:
          'The State and its authorities under Article 12.',
      keyPoints: [
        'Protects life and personal liberty of any person against the State.',
        'Wording is "procedure established by law", not a literal due-process clause.',
        'Maneka Gandhi (1978) requires the procedure to be fair, just and reasonable and linked with Articles 14 and 19.',
        'Deprivation is lawful only when authorised by valid law and a fair procedure is followed.',
        'Articles 20 and 21 cannot be suspended under Article 359(1) during an Emergency.',
      ],
      exampleTitle: 'Example: Punishment without a legal procedure',
      exampleBody:
          'A warden at a State-run hostel locks a student in a room for a week '
          'as punishment, with no rule authorising it and no hearing. That is '
          'a deprivation of personal liberty not "according to procedure '
          'established by law". If instead a person is arrested under a valid '
          'criminal law and the required safeguards and trial procedures are '
          'followed, the deprivation follows a legally prescribed procedure; '
          'a court can still examine whether the procedure and treatment were '
          'fair, just and reasonable.',
      limitsAndExceptions: [
        'Not an absolute ban on restraint: deprivation of liberty is permitted under a valid law with a fair, just and reasonable procedure.',
        'The Constitution text uses "procedure established by law"; the fairness requirement comes from Supreme Court interpretation in Maneka Gandhi and later cases.',
        'Articles 20 and 21 are expressly excluded from suspension under Article 359(1), but lawful conviction and sentence remain possible.',
      ],
      citations: [
        FundamentalRightCitation(
          label: 'Constitution, Article 21',
          plainMeaning:
              'No person shall be deprived of his life or personal liberty '
              'except according to procedure established by law.',
          sourceIds: ['constitution'],
        ),
        FundamentalRightCitation(
          label: 'Maneka Gandhi v. Union of India (1978)',
          plainMeaning:
              'The procedure under Article 21 cannot be arbitrary, unfair or '
              'unreasonable and must satisfy the guarantee of Article 14.',
          sourceIds: ['maneka-gandhi'],
        ),
        FundamentalRightCitation(
          label: 'Satender Kumar Antil v. CBI (2022)',
          plainMeaning:
              'Reaffirms that procedure under Article 21 must be reasonable, '
              'fair and just, treats speedy trial as integral to it, and notes '
              'that Articles 20 and 21 cannot be suspended in an Emergency.',
          sourceIds: ['satender-kumar-antil'],
        ),
        FundamentalRightCitation(
          label: 'Constitution, Article 359(1)',
          plainMeaning:
              'Excludes Articles 20 and 21 from the Part III rights whose '
              'enforcement may be suspended during an Emergency.',
          sourceIds: ['constitution'],
        ),
      ],
      takeaways: [
        'Article 21 protects any person, not just citizens, against arbitrary deprivation of life or liberty.',
        'A law alone is not enough in practice: the Supreme Court insists on a fair, just and reasonable procedure.',
        'Lawful arrest and sentence are permitted, and Article 21 cannot be suspended during an Emergency.',
      ],
      sourceIds: ['constitution', 'maneka-gandhi', 'satender-kumar-antil'],
    ),
    FundamentalRight(
      id: 'article-21a',
      article: '21A',
      title: 'Right to free and compulsory education for ages 6 to 14',
      shortTitle: 'Art. 21A — Education',
      group: 'Right to Freedom',
      icon: Icons.school_outlined,
      summary:
          'The State must provide free and compulsory education to all '
          'children aged six to fourteen, in such manner as the State may by '
          'law determine.',
      simpleDefinition:
          'Article 21A is a specific promise of free and compulsory schooling '
          'for every child between the ages of six and fourteen.',
      explanation:
          'Inserted by the 42nd Amendment, Article 21A is implemented through '
          'the Right of Children to Free and Compulsory Education Act, 2009. '
          'The Act treats elementary education as Classes 1 to 8, guarantees '
          'a seat in a neighbourhood school without fees that block '
          'completion, prohibits holding a child back or expelling them, bars '
          'physical punishment and mental harassment, and calls for '
          'child-centred learning free of fear, trauma and anxiety. The '
          'constitutional promise is limited to children aged six to '
          'fourteen, and the State sets the detailed manner by law. It does '
          'not itself guarantee free university or college education; older '
          'students rely on Articles 14, 15 and 21, scholarship schemes, and '
          'institutional regulations.',
      appliesTo:
          'All children aged six to fourteen years; the text of the Article '
          'does not impose a citizenship condition.',
      againstWhom:
          'The State, and through the RTE Act 2009, recognised schools and '
          'the education and local authorities responsible for implementation.',
      keyPoints: [
        'Covers children aged 6 to 14 only; the RTE Act maps this to Classes 1 to 8.',
        'Article 21A says the State provides education "in such manner as the State may, by law, determine".',
        'RTE Act Section 3 bars fees or charges that prevent completion of elementary education.',
        'RTE Act Sections 16, 17 and 29 prohibit expulsion and physical or mental harassment and require a child-friendly environment.',
        'Does not make higher education free; students above 14 depend on other rights and rules.',
      ],
      exampleTitle: 'Example: An extra exam fee in Class 7 versus college fees',
      exampleBody:
          'A Class 7 student aged twelve is told to stay home until the family '
          'pays an unofficial "exam charge". Article 21A and Section 3 of the '
          'RTE Act bar a charge that prevents a child aged 6 to 14 from '
          'completing elementary education, and Section 16 bars keeping the '
          'child out. A nineteen-year-old college student paying tuition is '
          'not asserting Article 21A; any claim must rest on other '
          'constitutional provisions, schemes or institutional rules.',
      limitsAndExceptions: [
        'Limited to children aged 6 to 14 and to free and compulsory elementary education.',
        'The State is allowed to determine the manner of implementation by law, as it did through the RTE Act, 2009.',
        'It does not create a constitutional right to free higher education for students above 14.',
      ],
      citations: [
        FundamentalRightCitation(
          label: 'Constitution, Article 21A',
          plainMeaning:
              'The State shall provide free and compulsory education to all '
              'children aged six to fourteen in such manner as the State may, '
              'by law, determine.',
          sourceIds: ['constitution'],
        ),
        FundamentalRightCitation(
          label: 'RTE Act, Sections 3, 16, 17 and 29',
          plainMeaning:
              'No fee that blocks elementary education, no holding back or '
              'expulsion, no physical punishment or mental harassment, and '
              'child-centred learning free of fear, trauma and anxiety.',
          sourceIds: ['rte'],
        ),
      ],
      takeaways: [
        'Article 21A is a specific right for children aged 6 to 14, not a general right to free education at every age.',
        'The RTE Act turns it into concrete duties for schools and local authorities.',
        'Older students are protected by other provisions such as Articles 14, 15 and 21.',
      ],
      sourceIds: ['constitution', 'rte'],
    ),
    FundamentalRight(
      id: 'article-25',
      article: '25',
      title: 'Freedom of conscience and free profession, practice and propagation of religion',
      shortTitle: 'Art. 25 — Religion',
      group: 'Right to Freedom of Religion',
      icon: Icons.spa_outlined,
      summary:
          'All persons may freely profess, practise and propagate religion, '
          'subject to public order, morality, health and other Fundamental '
          'Rights; the State may regulate secular activity and enact social reform.',
      simpleDefinition:
          'Article 25 protects freedom of conscience and the right to freely '
          'profess, practise and propagate religion, but it begins with '
          'express limits rather than granting an unconditional licence.',
      explanation:
          'Clause (1) protects "all persons", not only citizens, against State '
          'interference, and explicitly makes the right subject to public '
          'order, morality and health and to the other provisions of Part III. '
          'So religious practice cannot be used to override other Fundamental '
          'Rights such as equality or dignity. Clause (2)(a) allows the State '
          'to regulate or restrict any economic, financial, political or other '
          'secular activity associated with religious practice. Clause (2)(b) '
          'allows laws for social welfare and reform, including throwing open '
          'Hindu religious institutions of a public character to all classes '
          'and sections of Hindus. Explanation I includes the wearing and '
          'carrying of kirpans in the profession of the Sikh religion. '
          'Explanation II clarifies that for clause (2)(b), references to '
          'Hindus include Sikhs, Jains and Buddhists. Article 25 restrains '
          'State action; disputes with private bodies are generally handled '
          'under ordinary law and provisions such as Article 15(2).',
      appliesTo:
          'All persons, citizens and non-citizens, subject to the limits '
          'written into the Article.',
      againstWhom: 'The State as defined in Article 12.',
      keyPoints: [
        'Protects freedom of conscience and the right to profess, practise and propagate religion for all persons.',
        'Expressly subject to public order, morality, health and the other provisions of Part III.',
        'Clause (2)(a) permits State regulation of economic, financial, political or other secular activity linked to religious practice.',
        'Clause (2)(b) permits social welfare and reform, including opening public Hindu religious institutions to all classes and sections of Hindus.',
        'Explanation I includes wearing and carrying kirpans in the profession of the Sikh religion; Explanation II extends clause (2)(b) to Sikh, Jaina and Buddhist religions.',
      ],
      exampleTitle: 'Example: A kirpan at school and a secular accounts rule',
      exampleBody:
          'A State school bars a Sikh student from wearing a kirpan purely '
          'because of its religious character. Explanation I to Article 25 '
          'includes wearing and carrying kirpans in the profession of the '
          'Sikh religion, though reasonable secular safety rules may still be '
          'examined in context. In the opposite direction, a religious '
          'institution cannot rely on Article 25 to escape a generally '
          'applicable law regulating its secular financial accounts, because '
          'clause (2)(a) expressly permits regulation of secular activity '
          'associated with religious practice.',
      limitsAndExceptions: [
        'Not unconditional: subject to public order, morality, health and every other Fundamental Right in Part III.',
        'The State may regulate secular activities connected with religious practice and enact social welfare and reform laws.',
        'Binds the State; conflicts with private employers or groups are usually addressed through ordinary law and other constitutional provisions such as Article 15(2).',
      ],
      citations: [
        FundamentalRightCitation(
          label: 'Constitution, Article 25(1)',
          plainMeaning:
              'Subject to public order, morality, health and the other '
              'provisions of Part III, all persons are equally entitled to '
              'freedom of conscience and the right freely to profess, practise '
              'and propagate religion.',
          sourceIds: ['constitution'],
        ),
        FundamentalRightCitation(
          label: 'Constitution, Article 25(2)(a)–(b) and Explanations I–II',
          plainMeaning:
              'Allows regulation of secular activity associated with religious '
              'practice and laws for social welfare and reform; includes '
              'kirpans in Sikh profession and extends clause (2)(b) to Sikh, '
              'Jaina and Buddhist religions.',
          sourceIds: ['constitution'],
        ),
        FundamentalRightCitation(
          label: 'Constitution, Articles 12, 14, 15 and 21',
          plainMeaning:
              'Define the State bound by Part III and supply the other '
              'Fundamental Rights that limit Article 25.',
          sourceIds: ['constitution'],
        ),
      ],
      takeaways: [
        'Article 25 covers all persons, but only against State action and only within its written limits.',
        'Public order, morality, health and other Part III rights qualify the freedom.',
        'Secular activities and social reform laws are constitutionally open to State regulation.',
      ],
      sourceIds: ['constitution'],
    ),
    FundamentalRight(
      id: 'article-32',
      article: '32',
      title: 'Right to move the Supreme Court for constitutional remedies',
      shortTitle: 'Art. 32 — Remedies',
      group: 'Right to Constitutional Remedies',
      icon: Icons.gavel_outlined,
      summary:
          'Guaranteed right to approach the Supreme Court to enforce '
          'Fundamental Rights, with writs including habeas corpus, mandamus, '
          'prohibition, quo warranto and certiorari.',
      simpleDefinition:
          'Article 32 is the enforcement guarantee: when a Fundamental Right '
          'is violated, you can move the Supreme Court by appropriate '
          'proceedings for a direction, order or writ.',
      explanation:
          'Clause (1) guarantees the right to move the Supreme Court for '
          'enforcement of the rights in Part III. Clause (2) gives the Supreme '
          'Court power to issue directions, orders or writs, including habeas '
          'corpus, mandamus, prohibition, quo warranto and certiorari. Clause '
          '(3) allows Parliament to empower other courts to exercise these '
          'powers within their local limits. Clause (4) says the right shall '
          'not be suspended except as otherwise provided by the Constitution; '
          'Article 359(1) is such a provision, allowing the President during '
          'an Emergency to suspend the right to move any court for enforcement '
          'of specified Part III rights other than Articles 20 and 21. High '
          'Courts also issue writs under Article 226, whose scope is wider '
          'because it extends to Part III rights "and for any other purpose", '
          'covering other legal rights as well. Article 32 is a remedy for '
          'Fundamental Rights, not a general appeal route for every dispute.',
      appliesTo:
          'Any person alleging that a Fundamental Right in Part III has been '
          'violated; the right to move the Supreme Court for that purpose is '
          'itself guaranteed.',
      againstWhom:
          'Used against the State or authorities under Article 12 whose law, '
          'action or inaction violates Part III; the Supreme Court (and High '
          'Courts under Article 226) issues the writs.',
      keyPoints: [
        'Guarantees direct access to the Supreme Court for enforcement of Part III Fundamental Rights.',
        'Lists five writ types: habeas corpus, mandamus, prohibition, quo warranto and certiorari.',
        'Parliament may empower other courts to exercise similar writ powers under clause (3).',
        'Article 226 gives High Courts a wider writ jurisdiction covering other legal purposes too.',
        'Article 32(4) permits suspension only as provided in the Constitution; Article 359(1) is the Emergency exception for specified rights other than Articles 20 and 21.',
      ],
      exampleTitle: 'Example: Unlawful detention and a public duty',
      exampleBody:
          'If a State authority detains a student without lawful authority, a '
          'writ of habeas corpus under Article 32 can be sought to bring the '
          'person before the court and examine the legality of the detention. '
          'If a public university refuses to perform a clear statutory duty, '
          'a writ of mandamus may be appropriate. A purely private contractual '
          'dispute that raises no Fundamental Right is generally not an '
          'Article 32 matter; a civil court, or a High Court under Article 226 '
          'where another legal right is involved, is the usual route.',
      limitsAndExceptions: [
        'Enforces only Fundamental Rights in Part III, not every legal or contractual grievance.',
        'Primarily aimed at State action or inaction; private disputes normally go to ordinary courts or Article 226 where applicable.',
        'Article 32(4) allows suspension only as provided by the Constitution; Article 359(1) permits suspension of court enforcement for specified Part III rights other than Articles 20 and 21 during an Emergency.',
      ],
      citations: [
        FundamentalRightCitation(
          label: 'Constitution, Article 32(1)–(4)',
          plainMeaning:
              'Guarantees the right to move the Supreme Court for Part III '
              'enforcement, lists the writs, allows Parliament to empower '
              'other courts, and limits suspension to what the Constitution provides.',
          sourceIds: ['constitution'],
        ),
        FundamentalRightCitation(
          label: 'Constitution, Article 226(1)',
          plainMeaning:
              'High Courts may issue directions, orders or writs for '
              'enforcement of Part III rights and for any other purpose.',
          sourceIds: ['constitution'],
        ),
        FundamentalRightCitation(
          label: 'Constitution, Article 359(1) and Article 12',
          plainMeaning:
              'Sets out the Emergency suspension exception for specified '
              'rights other than Articles 20 and 21, and defines "the State".',
          sourceIds: ['constitution'],
        ),
      ],
      takeaways: [
        'Article 32 is the constitutional remedy that makes other Fundamental Rights enforceable in the Supreme Court.',
        'It covers Part III rights, while Article 226 gives High Courts a broader writ power.',
        'Its suspension is constitutionally regulated, with Articles 20 and 21 excluded from Article 359(1) suspension.',
      ],
      sourceIds: ['constitution'],
    ),
  ];
}
