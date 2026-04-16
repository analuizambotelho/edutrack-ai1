// Assignments table for educational tasks
table Assignments {
  auth = false

  schema {
    int id
    timestamp created_at?=now {
      visibility = "private"
    }
  
    timestamp updated_at?=now {
      visibility = "private"
    }
  
    text title filters=trim
    text description? filters=trim
    text instructions? filters=trim
    timestamp due_date?
  }

  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree", field: [{name: "created_at", op: "desc"}]}
    {type: "btree", field: [{name: "due_date"}]}
    {type: "btree", field: [{name: "title"}]}
  ]
}