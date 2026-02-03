# AI-CONTEXT.md
#
# Template from: AI-DEVELOPMENT-PLANNING-GUIDE.md — Phase 7: AI-Ready Documentation
# This is a filled-out example for a new project called "TaskFlow".
# Use this as a reference when writing your own AI-CONTEXT.md.

## Project Overview
TaskFlow is a collaborative task management application for small teams (5-20 people). It provides a simple way to create, assign, and track tasks without the complexity of enterprise tools.

Built with React 18 + TypeScript frontend, Express.js + TypeScript backend, and PostgreSQL database.

## Quick Facts
- **Type:** Full-stack web application
- **Users:** Team managers and team members
- **Scale:** Up to 50 concurrent users per team
- **Data:** Tasks, teams, users, comments

## Technology Stack

### Frontend
- React 18 with TypeScript (strict mode)
- Tailwind CSS for styling
- Zustand for state management
- TanStack Query for server state
- React Hook Form for forms
- Vitest + React Testing Library for tests

### Backend
- Node.js 20 LTS
- Express.js 4.x with TypeScript
- Prisma ORM for database
- Zod for validation
- JWT for authentication
- Jest for tests

### Database
- PostgreSQL 15
- Key tables: users, teams, tasks, comments, invites

## Project Structure
```
taskflow/
├── frontend/
│   ├── src/
│   │   ├── components/       # Reusable UI components
│   │   │   ├── ui/           # Base components (Button, Input, etc.)
│   │   │   └── features/     # Feature-specific components
│   │   ├── pages/            # Route pages
│   │   ├── hooks/            # Custom React hooks
│   │   ├── services/         # API client functions
│   │   ├── stores/           # Zustand stores
│   │   ├── types/            # TypeScript types
│   │   ├── utils/            # Helper functions
│   │   └── App.tsx
│   ├── tests/
│   └── package.json
├── backend/
│   ├── src/
│   │   ├── routes/           # Express route definitions
│   │   ├── controllers/      # Request handlers
│   │   ├── services/         # Business logic
│   │   ├── repositories/     # Database access
│   │   ├── middleware/       # Express middleware
│   │   ├── schemas/          # Zod validation schemas
│   │   ├── types/            # TypeScript types
│   │   ├── utils/            # Helper functions
│   │   └── index.ts
│   ├── prisma/
│   │   └── schema.prisma
│   ├── tests/
│   └── package.json
└── docs/
```

## Coding Conventions

### TypeScript
- Strict mode enabled
- Explicit return types on functions
- Interfaces for object shapes (not types)
- No `any` - use `unknown` if needed

### Naming
| Item | Convention | Example |
|------|------------|---------|
| Files | kebab-case | `task-service.ts` |
| Components | PascalCase | `TaskCard.tsx` |
| Functions | camelCase | `createTask()` |
| Constants | UPPER_SNAKE | `MAX_TITLE_LENGTH` |
| Types/Interfaces | PascalCase | `TaskStatus` |
| Database tables | snake_case | `task_comments` |
| API endpoints | kebab-case | `/api/tasks/:id` |

### File Organization
- One component per file
- Co-locate tests: `Component.tsx` + `Component.test.tsx`
- Co-locate styles: `Component.tsx` + `Component.module.css`
- Index files for public exports

## Key Patterns

### API Response Format
```typescript
// Always use this format
interface ApiResponse<T> {
  success: boolean;
  data?: T;
  error?: {
    code: string;
    message: string;
    details?: Array<{ field: string; message: string }>;
  };
  meta?: {
    requestId: string;
  };
}
```

### Error Handling (Backend)
```typescript
// Use AppError for expected errors
import { AppError } from '@/utils/errors';

// In services
if (!task) {
  throw new AppError('NOT_FOUND', 'Task not found', 404);
}

// In controllers
export async function createTask(req: Request, res: Response, next: NextFunction) {
  try {
    const task = await taskService.create(req.body, req.user);
    res.status(201).json({ success: true, data: task });
  } catch (error) {
    next(error); // Error middleware handles it
  }
}
```

### React Components
```typescript
// Always use this structure
interface TaskCardProps {
  task: Task;
  onEdit?: (task: Task) => void;
  className?: string;
}

export function TaskCard({ task, onEdit, className }: TaskCardProps) {
  // Hooks first
  const [isHovered, setIsHovered] = useState(false);

  // Derived state
  const isOverdue = task.dueDate && isPast(task.dueDate);

  // Event handlers
  const handleClick = () => {
    onEdit?.(task);
  };

  // Render
  return (
    <div className={cn('task-card', className)} onClick={handleClick}>
      {/* ... */}
    </div>
  );
}
```

### Data Fetching (Frontend)
```typescript
// Use TanStack Query
import { useQuery, useMutation, useQueryClient } from '@tanstack/react-query';

// Queries
export function useTasks(filters: TaskFilters) {
  return useQuery({
    queryKey: ['tasks', filters],
    queryFn: () => taskService.list(filters),
  });
}

// Mutations with optimistic updates
export function useCreateTask() {
  const queryClient = useQueryClient();

  return useMutation({
    mutationFn: taskService.create,
    onMutate: async (newTask) => {
      // Optimistic update
      await queryClient.cancelQueries({ queryKey: ['tasks'] });
      const previous = queryClient.getQueryData(['tasks']);
      queryClient.setQueryData(['tasks'], (old) => [...old, newTask]);
      return { previous };
    },
    onError: (err, newTask, context) => {
      // Rollback on error
      queryClient.setQueryData(['tasks'], context.previous);
    },
    onSettled: () => {
      queryClient.invalidateQueries({ queryKey: ['tasks'] });
    },
  });
}
```

### Validation (Backend)
```typescript
// schemas/task.schema.ts
import { z } from 'zod';

export const createTaskSchema = z.object({
  title: z.string().min(1).max(200),
  description: z.string().max(10000).optional(),
  priority: z.enum(['low', 'medium', 'high', 'urgent']).default('medium'),
  dueDate: z.string().datetime().optional(),
  assignedTo: z.string().uuid().optional(),
});

export type CreateTaskInput = z.infer<typeof createTaskSchema>;

// In route
router.post('/tasks',
  authMiddleware,
  validate(createTaskSchema),
  taskController.create
);
```

## Key Files Reference

### Backend
- Entry point: `backend/src/index.ts`
- Routes index: `backend/src/routes/index.ts`
- Prisma schema: `backend/prisma/schema.prisma`
- Auth middleware: `backend/src/middleware/auth.ts`
- Error handler: `backend/src/middleware/error.ts`

### Frontend
- Entry point: `frontend/src/main.tsx`
- App routes: `frontend/src/App.tsx`
- API client: `frontend/src/services/api.ts`
- Auth store: `frontend/src/stores/authStore.ts`
- Type definitions: `frontend/src/types/index.ts`

## Current Implementation Status

### Completed
- [x] User authentication (login, register, logout)
- [x] Team creation and management
- [x] User invitation system
- [x] Basic UI components (Button, Input, Modal, etc.)

### In Progress
- [ ] Task CRUD operations
- [ ] Task board view

### Planned
- [ ] Team dashboard
- [ ] Email notifications
- [ ] Task comments

## Common AI Prompts for This Project

### Creating an API Endpoint
```
Create an Express route handler for [METHOD] /api/[path].

Follow these project conventions:
- Use authMiddleware for protected routes
- Validate input with Zod (schema in schemas/[name].schema.ts)
- Use service layer for business logic
- Return { success: true, data: ... } format
- Handle errors with next(error)

Reference: backend/src/routes/auth.routes.ts
```

### Creating a React Component
```
Create a React component called [Name].

Props: [list props]

Follow these project conventions:
- TypeScript with explicit interface for props
- Tailwind CSS for styling
- Use cn() utility for conditional classes
- Include loading and error states if data-fetching
- Add data-testid for testing

Reference: frontend/src/components/features/TaskCard.tsx
```

### Writing Tests
```
Write tests for [function/component].

Follow these project conventions:
- Use Vitest for backend, Vitest + RTL for frontend
- Test file: [name].test.ts(x) next to source file
- Include happy path, edge cases, and error cases
- Use fixtures from tests/fixtures/

Reference: backend/src/services/__tests__/task.service.test.ts
```
