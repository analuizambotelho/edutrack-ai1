## 1. Database Schema

- [x] 1.1 Create subjects table with id, name, description, timestamps
- [x] 1.2 Create lesson_subjects junction table
- [x] 1.3 Create assignment_subjects junction table
- [x] 1.4 Add database indexes for performance

## 2. Backend API - Subject Management

- [x] 2.1 Create GET /api/subjects endpoint for listing subjects
- [x] 2.2 Create POST /api/subjects endpoint for creating subjects
- [x] 2.3 Create GET /api/subjects/{id} endpoint for subject details
- [x] 2.4 Create PUT /api/subjects/{id} endpoint for updating subjects
- [x] 2.5 Create DELETE /api/subjects/{id} endpoint for deleting subjects
- [x] 2.6 Add validation for subject name uniqueness
- [x] 2.7 Add validation to prevent deletion of assigned subjects

## 3. Backend API - Subject Assignment

- [x] 3.1 Create POST /api/lessons/{id}/subjects endpoint for assigning subjects to lessons
- [x] 3.2 Create DELETE /api/lessons/{id}/subjects/{subjectId} endpoint for removing subject assignments
- [x] 3.3 Create POST /api/assignments/{id}/subjects endpoint for assigning subjects to assignments
- [x] 3.4 Create DELETE /api/assignments/{id}/subjects/{subjectId} endpoint for removing assignments
- [x] 3.5 Create GET /api/subjects/{id}/content endpoint for listing content by subject

## 4. Frontend Components

- [ ] 4.1 Create SubjectSelector component for choosing subjects
- [ ] 4.2 Create SubjectList component for displaying subjects
- [ ] 4.3 Create SubjectForm component for creating/editing subjects
- [ ] 4.4 Integrate subject selection into lesson creation form
- [ ] 4.5 Integrate subject selection into assignment creation form

## 5. Frontend Pages

- [ ] 5.1 Create subjects management page
- [ ] 5.2 Add subjects filter to lessons list page
- [ ] 5.3 Add subjects filter to assignments list page
- [ ] 5.4 Update lesson detail page to show assigned subjects
- [ ] 5.5 Update assignment detail page to show assigned subjects

## 6. Testing

- [ ] 6.1 Write unit tests for subject CRUD operations
- [ ] 6.2 Write integration tests for subject assignment APIs
- [ ] 6.3 Write frontend component tests for subject selection
- [ ] 6.4 Test end-to-end subject management workflow

## 7. Documentation

- [ ] 7.1 Update API documentation with new endpoints
- [ ] 7.2 Update user guide with subject management features
- [ ] 7.3 Add database migration notes