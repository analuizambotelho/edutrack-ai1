// Edit Cocktails record
query "cocktails/{cocktails_id}" verb=PATCH {
  api_group = "Event Logs"

  input {
    int cocktails_id? filters=min:1
    dblink {
      table = "Cocktails"
    }
  }

  stack {
    util.get_raw_input {
      encoding = "json"
      exclude_middleware = false
    } as $raw_input
  
    db.patch Cocktails {
      field_name = "id"
      field_value = $input.cocktails_id
      data = `$input|pick:($raw_input|keys)`|filter_null|filter_empty_text
    } as $cocktails
  }

  response = $cocktails
}