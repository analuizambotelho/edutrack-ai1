// Lessons table for educational content
table Lessons {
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
    text content? filters=trim
  }

  index = [
    {type: "primary", field: [{name: "id"}]}
    {type: "btree", field: [{name: "created_at", op: "desc"}]}
    {type: "btree", field: [{name: "title"}]}
  ]
}