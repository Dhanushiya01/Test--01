import { StudentResponsibility } from '../types';

export const STUDENT_RESPONSIBILITIES: StudentResponsibility[] = [
  {
    id: 'discipline',
    title: 'Discipline',
    subtitle: 'Self-control, punctuality, and following shared campus rules.',
    icon: 'checkmark-done-circle',
    readTime: '3 min read',
    explanation:
      'Discipline means taking ownership of your behavior, managing your time effectively, and respecting rules designed to keep classrooms productive and fair for everyone.',
    examples: [
      'Arriving prepared with required books and materials before class begins.',
      'Following lab, library, and exam hall guidelines without needing reminders.',
      'Keeping phones on silent mode during lectures so peers can focus.',
    ],
  },
  {
    id: 'attendance',
    title: 'Attendance',
    subtitle: 'Consistent presence and timely communication when absent.',
    icon: 'calendar',
    readTime: '3 min read',
    explanation:
      'Regular attendance helps you stay connected with lessons, group discussions, and assessments. It also shows reliability and respect for your teachers and classmates who depend on you.',
    examples: [
      'Attending scheduled classes on time and avoiding unexcused absences.',
      'Notifying teachers in advance when missing class due to illness or emergencies.',
      'Catching up promptly on missed notes and assignments after returning.',
    ],
  },
  {
    id: 'respect-for-teachers',
    title: 'Respect for Teachers',
    subtitle: 'Courteous communication and appreciation for educators.',
    icon: 'people',
    readTime: '3 min read',
    explanation:
      'Teachers invest time and expertise to help students grow. Showing respect means listening attentively, speaking politely even when you disagree, and following constructive feedback.',
    examples: [
      'Raising your hand and waiting for your turn to speak during discussions.',
      'Expressing disagreement calmly and respectfully rather than interrupting.',
      'Thanking educators and staff for guidance, extra help, and support.',
    ],
  },
  {
    id: 'academic-integrity',
    title: 'Academic Integrity',
    subtitle: 'Honesty in exams, essays, research, and group work.',
    icon: 'ribbon',
    readTime: '4 min read',
    explanation:
      'Academic integrity is the commitment to producing honest, original work. Avoiding cheating, plagiarism, and fabrication builds genuine knowledge and earns lasting trust.',
    examples: [
      'Citing books, websites, and articles properly in essays and presentations.',
      'Completing exams independently without copying or using unauthorized aids.',
      'Contributing fairly to team projects and crediting every member’s work.',
    ],
  },
  {
    id: 'campus-safety',
    title: 'Campus Safety',
    subtitle: 'Helping maintain a secure and hazard-free environment.',
    icon: 'medkit',
    readTime: '3 min read',
    explanation:
      'Every student plays a role in campus safety. Following safety protocols, looking out for hazards, and reporting concerns promptly helps protect the entire school community.',
    examples: [
      'Wearing protective gear during science labs and sports activities.',
      'Keeping hallways, stairwells, and emergency exits clear of bags and clutter.',
      'Reporting broken equipment, spills, or suspicious behavior to staff immediately.',
    ],
  },
  {
    id: 'responsible-social-media',
    title: 'Responsible Social Media Usage',
    subtitle: 'Kind, truthful, and privacy-aware behavior online.',
    icon: 'phone-portrait',
    readTime: '4 min read',
    explanation:
      'Digital actions have real-world consequences. Responsible social media use means thinking before posting, protecting others’ privacy, avoiding cyberbullying, and verifying information before sharing.',
    examples: [
      'Asking permission before posting photos or videos of classmates or teachers.',
      'Refusing to forward rumors, hurtful memes, or unverified news.',
      'Keeping personal information and school credentials private on public platforms.',
    ],
  },
  {
    id: 'respect-for-other-students',
    title: 'Respect for Other Students',
    subtitle: 'Empathy, inclusion, and standing against bullying.',
    icon: 'hand-left',
    readTime: '4 min read',
    explanation:
      'Every classmate deserves to feel valued and included. Respecting other students means celebrating diversity, listening to differing viewpoints, and never engaging in harassment or exclusion.',
    examples: [
      'Welcoming new students and making sure no one is left out of group activities.',
      'Handling disagreements with empathy and calm conversation instead of insults.',
      'Speaking up or notifying a trusted adult if you witness bullying.',
    ],
  },
];
