// Query all Cocktails records
query cocktails verb=GET {
  api_group = "Event Logs"

  input {
  }

  stack {
    db.query Cocktails {
      return = {type: "list"}
    } as $cocktails
  }

  response = $cocktails
}