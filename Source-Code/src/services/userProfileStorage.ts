import { UserProfile } from '../types';

const STORAGE_KEY = 'learna_user_profile_v1';

export const AVATAR_OPTIONS = [
  { id: 'shield', icon: 'shield-checkmark', label: 'Guardian' },
  { id: 'school', icon: 'school', label: 'Scholar' },
  { id: 'book', icon: 'book', label: 'Reader' },
  { id: 'ribbon', icon: 'ribbon', label: 'Achiever' },
] as const;

export const DEFAULT_USER_PROFILE: UserProfile = {
  name: 'Learna Explorer',
  email: 'explorer@learna.app',
  avatarId: 'shield',
};

let memoryProfile: UserProfile = { ...DEFAULT_USER_PROFILE };

export const userProfileStorage = {
  load(): UserProfile {
    try {
      if (typeof globalThis !== 'undefined' && 'localStorage' in globalThis) {
        const raw = globalThis.localStorage?.getItem(STORAGE_KEY);
        if (raw) {
          return { ...DEFAULT_USER_PROFILE, ...JSON.parse(raw) };
        }
      }
    } catch {
      // Fallback to in-memory store
    }
    return memoryProfile;
  },

  save(profile: UserProfile): void {
    memoryProfile = profile;
    try {
      if (typeof globalThis !== 'undefined' && 'localStorage' in globalThis) {
        globalThis.localStorage?.setItem(STORAGE_KEY, JSON.stringify(profile));
      }
    } catch {
      // Ignore storage errors in restricted environments
    }
  },
};
