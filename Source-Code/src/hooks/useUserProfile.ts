import { useState } from 'react';
import { userProfileStorage } from '../services';
import { UserProfile } from '../types';

const EMAIL_REGEX = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

export function useUserProfile() {
  const [profile, setProfile] = useState<UserProfile>(() =>
    userProfileStorage.load(),
  );
  const [nameInput, setNameInput] = useState(profile.name);
  const [emailInput, setEmailInput] = useState(profile.email);
  const [avatarId, setAvatarId] = useState(profile.avatarId);
  const [isEditing, setIsEditing] = useState(false);
  const [errors, setErrors] = useState<{ name?: string; email?: string }>({});
  const [savedMessage, setSavedMessage] = useState('');

  const startEditing = () => {
    setNameInput(profile.name);
    setEmailInput(profile.email);
    setAvatarId(profile.avatarId);
    setErrors({});
    setSavedMessage('');
    setIsEditing(true);
  };

  const cancelEditing = () => {
    setErrors({});
    setIsEditing(false);
  };

  const saveProfile = () => {
    const trimmedName = nameInput.trim();
    const trimmedEmail = emailInput.trim();
    const nextErrors: { name?: string; email?: string } = {};

    if (trimmedName.length < 2) {
      nextErrors.name = 'Name must be at least 2 characters.';
    }
    if (!EMAIL_REGEX.test(trimmedEmail)) {
      nextErrors.email = 'Please enter a valid email address.';
    }

    if (Object.keys(nextErrors).length > 0) {
      setErrors(nextErrors);
      return false;
    }

    const updated: UserProfile = {
      name: trimmedName,
      email: trimmedEmail,
      avatarId,
    };
    setProfile(updated);
    userProfileStorage.save(updated);
    setErrors({});
    setIsEditing(false);
    setSavedMessage('Profile saved locally.');
    return true;
  };

  return {
    profile,
    nameInput,
    setNameInput,
    emailInput,
    setEmailInput,
    avatarId,
    setAvatarId,
    isEditing,
    errors,
    savedMessage,
    startEditing,
    cancelEditing,
    saveProfile,
  };
}
