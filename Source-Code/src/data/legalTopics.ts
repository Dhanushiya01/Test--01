import { LegalTopic } from '../types';

export const LEGAL_TOPICS: LegalTopic[] = [
  {
    id: 'fundamental-rights',
    title: 'Fundamental Rights',
    category: 'Constitutional Law',
    summary: 'Core freedoms and protections guaranteed to every citizen.',
    icon: 'shield-checkmark',
    readTime: '5 min read',
    keyPoints: [
      'Right to equality before the law and equal protection.',
      'Freedom of speech, expression, and peaceful assembly.',
      'Protection against arbitrary arrest and unlawful detention.',
    ],
  },
  {
    id: 'consumer-protection',
    title: 'Consumer Protection',
    category: 'Everyday Rights',
    summary: 'Know how to dispute defective goods and unfair trade practices.',
    icon: 'cart',
    readTime: '4 min read',
    keyPoints: [
      'Always keep receipts, invoices, and warranty cards.',
      'You have the right to clear pricing and accurate product information.',
      'Unresolved complaints can be escalated to consumer forums.',
    ],
  },
  {
    id: 'cyber-law',
    title: 'Cyber Law & Online Safety',
    category: 'Digital Rights',
    summary: 'Protect your identity, privacy, and data in the digital world.',
    icon: 'lock-closed',
    readTime: '6 min read',
    keyPoints: [
      'Online harassment, phishing, and identity theft are punishable offenses.',
      'Report financial fraud immediately to your bank and cybercrime portal.',
      'Review privacy policies before granting sensitive app permissions.',
    ],
  },
  {
    id: 'workplace-rights',
    title: 'Workplace Rights',
    category: 'Employment Law',
    summary: 'Essential rules on fair pay, safe environments, and leave policies.',
    icon: 'briefcase',
    readTime: '5 min read',
    keyPoints: [
      'Employees are entitled to written terms of employment and timely wages.',
      'Workplace harassment is prohibited under statutory protections.',
      'Check local regulations regarding overtime, notice periods, and benefits.',
    ],
  },
  {
    id: 'tenant-rights',
    title: 'Tenant & Housing Rights',
    category: 'Property Law',
    summary: 'Understand lease agreements, security deposits, and eviction rules.',
    icon: 'home',
    readTime: '4 min read',
    keyPoints: [
      'Always sign a written rental agreement specifying rent and deposit terms.',
      'Landlords must provide reasonable notice before entering the premises.',
      'Document property condition at move-in to avoid deposit disputes.',
    ],
  },
  {
    id: 'traffic-safety',
    title: 'Traffic & Road Safety',
    category: 'Public Law',
    summary: 'Key road rules, required documents, and rights during checks.',
    icon: 'car',
    readTime: '3 min read',
    keyPoints: [
      'Carry a valid driving license, registration, and insurance documents.',
      'Digital copies of official documents are accepted in many jurisdictions.',
      'Always request an official receipt when paying any traffic fine.',
    ],
  },
];
