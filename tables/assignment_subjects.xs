// Junction table for many-to-many relationship between assignments and subjects
table AssignmentSubjects {
  auth = false

  schema {
    int id
    timestamp created_at?=now {
      visibility = "private"
    }
  
    int assignment_id
    int subject_id
  }

  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree", field: [{name: "assignment_id"}]}
    {type: "btree", field: [{name: "subject_id"}]}
    {type: "btree", field: [{name: "created_at", op: "desc"}]}
  ]
}