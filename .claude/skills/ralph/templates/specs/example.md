# User Profile Settings

> Status: Approved
> Priority: High
> Estimated Effort: Medium

## Overview

Allow users to customize their profile settings including display name, avatar, notification preferences, and privacy settings.

## User Stories

- As a user, I want to update my display name so that other users see my preferred name
- As a user, I want to upload a profile picture so that my account feels personalized
- As a user, I want to control my notification settings so that I only receive relevant alerts
- As a user, I want to manage my privacy settings so that I control who sees my information

## Requirements

### Functional Requirements

1. Users SHALL be able to update their display name (max 50 characters)
2. Users SHALL be able to upload a profile avatar (JPEG, PNG, max 5MB)
3. Users SHALL be able to toggle email notifications on/off
4. Users SHALL be able to set profile visibility (public/private/friends-only)
5. The system SHALL validate all inputs before saving
6. The system SHALL show success/error feedback after save attempts

### Non-Functional Requirements

- **Performance**: Settings page SHALL load within 2 seconds
- **Security**: Avatar uploads SHALL be scanned for malware
- **Accessibility**: All form fields SHALL have proper labels and ARIA attributes
- **Mobile**: Settings SHALL be fully functional on mobile devices

## Technical Considerations

### Affected Components

- `src/components/settings/ProfileSettings.tsx` (new)
- `src/components/settings/AvatarUpload.tsx` (new)
- `src/components/settings/NotificationSettings.tsx` (new)
- `src/services/user.ts` (modify)
- `src/types/user.ts` (modify)

### Dependencies

- External: AWS S3 for avatar storage
- External: Image processing library (sharp)
- Internal: Authentication module

### API Changes

```typescript
// Update profile
PUT /api/user/profile
{
  "displayName": "string",
  "visibility": "public" | "private" | "friends"
}

// Upload avatar
POST /api/user/avatar
Content-Type: multipart/form-data
{
  "file": File
}
Response: { "avatarUrl": "string" }

// Update notification preferences
PUT /api/user/notifications
{
  "emailNotifications": boolean,
  "pushNotifications": boolean,
  "marketingEmails": boolean
}
```

### Database Changes

```sql
ALTER TABLE users ADD COLUMN visibility VARCHAR(20) DEFAULT 'public';
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
```

## Acceptance Criteria

- [ ] User can change display name and see it reflected immediately
- [ ] User can upload avatar image up to 5MB
- [ ] Invalid file types show clear error message
- [ ] Notification toggles persist after page refresh
- [ ] Privacy settings affect profile visibility to other users
- [ ] All form inputs have validation with error messages
- [ ] Mobile layout is usable on 320px width screens
- [ ] Screen reader can navigate all form controls

## Out of Scope

- Account deletion (separate spec)
- Two-factor authentication settings (separate spec)
- Connected accounts (OAuth) management
- Email change (requires verification flow)

## Questions/TBD

- [x] ~~What image sizes should we generate for avatars?~~ → 64px, 128px, 256px
- [ ] Should we allow animated GIFs for avatars?
- [ ] What's the retention policy for old avatars?

## References

- [Design mockup](https://figma.com/...)
- [Issue #234](https://github.com/...)
- [AWS S3 Upload Guide](https://docs.aws.amazon.com/...)
