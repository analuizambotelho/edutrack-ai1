// Delete Cocktails record.
query "cocktails/{cocktails_id}" verb=DELETE {
  api_group = "Event Logs"

  input {
    int cocktails_id? filters=min:1
  }

  stack {
    db.del Cocktails {
      field_name = "id"
      field_value = $input.cocktails_id
    }
  }

  response = null
}