# AI-CONTEXT.md for Existing Project
#
# Template from: AI-DEVELOPMENT-PLANNING-GUIDE.md — Reverse-Engineering Documentation
# Usage: Fill in the placeholders to document an existing codebase for AI-assisted development.

## Project Overview
[Brief description of what the project does]

## Architecture
```
[ASCII diagram of current architecture]
```

## Directory Structure
```
/src
├── components/      # [What's here and how organized]
├── pages/           # [Routing approach]
├── hooks/           # [Custom hooks pattern]
├── services/        # [API layer]
├── utils/           # [Helpers]
├── types/           # [TypeScript types]
└── [other dirs]     # [Explanation]
```

## Existing Patterns - MUST FOLLOW

### API Calls
```typescript
// Current pattern - ALL new API calls must follow this
export const fetchUser = async (id: string) => {
  const response = await apiClient.get(`/users/${id}`);
  if (!response.ok) throw new ApiError(response);
  return response.data;
};
```

### Components
```typescript
// Current pattern - ALL new components must follow this
interface Props {
  // Always define interface for props
}

export const ComponentName: React.FC<Props> = ({ props }) => {
  // Component logic
  return <div>{/* JSX */}</div>;
};
```

### State Management
```typescript
// Using [Context/Redux/Zustand] - pattern:
[Example code showing current state pattern]
```

## Naming Conventions
- Files: [camelCase/PascalCase/kebab-case]
- Components: [Convention]
- Functions: [Convention]
- Variables: [Convention]
- CSS classes: [Convention]

## Things NOT to Change
- [ ] [Critical pattern that must not be altered]
- [ ] [Legacy code area - why]
- [ ] [Third-party integration - constraints]

## Known Issues and Workarounds
1. **Issue:** [Description]
   **Workaround:** [How it's currently handled]
