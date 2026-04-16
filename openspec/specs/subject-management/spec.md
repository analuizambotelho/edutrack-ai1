# subject-management Specification

## Purpose
TBD - created by archiving change add-subjects. Update Purpose after archive.
## Requirements
### Requirement: Create Subject
The system SHALL allow users to create new subjects with a name and description.

#### Scenario: Successful subject creation
- **WHEN** user provides a valid subject name and description
- **THEN** system creates the subject and returns its details

#### Scenario: Subject creation with duplicate name
- **WHEN** user attempts to create a subject with a name that already exists
- **THEN** system returns an error indicating the name is not unique

### Requirement: List Subjects
The system SHALL allow users to retrieve a list of all subjects.

#### Scenario: Retrieve all subjects
- **WHEN** user requests the list of subjects
- **THEN** system returns all subjects with their details

### Requirement: Get Subject Details
The system SHALL allow users to retrieve details of a specific subject by ID.

#### Scenario: Subject exists
- **WHEN** user requests details for a valid subject ID
- **THEN** system returns the subject details

#### Scenario: Subject does not exist
- **WHEN** user requests details for a non-existent subject ID
- **THEN** system returns a not found error

### Requirement: Update Subject
The system SHALL allow users to update subject name and description.

#### Scenario: Successful update
- **WHEN** user provides valid updates for an existing subject
- **THEN** system updates the subject and returns the updated details

### Requirement: Delete Subject
The system SHALL allow users to delete subjects that are not assigned to any content.

#### Scenario: Delete unused subject
- **WHEN** user requests deletion of a subject not assigned to any content
- **THEN** system deletes the subject

#### Scenario: Delete subject with assignments
- **WHEN** user attempts to delete a subject that is assigned to content
- **THEN** system returns an error indicating the subject cannot be deleted

