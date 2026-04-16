// Junction table for many-to-many relationship between lessons and subjects
table LessonSubjects {
  auth = false

  schema {
    int id
    timestamp created_at?=now {
      visibility = "private"
    }
  
    int lesson_id
    int subject_id
  }

  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree", field: [{name: "lesson_id"}]}
    {type: "btree", field: [{name: "subject_id"}]}
    {type: "btree", field: [{name: "created_at", op: "desc"}]}
  ]
}