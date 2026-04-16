## Context

The EduTrack AI application needs to organize educational content by subjects/courses. Currently, there is no way to categorize lessons, assignments, or track progress by subject areas. This design adds a subjects system that allows users to create subjects and assign them to content.

## Goals / Non-Goals

**Goals:**
- Provide a flexible subject management system
- Enable assignment of subjects to lessons and assignments
- Support hierarchical organization (future extension)
- Maintain data integrity and performance

**Non-Goals:**
- Complex subject hierarchies (keep it flat for now)
- Subject-specific analytics (basic tracking only)
- Integration with external curriculum standards
- Multi-language subject names

## Decisions

### Database Schema
- **Decision**: Create a `subjects` table with `id`, `name`, `description`, `created_at`, `updated_at`
- **Rationale**: Simple schema that can be extended later. UUID primary key for scalability.
- **Alternatives Considered**: Using existing tables vs dedicated table (chose dedicated for clarity)

### Assignment Model
- **Decision**: Use junction tables for many-to-many relationships (`lesson_subjects`, `assignment_subjects`)
- **Rationale**: Allows multiple subjects per content item and multiple content per subject
- **Alternatives Considered**: Single subject per item (too limiting), JSON arrays (less relational integrity)

### API Design
- **Decision**: RESTful endpoints under `/api/subjects/` with standard CRUD operations
- **Rationale**: Consistent with existing API patterns, easy to understand and test
- **Alternatives Considered**: GraphQL (overkill for this feature), nested resources (more complex)

### Frontend Integration
- **Decision**: Add subject selection components to lesson/assignment forms
- **Rationale**: Minimal disruption to existing UI, reusable components
- **Alternatives Considered**: Separate subject management page (adds navigation complexity)

## Risks / Trade-offs

- **Risk**: Performance impact on content queries with subject joins → **Mitigation**: Add database indexes on foreign keys
- **Risk**: Data migration complexity for existing content → **Mitigation**: Optional subject assignment, phased rollout
- **Risk**: UI clutter with subject selection → **Mitigation**: Optional fields, progressive disclosure

## Migration Plan

1. Deploy database schema changes (new tables, indexes)
2. Deploy API endpoints
3. Update frontend components
4. Enable feature flag for subject assignment
5. **Rollback**: Remove feature flag, API endpoints can be deprecated gracefully

## Open Questions

- Should subjects have a color/category field for UI organization?
- How to handle subject name uniqueness (per user or global)?
- Future: Subject hierarchies or tags system?