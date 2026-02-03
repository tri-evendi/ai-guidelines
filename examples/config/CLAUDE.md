# CLAUDE.md - Project Context for Claude Code

<!-- Template from AI-CODING-AGENT-GUIDE.md — Project Configuration Files -->
<!-- Copy this file to the root of your project and customize the placeholders -->

## Project Overview
This is a [type] application built with [stack].

## Architecture
[Brief architecture description]

## Commands
- Build: `npm run build`
- Test: `npm test`
- Lint: `npm run lint`
- Dev server: `npm run dev`

## Code Patterns
- Use TypeScript strict mode
- Follow existing patterns in src/components for new components
- API routes go in src/api/
- Use Zod for validation
- Use React Query for data fetching

## Rules
- NEVER modify .env files
- ALWAYS run tests before committing
- ALWAYS use existing UI components from src/components/ui/
- Follow the existing error handling pattern in src/lib/errors.ts
- Database migrations must include both up and down
