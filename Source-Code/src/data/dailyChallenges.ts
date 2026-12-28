import type { DailyChallenge } from '../types';

export const DAILY_CHALLENGES: DailyChallenge[] = [
  {
    id: 'dc-1',
    title: 'Know Your Fundamental Right',
    category: 'Constitutional Rights',
    question:
      'Which Article of the Indian Constitution guarantees free and compulsory education for children aged 6–14?',
    options: ['Article 14', 'Article 21A', 'Article 19', 'Article 51A'],
    correctIndex: 1,
    explanation:
      'Article 21A, implemented by the RTE Act 2009, makes free and compulsory elementary education a Fundamental Right.',
    legalFact:
      'Section 17 of the RTE Act also strictly prohibits physical punishment and mental harassment in schools.',
  },
  {
    id: 'dc-2',
    title: 'Stay Safe from Cyber Fraud',
    category: 'Cyber Safety',
    question:
      'Which helpline number should you dial immediately in India if you face online financial fraud?',
    options: ['1098', '1930', '1915', '181'],
    correctIndex: 1,
    explanation:
      'Dialing 1930 quickly helps authorities freeze fraudulent transactions before money is withdrawn.',
    legalFact:
      'You can also submit cybercrime complaints online anytime at cybercrime.gov.in.',
  },
  {
    id: 'dc-3',
    title: 'Zero Tolerance for Ragging',
    category: 'Anti-Ragging Awareness',
    question: 'What is the 24x7 National Anti-Ragging Helpline number in India?',
    options: ['1800-180-5522', '100', '108', '1915'],
    correctIndex: 0,
    explanation:
      'Students can report any ragging incident confidentially via 1800-180-5522.',
    legalFact:
      'Ragging includes verbal teasing, online humiliation, and psychological pressure—not just physical harm.',
  },
  {
    id: 'dc-4',
    title: 'Smart Consumer Choice',
    category: 'Consumer Rights',
    question:
      'Which number connects Indian consumers to the National Consumer Helpline?',
    options: ['181', '1930', '1915', '112'],
    correctIndex: 2,
    explanation:
      'Call 1915 for guidance on defective products, overcharging, or unfair online shopping practices.',
    legalFact:
      'The Consumer Protection Act, 2019 explicitly covers e-commerce platforms and online sellers.',
  },
  {
    id: 'dc-5',
    title: 'Right to Information',
    category: 'Constitutional Rights',
    question:
      'Under the RTI Act, can a student inspect their evaluated answer sheet from a public university?',
    options: ['Yes', 'No', 'Only after 5 years', 'Only with court order'],
    correctIndex: 0,
    explanation:
      'Indian courts have affirmed that evaluated answer sheets qualify as information accessible under RTI.',
    legalFact:
      'The RTI Act, 2005 promotes transparency and accountability across public authorities in India.',
  },
];
