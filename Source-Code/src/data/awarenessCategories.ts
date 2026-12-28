import { AwarenessCategory } from '../types';

export const AWARENESS_CATEGORIES: AwarenessCategory[] = [
  {
    id: 'education-rights',
    title: 'Education Rights',
    summary: 'Free schooling, scholarships, and fair academic access.',
    icon: 'school',
    readTime: '4 min read',
    overview:
      'Education is a cornerstone of personal growth and equality. In India, Article 21A guarantees free and compulsory education for children aged 6–14, supported by policies that promote inclusive learning.',
    keyPoints: [
      'Free and compulsory primary education under the Right to Education Act.',
      'Reasonable accommodations for students with disabilities.',
      'Right to transparent admission, fee, and examination procedures.',
    ],
    actionTips: [
      'Keep admission records, receipts, and school circulars safe.',
      'Request written reasons if an application or accommodation is denied.',
    ],
  },
  {
    id: 'constitutional-rights',
    title: 'Constitutional Rights',
    summary: 'Fundamental rights and civic duties under India’s Constitution.',
    icon: 'library',
    readTime: '5 min read',
    overview:
      'The Constitution of India guarantees Fundamental Rights that protect dignity, equality, and freedom, while Fundamental Duties encourage responsible citizenship.',
    keyPoints: [
      'Right to Equality (Articles 14–18) prevents unfair discrimination.',
      'Right to Freedom (Articles 19–22) covers speech, expression, and assembly.',
      'Right to Constitutional Remedies lets citizens approach courts to enforce rights.',
    ],
    actionTips: [
      'Balance freedom of expression with respect for others’ rights and dignity.',
      'Learn about RTI (Right to Information) to promote transparency.',
    ],
  },
  {
    id: 'cyber-safety',
    title: 'Cyber Safety',
    summary: 'Stay safe from online scams, harassment, and identity theft.',
    icon: 'shield-checkmark',
    readTime: '5 min read',
    overview:
      'With learning and socializing increasingly online, students need to know how to protect their accounts and report cybercrime promptly under the IT Act.',
    keyPoints: [
      'Online harassment, impersonation, and phishing are punishable offences.',
      'Never share OTPs, passwords, or banking details with strangers.',
      'Digital evidence such as screenshots should be preserved for complaints.',
    ],
    actionTips: [
      'Enable two-factor authentication on email and social media accounts.',
      'Report cybercrime immediately at cybercrime.gov.in or call 1930 for financial fraud.',
    ],
  },
  {
    id: 'anti-ragging-awareness',
    title: 'Anti-Ragging Awareness',
    summary: 'Zero-tolerance rules and confidential reporting helplines.',
    icon: 'warning',
    readTime: '4 min read',
    overview:
      'Ragging—any form of teasing, bullying, humiliation, or physical abuse toward juniors—is strictly illegal in India under UGC and Supreme Court guidelines.',
    keyPoints: [
      'Includes verbal, physical, psychological, and online harassment.',
      'Institutions must maintain Anti-Ragging Committees and squads.',
      'Strict penalties apply, including suspension, expulsion, and legal action.',
    ],
    actionTips: [
      'Call the 24x7 National Anti-Ragging Helpline: 1800-180-5522.',
      'Report incidents confidentially to your campus Anti-Ragging Committee.',
    ],
  },
  {
    id: 'women-child-safety',
    title: 'Women and Child Safety',
    summary: 'Legal protections, safe spaces, and emergency helplines.',
    icon: 'people-circle',
    readTime: '5 min read',
    overview:
      'Indian law provides strong safeguards for women and children against harassment, abuse, and exploitation across homes, campuses, and public spaces.',
    keyPoints: [
      'POCSO Act protects children under 18 from sexual offences.',
      'POSH Act ensures safe, harassment-free workplaces and campuses.',
      'Every institution must provide an accessible complaints mechanism.',
    ],
    actionTips: [
      'Save emergency numbers: Childline 1098, Women Helpline 181, Emergency 112.',
      'Reach out immediately to a trusted adult, counselor, or police if unsafe.',
    ],
  },
  {
    id: 'consumer-rights',
    title: 'Consumer Rights',
    summary: 'Dispute defective products, scams, and unfair pricing.',
    icon: 'cart',
    readTime: '4 min read',
    overview:
      'The Consumer Protection Act protects students and families when purchasing goods or services—both offline and through e-commerce platforms.',
    keyPoints: [
      'Right to safety, accurate information, and fair choice.',
      'Right to seek refund, replacement, or redressal for defective items.',
      'Protection against misleading ads and hidden charges.',
    ],
    actionTips: [
      'Always save invoices, order confirmations, and warranty cards.',
      'Register unresolved issues on the National Consumer Helpline (1915).',
    ],
  },
  {
    id: 'privacy-rights',
    title: 'Privacy Rights',
    summary: 'Protect your personal records, photos, and digital data.',
    icon: 'lock-closed',
    readTime: '4 min read',
    overview:
      'The right to privacy is recognized as a fundamental right in India. Students should know how their academic records, photos, and personal data are handled.',
    keyPoints: [
      'Personal data should only be collected for clear, lawful purposes.',
      'Photos and videos should not be misused or shared without consent.',
      'Academic and health records must be stored securely.',
    ],
    actionTips: [
      'Review app permissions and social media privacy settings regularly.',
      'Report unauthorized sharing of personal information to school IT or authorities.',
    ],
  },
  {
    id: 'student-responsibilities',
    title: 'Student Responsibilities',
    summary: 'Discipline, academic integrity, safety, and mutual respect.',
    icon: 'checkmark-done-circle',
    readTime: '4 min read',
    overview:
      'Rights and responsibilities go hand in hand. Practicing integrity, respect, and safety helps build a supportive learning environment for everyone.',
    keyPoints: [
      'Attend classes regularly and uphold campus discipline.',
      'Avoid cheating and plagiarism in academic work.',
      'Respect teachers, peers, and shared school facilities.',
    ],
    actionTips: [
      'Always cite sources in essays and group projects.',
      'Think carefully before posting about classmates or teachers online.',
    ],
  },
];
