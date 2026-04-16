// Get Cocktails record
query "cocktails/{cocktails_id}" verb=GET {
  api_group = "Event Logs"

  input {
    int cocktails_id? filters=min:1
  }

  stack {
    db.get Cocktails {
      field_name = "id"
      field_value = $input.cocktails_id
    } as $cocktails
  
    precondition ($cocktails != null) {
      error_type = "notfound"
      error = "Not Found."
    }
  }

  response = $cocktails
}