import { STUDENT_RIGHTS } from '../data/studentRights';
import { StudentRightTopic } from '../types';

export const studentRightsService = {
  getAll(): StudentRightTopic[] {
    return STUDENT_RIGHTS;
  },

  getById(id: string): StudentRightTopic | undefined {
    return STUDENT_RIGHTS.find((item) => item.id === id);
  },
};
