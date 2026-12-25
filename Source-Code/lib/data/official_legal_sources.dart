class OfficialLegalSource {
  const OfficialLegalSource({
    required this.id,
    required this.title,
    required this.authority,
    required this.url,
    required this.usedFor,
  });

  final String id;
  final String title;
  final String authority;
  final String url;
  final String usedFor;
}

class OfficialLegalSources {
  static const List<OfficialLegalSource> all = [
    OfficialLegalSource(
      id: 'constitution',
      title: 'The Constitution of India (Part III: Arts. 12–32; Arts. 226, 300A, 358–359)',
      authority: 'Ministry of Law and Justice, Legislative Department / India Code',
      url: 'https://www.indiacode.nic.in/bitstream/123456789/19150/1/constitution_of_india.pdf',
      usedFor: 'Definition of State, equality, freedoms, life and education, religion, writs, property and Emergency provisions',
    ),
    OfficialLegalSource(
      id: 'rte',
      title: 'Right of Children to Free and Compulsory Education Act, 2009 (Act 35 of 2009)',
      authority: 'Ministry of Law and Justice / India Code',
      url: 'https://www.indiacode.nic.in/bitstream/123456789/19014/1/the_right_of_children_to_free_and_compulsory_education_act_2009.pdf',
      usedFor: 'Free elementary education (ss. 3, 16, 17, 29, 31, 32) for ages 6–14',
    ),
    OfficialLegalSource(
      id: 'vishaka',
      title: 'Vishaka and Ors. v. State of Rajasthan, (1997) INSC 604',
      authority: 'Supreme Court of India, Digital Supreme Court Reports',
      url: 'https://digiscr.sci.gov.in/view_judgment?id=MzA5MDA%3D',
      usedFor: 'Life with dignity, safe environment, prevention and redressal of sexual harassment',
    ),
    OfficialLegalSource(
      id: 'puttaswamy',
      title: 'Justice K. S. Puttaswamy (Retd.) v. Union of India, (2017) INSC 801',
      authority: 'Supreme Court of India, Digital Supreme Court Reports',
      url: 'https://digiscr.sci.gov.in/view_judgment?id=NjEwMg%3D%3D',
      usedFor: 'Constitutional right to privacy as part of Article 21',
    ),
    OfficialLegalSource(
      id: 'dpdp',
      title: 'The Digital Personal Data Protection Act, 2023 (No. 22 of 2023)',
      authority: 'Ministry of Law and Justice, Gazette of India',
      url: 'https://egazette.gov.in/WriteReadData/2023/248045.pdf',
      usedFor: 'Child defined as under 18 (s. 2(f)); parental consent and child data duties (s. 9)',
    ),
    OfficialLegalSource(
      id: 'pocso',
      title: 'The Protection of Children from Sexual Offences Act, 2012 (Act 32 of 2012)',
      authority: 'Ministry of Women and Child Development / India Code',
      url: 'https://www.indiacode.nic.in/handle/123456789/2079',
      usedFor: 'Child privacy and confidentiality, sexual assault and harassment protections, in-camera trials',
    ),
    OfficialLegalSource(
      id: 'bns',
      title: 'The Bharatiya Nyaya Sanhita, 2023 (Act 45 of 2023)',
      authority: 'Ministry of Home Affairs / India Code',
      url: 'https://www.indiacode.nic.in/bitstream/123456789/20062/1/a2023-45.pdf',
      usedFor: 'Outraging modesty (s. 74), sexual harassment (s. 75), criminal intimidation (s. 351)',
    ),
    OfficialLegalSource(
      id: 'ugc-ragging',
      title: 'UGC Regulations on Curbing the Menace of Ragging in Higher Educational Institutions, 2009',
      authority: 'University Grants Commission, Compendium of UGC Regulations 1957–2023',
      url: 'https://www.ugc.gov.in/e-book/UGC_Regulation/files/basic-html/page952.html',
      usedFor: 'Definition of ragging, institutional prohibition, anti-ragging committees and action',
    ),
    OfficialLegalSource(
      id: 'ugc-equity',
      title: 'UGC (Promotion of Equity in Higher Educational Institutions) Regulations, 2012',
      authority: 'University Grants Commission',
      url: 'https://www.ugc.gov.in/pdfnews/4360105_UGC-Promotion-of-Equity-in-Higher-Educational-Institutions-Regulations-2012.pdf',
      usedFor: 'Definition of discrimination, prohibited practices, Anti-Discrimination Officer, 60-day decision',
    ),
    OfficialLegalSource(
      id: 'ugc-grievance',
      title: 'UGC (Grievance Redressal) Regulations, 2012',
      authority: 'University Grants Commission, Compendium of UGC Regulations 1957–2023',
      url: 'https://www.ugc.gov.in/e-book/UGC_Regulation/files/basic-html/page966.html',
      usedFor: 'Grievance categories, Grievance Redressal Committee, Ombudsman, published registry',
    ),
    OfficialLegalSource(
      id: 'ugc-she',
      title: 'UGC (Prevention, Prohibition and Redressal of Sexual Harassment of Women Employees and Students in Higher Educational Institutions) Regulations, 2015',
      authority: 'University Grants Commission, Compendium of UGC Regulations 1957–2023',
      url: 'https://www.ugc.gov.in/e-book/UGC_Regulation/files/basic-html/page981.html',
      usedFor: 'ICC composition, confidentiality, no victimisation, 90-day inquiry, relief and penalties',
    ),
    OfficialLegalSource(
      id: 'cpcr',
      title: 'The Commissions for Protection of Child Rights Act, 2005 (Act 4 of 2006)',
      authority: 'Ministry of Women and Child Development / India Code',
      url: 'https://www.indiacode.nic.in/bitstream/123456789/8861/1/200604childrightact2005.pdf',
      usedFor: 'NCPCR and SCPCR functions, inquiry into child rights violations (s. 13)',
    ),
    OfficialLegalSource(
      id: 'maneka-gandhi',
      title: 'Maneka Gandhi v. Union of India, [1978] 2 S.C.R. 621 (1978 INSC 16)',
      authority: 'Supreme Court of India, Digital Supreme Court Reports',
      url: 'https://digiscr.sci.gov.in/view_judgment?id=NjE1MQ%3D%3D',
      usedFor: 'Article 21 procedure established by law must be fair, just and reasonable; link with Articles 14 and 19',
    ),
    OfficialLegalSource(
      id: 'adr-2024',
      title: 'Association for Democratic Reforms & Anr. v. Union of India & Ors., [2024] 2 S.C.R. 420 (2024 INSC 113)',
      authority: 'Supreme Court of India, Digital Supreme Court Reports',
      url: 'https://digiscr.sci.gov.in/html_view?dir=YWRtaW4vanVkZ2VtZW50X2ZpbGUvZWJvb2tzLzIwMjQvdm9sdW1lIDIvUGFydCBJSS8yMDI0MjQyMDYxNjE3MDkyODExODIuaHRtbA%3D%3D&judgment_id=MzcxODI%3D',
      usedFor: 'Article 14 reasonable classification, manifest arbitrariness and substantive equality',
    ),
    OfficialLegalSource(
      id: 'satender-kumar-antil',
      title: 'Satender Kumar Antil v. Central Bureau of Investigation & Anr., [2022] 10 S.C.R. 351',
      authority: 'Supreme Court of India, Digital Supreme Court Reports',
      url: 'https://digiscr.sci.gov.in/admin/judgement_file/judgement_pdf/2022/volume%2010/Part%20I/2022_10_351-447_1702542866.pdf',
      usedFor: 'Article 21 fair, just and reasonable procedure, speedy trial, and non-suspension under Article 359(1)',
    ),
    OfficialLegalSource(
      id: 'ugc-integrity-2018',
      title: 'UGC (Promotion of Academic Integrity and Prevention of Plagiarism in Higher Educational Institutions) Regulations, 2018',
      authority: 'University Grants Commission, Compendium of UGC Regulations 1957–2023',
      url: 'https://www.ugc.gov.in/e-book/UGC_Regulation/files/basic-html/page512.html',
      usedFor: 'Academic integrity and plagiarism definitions for masters and research-level scripts; inquiry panels',
    ),
    OfficialLegalSource(
      id: 'ugc-grievance-2023',
      title: 'UGC (Redressal of Grievances of Students) Regulations, 2023',
      authority: 'University Grants Commission, Gazette of India',
      url: 'https://www.ugc.gov.in/pdfnews/4675881_Regulation.pdf',
      usedFor: 'Grievance definitions (unfair evaluation, discrimination, victimisation), online portal and redressal timelines',
    ),
    OfficialLegalSource(
      id: 'it-act',
      title: 'The Information Technology Act, 2000 (Act 21 of 2000)',
      authority: 'Ministry of Law and Justice / India Code',
      url: 'https://www.indiacode.nic.in/bitstream/123456789/13116/1/it_act_2000_updated.pdf',
      usedFor: 'Identity theft (s. 66C), cheating by personation using computer resource (s. 66D); s. 66A omitted',
    ),
    OfficialLegalSource(
      id: 'consumer-protection-act',
      title: 'The Consumer Protection Act, 2019 (Act 35 of 2019)',
      authority: 'Ministry of Law and Justice / India Code',
      url: 'https://www.indiacode.nic.in/bitstream/123456789/15256/1/a2019-35.pdf',
      usedFor: 'Consumer rights, unfair trade practices, District/State/National Commissions (ss. 34–35), CCPA (ss. 10–21), e-commerce measures (s. 94)',
    ),
    OfficialLegalSource(
      id: 'posh-act',
      title: 'The Sexual Harassment of Women at Workplace (Prevention, Prohibition and Redressal) Act, 2013 (Act 14 of 2013)',
      authority: 'Ministry of Law and Justice / India Code',
      url: 'https://www.indiacode.nic.in/indiacode/bitstream/123456789/15309/1/sexual_harrasement.pdf',
      usedFor: 'Definition of sexual harassment (s. 2(n)), Internal Complaints Committee (s. 4), Local Committee (s. 6), complaint timeline (s. 9)',
    ),
    OfficialLegalSource(
      id: 'code-on-wages',
      title: 'The Code on Wages, 2019 (Act 29 of 2019)',
      authority: 'Ministry of Law and Justice / India Code',
      url: 'https://www.indiacode.nic.in/handle/123456789/15793?view_type=browse',
      usedFor: 'Prohibition of gender discrimination in wages (s. 3), minimum wages (s. 5), time limit and deductions (ss. 17–18), claims (s. 45)',
    ),
  ];

  static final Map<String, OfficialLegalSource> byId = {
    for (final source in all) source.id: source,
  };
}
