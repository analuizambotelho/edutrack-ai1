// Add Cocktails record
query cocktails verb=POST {
  api_group = "Event Logs"

  input {
    dblink {
      table = "Cocktails"
    }
  }

  stack {
    db.add Cocktails {
      data = {created_at: "now"}
    } as $cocktails
  }

  response = $cocktails
}