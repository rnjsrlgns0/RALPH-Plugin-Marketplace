# Specs Directory

This directory contains feature specifications for RALPH to implement.

## How to Write Specs

Each spec file should define a single feature or cohesive set of requirements.

### File Naming

Use descriptive, lowercase names with hyphens:
- `user-authentication.md`
- `payment-integration.md`
- `dashboard-redesign.md`

### Spec Structure

```markdown
# Feature Name

## Overview
Brief description of what this feature does and why it's needed.

## User Stories
- As a [user type], I want to [action] so that [benefit]
- As a [user type], I want to [action] so that [benefit]

## Requirements

### Functional Requirements
1. The system SHALL [requirement]
2. The system SHALL [requirement]
3. Users MUST be able to [requirement]

### Non-Functional Requirements
- Performance: [requirement]
- Security: [requirement]
- Accessibility: [requirement]

## Technical Considerations

### Affected Components
- `src/components/Feature.tsx`
- `src/services/feature.ts`
- `src/types/feature.ts`

### Dependencies
- External: [library/service]
- Internal: [other feature/module]

### API Changes
```typescript
// New endpoint
POST /api/feature
{
  "field": "value"
}
```

## Acceptance Criteria

- [ ] Criterion 1: [specific, testable condition]
- [ ] Criterion 2: [specific, testable condition]
- [ ] Criterion 3: [specific, testable condition]

## Out of Scope

Explicitly list what this spec does NOT cover:
- [Item 1]
- [Item 2]

## Questions/TBD

- [ ] [Open question that needs resolution]
- [ ] [Decision that needs to be made]

## References

- [Link to design doc]
- [Link to related issue]
- [Link to external documentation]
```

## Tips for Good Specs

1. **Be Specific**: Avoid vague requirements like "should be fast"
2. **Be Complete**: Include all edge cases and error conditions
3. **Be Testable**: Each requirement should have clear pass/fail criteria
4. **Be Realistic**: Consider technical constraints and dependencies
5. **Be Prioritized**: Mark must-have vs nice-to-have requirements

## Spec Lifecycle

1. **Draft**: Initial specification, may have open questions
2. **Review**: Ready for team review and feedback
3. **Approved**: Requirements finalized, ready for implementation
4. **In Progress**: Currently being implemented
5. **Complete**: Implementation finished and verified

Add status at the top of each spec:
```markdown
> Status: Approved
> Priority: High
> Estimated Effort: Medium
```

## Example Files

See `example.md` for a complete spec example.
