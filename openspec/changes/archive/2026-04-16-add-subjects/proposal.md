## Why

The EduTrack AI application currently lacks the ability to organize educational content by subjects or courses. Adding subjects functionality will enable better categorization and tracking of learning materials, allowing users to group lessons, assignments, and progress by subject areas.

## What Changes

- Add a new "subjects" table to store subject information
- Create API endpoints for CRUD operations on subjects
- Add subject relationships to existing tables (e.g., lessons, assignments)
- Update frontend to display and manage subjects

## Capabilities

### New Capabilities
- `subject-management`: Core functionality for creating, reading, updating, and deleting subjects
- `subject-assignment`: Ability to assign subjects to lessons and other educational content

### Modified Capabilities
<!-- No existing capabilities are being modified at the spec level -->

## Impact

- Database: New subjects table and foreign key relationships
- APIs: New subject management endpoints
- Frontend: Subject selection and display components
- User Experience: Improved organization of educational content