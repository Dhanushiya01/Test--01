import { STUDENT_RESPONSIBILITIES } from '../data/studentResponsibilities';
import { StudentResponsibility } from '../types';

export const studentResponsibilitiesService = {
  getAll(): StudentResponsibility[] {
    return STUDENT_RESPONSIBILITIES;
  },

  getById(id: string): StudentResponsibility | undefined {
    return STUDENT_RESPONSIBILITIES.find((item) => item.id === id);
  },
};
