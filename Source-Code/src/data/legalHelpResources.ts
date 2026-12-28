import type { HelpResource } from '../types';

export const LEGAL_HELP_RESOURCES: HelpResource[] = [
  {
    id: 'anti-ragging',
    issue: 'Ragging',
    title: 'National Anti-Ragging Helpline (UGC)',
    description:
      '24x7 toll-free support for students facing ragging, bullying, or harassment in colleges and hostels.',
    guidance:
      'Report incidents confidentially to the helpline and your campus Anti-Ragging Committee. Keep messages, photos, or witness details if available.',
    helpline: '1800-180-5522',
    website: 'https://www.antiragging.in',
    icon: 'warning',
  },
  {
    id: 'cyberbullying',
    issue: 'Cyberbullying & Online Fraud',
    title: 'National Cyber Crime Reporting Portal',
    description:
      'Official Government of India portal to report cyberbullying, online harassment, impersonation, and financial scams.',
    guidance:
      'Preserve screenshots, URLs, and transaction IDs before reporting. For financial fraud, dial 1930 immediately.',
    helpline: '1930',
    website: 'https://cybercrime.gov.in',
    icon: 'shield-checkmark',
  },
  {
    id: 'women-safety',
    issue: 'Harassment & Women Safety',
    title: 'Women Helpline (All India)',
    description:
      'Toll-free support and emergency referral for women experiencing harassment, abuse, or safety threats.',
    guidance:
      'Inside campuses or workplaces, you can also approach the Internal Complaints Committee (ICC) established under the POSH Act.',
    helpline: '181',
    icon: 'people-circle',
  },
  {
    id: 'child-safety',
    issue: 'Child Protection',
    title: 'Childline India (Under 18)',
    description:
      '24x7 emergency helpline for children and students under 18 needing care, safety, or protection.',
    guidance:
      'Any student, teacher, or concerned citizen can call confidentially for immediate assistance.',
    helpline: '1098',
    icon: 'call',
  },
  {
    id: 'emergency',
    issue: 'Immediate Danger',
    title: 'Emergency Response Support System',
    description:
      'Unified pan-India emergency helpline connecting callers to Police, Ambulance, and Fire services.',
    guidance:
      'Use 112 whenever you or someone nearby faces an immediate physical threat or medical emergency.',
    helpline: '112',
    icon: 'call',
  },
  {
    id: 'consumer-help',
    issue: 'Consumer & Fee Disputes',
    title: 'National Consumer Helpline',
    description:
      'Official Government of India helpline for defective goods, e-commerce issues, and unfair trade practices.',
    guidance:
      'Keep your purchase invoice, warranty card, or payment receipt ready when registering a grievance.',
    helpline: '1915',
    website: 'https://consumerhelpline.gov.in',
    icon: 'cart',
  },
  {
    id: 'legal-aid',
    issue: 'Free Legal Aid & Discrimination',
    title: 'NALSA (National Legal Services Authority)',
    description:
      'Provides free legal services and awareness to eligible citizens, including students, women, and disadvantaged groups.',
    guidance:
      'For campus discrimination or formal legal disputes, contact your State or District Legal Services Authority for guidance.',
    website: 'https://nalsa.gov.in',
    icon: 'scale',
  },
];
