import { LegalTopic } from '../types';

export const LEGAL_TOPICS: LegalTopic[] = [
  {
    id: 'fundamental-rights',
    title: 'Fundamental Rights',
    category: 'Constitutional Law',
    summary: 'Core freedoms and protections guaranteed to every citizen of India.',
    icon: 'shield-checkmark',
    readTime: '6 min read',
    introduction:
      'Part III of the Constitution of India (Articles 12–35) guarantees Fundamental Rights to protect individual dignity, equality, and liberty.',
    meaning:
      'Fundamental Rights are enforceable basic human rights that limit arbitrary state action and empower citizens to seek judicial remedies if violated.',
    keyPoints: [
      'Right to Equality (Articles 14–18): equal protection of laws and no unfair discrimination.',
      'Right to Freedom (Articles 19–22): speech, expression, assembly, and personal liberty.',
      'Right to Education (Article 21A): free and compulsory education for children aged 6–14.',
      'Right to Constitutional Remedies (Article 32): approach courts to enforce rights.',
    ],
    studentExamples: [
      'A student cannot be denied admission to a public school based on caste, religion, or gender.',
      'Participating peacefully in a college debate or student council election.',
    ],
    practicalSituations: [
      'If a public authority refuses information about your exam record, you can use RTI or formal grievance channels.',
      'Remember that Article 19 freedoms come with reasonable restrictions such as public order and decency.',
    ],
    keyTakeaways: [
      'Fundamental Rights are balanced by Fundamental Duties (Article 51A).',
      'Courts can issue writs to protect violated Fundamental Rights.',
    ],
    relatedTopicIds: ['cyber-law', 'consumer-protection'],
    sources: [
      'Constitution of India, Part III (Articles 12–35)',
      'Right of Children to Free and Compulsory Education Act, 2009',
    ],
  },
  {
    id: 'consumer-protection',
    title: 'Consumer Protection',
    category: 'Everyday Rights',
    summary: 'Dispute defective goods, online scams, and unfair trade practices.',
    icon: 'cart',
    readTime: '5 min read',
    introduction:
      'Students regularly purchase books, laptops, hostel services, and online courses. Indian consumer law protects buyers against fraud and defective products.',
    meaning:
      'Consumer Protection refers to legal safeguards ensuring fair pricing, accurate product information, safety, and accessible complaint redressal.',
    keyPoints: [
      'Six key consumer rights: safety, information, choice, to be heard, redressal, and education.',
      'Covers both offline stores and e-commerce platforms.',
      'Three-tier grievance commissions exist at District, State, and National levels.',
    ],
    studentExamples: [
      'Receiving a damaged laptop from an online retailer and requesting a replacement or refund.',
      'Being charged above the printed MRP for packaged water or snacks.',
    ],
    practicalSituations: [
      'Save invoices, order screenshots, and warranty cards before filing a dispute.',
      'Call the National Consumer Helpline (1915) or register complaints online via consumerhelpline.gov.in.',
    ],
    keyTakeaways: [
      'Always ask for an official bill or digital invoice.',
      'Misleading ads and hidden fees can be legally challenged.',
    ],
    relatedTopicIds: ['cyber-law', 'tenant-rights'],
    sources: [
      'Consumer Protection Act, 2019 (India)',
      'National Consumer Helpline (consumerhelpline.gov.in)',
    ],
  },
  {
    id: 'cyber-law',
    title: 'Cyber Law & Online Safety',
    category: 'Digital Rights',
    summary: 'Protect your identity, privacy, and data in the digital world.',
    icon: 'lock-closed',
    readTime: '6 min read',
    introduction:
      'With classes, payments, and social life moving online, understanding Indian cyber law helps students prevent fraud and handle online harassment.',
    meaning:
      'Cyber Law governs digital communications, e-commerce, electronic records, data privacy, and offences committed using computers or mobile devices.',
    keyPoints: [
      'Identity theft, phishing, and online impersonation are punishable offences.',
      'Sharing obscene or harassing content online violates the Information Technology Act.',
      'Preserving digital evidence (screenshots, URLs, transaction IDs) helps investigations.',
    ],
    studentExamples: [
      'A fake internship email asking for an upfront registration fee via UPI.',
      'Someone creating a parody account using a classmate’s photos without permission.',
    ],
    practicalSituations: [
      'Report financial cyber fraud immediately by dialing 1930.',
      'File cybercrime complaints at the National Cyber Crime Reporting Portal (cybercrime.gov.in).',
    ],
    keyTakeaways: [
      'Never share OTPs, PINs, or passwords with anyone.',
      'Quick reporting increases the chance of recovering lost funds.',
    ],
    relatedTopicIds: ['fundamental-rights', 'consumer-protection'],
    sources: [
      'Information Technology Act, 2000 (India)',
      'National Cyber Crime Reporting Portal (cybercrime.gov.in)',
    ],
  },
  {
    id: 'workplace-rights',
    title: 'Workplace Rights',
    category: 'Employment Law',
    summary: 'Essential rules on fair pay, safe environments, and internships.',
    icon: 'briefcase',
    readTime: '5 min read',
    introduction:
      'Students entering internships, part-time jobs, or campus placements benefit from knowing basic workplace protections in India.',
    meaning:
      'Workplace rights cover fair wages, safe working conditions, written terms of engagement, and protection from harassment.',
    keyPoints: [
      'Request written offer letters specifying stipend/salary, hours, and role.',
      'POSH Act, 2013 mandates safe, harassment-free workplaces.',
      'Employees have the right to timely payment of earned wages.',
    ],
    studentExamples: [
      'Confirming stipend, duration, and completion certificate terms before starting an internship.',
      'Knowing that organizations with 10+ employees must have an Internal Complaints Committee (ICC).',
    ],
    practicalSituations: [
      'Keep copies of offer letters, timesheets, and work emails in case of payment disputes.',
      'Use HR or statutory grievance channels if workplace conduct violates policy.',
    ],
    keyTakeaways: [
      'Written agreements prevent misunderstandings during internships and first jobs.',
      'Every employee deserves dignity and safety at work.',
    ],
    relatedTopicIds: ['fundamental-rights', 'tenant-rights'],
    sources: [
      'Sexual Harassment of Women at Workplace (Prevention, Prohibition and Redressal) Act, 2013',
      'Minimum Wages & Payment of Wages framework (India)',
    ],
  },
  {
    id: 'tenant-rights',
    title: 'Tenant & Housing Rights',
    category: 'Property Law',
    summary: 'Understand lease agreements, security deposits, and PG rules.',
    icon: 'home',
    readTime: '5 min read',
    introduction:
      'Many college students live in hostels, PGs, or rented flats. Knowing basic tenancy rules protects you from sudden eviction or deposit disputes.',
    meaning:
      'Tenant rights define the legal protections and responsibilities shared between a landlord and a tenant under a rental agreement and state tenancy laws.',
    keyPoints: [
      'Always sign a written rent or PG agreement listing rent, deposit, and notice period.',
      'Document room condition and meter readings at move-in.',
      'Landlords should provide reasonable notice before inspecting the premises.',
    ],
    studentExamples: [
      'Taking timestamped photos of furniture and walls before moving into a rented flat.',
      'Asking for a written receipt whenever paying rent or a security deposit.',
    ],
    practicalSituations: [
      'Before moving out, give written notice as required by the agreement to protect your deposit.',
      'Verify ownership documents or trusted referrals before paying an advance.',
    ],
    keyTakeaways: [
      'Never rely purely on verbal promises for rent or security deposits.',
      'Clear move-in documentation avoids unfair deductions later.',
    ],
    relatedTopicIds: ['consumer-protection', 'workplace-rights'],
    sources: [
      'Model Tenancy Act, 2021 (India, reference framework)',
      'Applicable State Rent Control Acts',
    ],
  },
  {
    id: 'traffic-safety',
    title: 'Traffic & Road Safety',
    category: 'Public Law',
    summary: 'Key road rules, required documents, and rights during checks.',
    icon: 'car',
    readTime: '4 min read',
    introduction:
      'Whether commuting by bicycle, two-wheeler, or car, following Indian road safety laws protects both you and others on the road.',
    meaning:
      'Traffic laws under the Motor Vehicles Act set licensing, safety gear, speed, and documentation rules to keep public roads safe.',
    keyPoints: [
      'Carry valid Driving Licence, RC, Insurance, and PUC documents.',
      'Digital documents stored in DigiLocker or mParivahan are legally valid.',
      'Helmets for two-wheelers and seatbelts for cars are mandatory.',
    ],
    studentExamples: [
      'Showing your driving licence and RC through DigiLocker during a routine traffic check.',
      'Wearing a BIS-certified helmet when riding to college.',
    ],
    practicalSituations: [
      'Always request an official e-challan or receipt when paying a traffic fine.',
      'In case of a road accident, Good Samaritan rules protect helpers from harassment.',
    ],
    keyTakeaways: [
      'Road safety gear saves lives and avoids heavy penalties.',
      'Use official DigiLocker/mParivahan apps for verified digital documents.',
    ],
    relatedTopicIds: ['fundamental-rights', 'cyber-law'],
    sources: [
      'Motor Vehicles (Amendment) Act, 2019 (India)',
      'Ministry of Road Transport & Highways (mParivahan / DigiLocker)',
    ],
  },
];
