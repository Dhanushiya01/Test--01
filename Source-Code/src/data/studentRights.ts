import { StudentRightTopic } from '../types';

export const STUDENT_RIGHTS: StudentRightTopic[] = [
  {
    id: 'right-to-education',
    title: 'Right to Education',
    subtitle: 'Equal access to inclusive and quality learning for every student.',
    icon: 'school',
    readTime: '4 min read',
    definition:
      'The right to education guarantees that every individual has access to free, compulsory primary education and fair access to secondary and higher learning without unfair barriers.',
    explanation:
      'Education empowers students to develop their full potential, participate meaningfully in society, and understand their civic rights. Schools and authorities are expected to provide accessible classrooms, qualified teachers, and essential learning materials.',
    examples: [
      'Enrolling in a local public school without being denied admission over socioeconomic status.',
      'Receiving reasonable accommodations, such as accessible seating or assistive materials, for students with disabilities.',
      'Accessing scholarships or fee waivers designed to keep education affordable.',
    ],
    practicalGuidance: [
      'Keep copies of admission applications, fee receipts, and school notices.',
      'If admission or accommodation is unfairly refused, request the reason in writing.',
      'Escalate unresolved access issues to the school principal, district education office, or student welfare body.',
    ],
  },
  {
    id: 'equality',
    title: 'Equality',
    subtitle: 'Fair treatment, equal opportunities, and impartial academic evaluation.',
    icon: 'scale',
    readTime: '4 min read',
    definition:
      'Equality means all students are treated with the same dignity, respect, and fairness under school policies, regardless of their background.',
    explanation:
      'Educational institutions must apply grading criteria, disciplinary procedures, and access to extracurricular activities consistently. Equality also means recognizing individual needs so every learner has a genuine chance to succeed.',
    examples: [
      'Transparent grading rubrics applied identically to every student in a class.',
      'Equal opportunity to try out for sports teams, clubs, and student leadership roles.',
      'Fair disciplinary hearings where all involved students can share their side.',
    ],
    practicalGuidance: [
      'Review your school or university handbook to know official grading and appeal policies.',
      'Document dates and specifics if you observe unequal enforcement of rules.',
      'Use formal academic appeal channels or student councils to request a fair review.',
    ],
  },
  {
    id: 'freedom-of-expression',
    title: 'Freedom of Expression',
    subtitle: 'Respectful voice, open inquiry, and responsible participation.',
    icon: 'chatbubbles',
    readTime: '4 min read',
    definition:
      'Freedom of expression allows students to share ideas, opinions, and creative work—both in class discussions and school forums—while respecting the rights of others.',
    explanation:
      'Open dialogue is central to learning. Schools can set reasonable time-and-place guidelines to keep classes orderly and prevent harm, bullying, or hate speech, but students should not be punished simply for expressing peaceful, constructive viewpoints.',
    examples: [
      'Contributing an alternative perspective during a classroom debate or essay assignment.',
      'Writing articles on student issues for a school newspaper or club bulletin.',
      'Respectfully sharing feedback about campus policies with the student council.',
    ],
    practicalGuidance: [
      'Present your opinions clearly, respectfully, and backed by reliable facts.',
      'Avoid sharing defamatory statements, threats, or private information about others.',
      'If your work is restricted, ask which specific school policy applies.',
    ],
  },
  {
    id: 'privacy',
    title: 'Privacy',
    subtitle: 'Protection of personal records, communications, and digital data.',
    icon: 'lock-closed',
    readTime: '5 min read',
    definition:
      'Student privacy protects personal information—such as academic records, health details, contact information, and digital accounts—from unauthorized access or disclosure.',
    explanation:
      'Institutions collect sensitive information to support learning and safety, and they have a duty to store it securely. Educational records should only be shared with authorized people or when the law requires it.',
    examples: [
      'Grades and disciplinary notes kept confidential rather than posted publicly with student names.',
      'Requiring student or guardian consent before sharing school photos on public marketing channels.',
      'Using secure school portals with strong passwords to view report cards and attendance.',
    ],
    practicalGuidance: [
      'Never share your student portal password or personal ID numbers with classmates.',
      'Check consent forms carefully before opting into public photography or third-party apps.',
      'Report suspected data leaks or unauthorized record sharing to school IT or administration immediately.',
    ],
  },
  {
    id: 'protection-from-discrimination',
    title: 'Protection from Discrimination',
    subtitle: 'Freedom from bias based on identity, background, or ability.',
    icon: 'shield-checkmark',
    readTime: '5 min read',
    definition:
      'Protection from discrimination ensures students are not excluded, harassed, or treated unfairly because of gender, race, religion, language, disability, nationality, or economic status.',
    explanation:
      'Bias—whether direct or indirect—undermines learning and well-being. Schools must maintain anti-discrimination policies, respond promptly to complaints, and protect students who report unfair treatment from retaliation.',
    examples: [
      'Addressing biased remarks or exclusion in group projects or campus organizations.',
      'Providing religious holiday accommodations without academic penalty.',
      'Ensuring students with mobility or learning disabilities can participate in school events.',
    ],
    practicalGuidance: [
      'Write down factual details (what happened, when, where, and any witnesses) as soon as possible.',
      'Save relevant messages, emails, or screenshots as supporting evidence.',
      'Report incidents to a trusted teacher, counselor, or the institution’s anti-discrimination officer.',
    ],
  },
  {
    id: 'safe-learning-environments',
    title: 'Safe Learning Environments',
    subtitle: 'Physical safety, emotional well-being, and freedom from bullying.',
    icon: 'heart',
    readTime: '4 min read',
    definition:
      'A safe learning environment is one free from physical hazards, violence, bullying, cyberbullying, and intimidation, enabling students to focus on learning.',
    explanation:
      'Safety covers both physical spaces (classrooms, labs, playgrounds, transport) and emotional well-being. Institutions are responsible for clear emergency procedures, anti-bullying rules, and accessible counseling support.',
    examples: [
      'Well-maintained classrooms, fire exits, and clear emergency evacuation drills.',
      'Zero-tolerance anti-bullying policies that cover both in-person and online behavior.',
      'Access to school counselors or confidential reporting channels for students in distress.',
    ],
    practicalGuidance: [
      'Know the location of campus emergency exits, first-aid stations, and help desks.',
      'Block and report cyberbullying on school or social platforms and keep screenshots.',
      'Always inform a trusted adult, counselor, or campus safety team if you or a peer feel unsafe.',
    ],
  },
];
