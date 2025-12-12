library(DBI)

redshift <- dbConnect(
  RPostgres::Postgres(), 
  host = Sys.getenv("REDSHIFT_HOST"),
  dbname = Sys.getenv("REDSHIFT_NAME"),
  user = Sys.getenv("REDSHIFT_USER"),
  password = Sys.getenv("REDSHIFT_PASSWORD"),
  port = as.integer(Sys.getenv("REDSHIFT_PORT"))
)

# Query christmas Sherlock customers with pay later transactions ----
query_xmas_sherlock_customers_plt <- function(conn) {
  # Read SQL query
  query_template <- readLines("query/get_customers.sql") |>
    paste(collapse = "\n")

  # Format customer ids
  sherlock_xmas_customer_ids <- sherlock_xmas_customers |>
    pull(customer_id) |>
    paste0("'", x = _, "'") |>
    paste(collapse = ", ")

  # Populate query with customer ids
  get_customers_query <- glue::glue(query_template, customer_ids = sherlock_xmas_customer_ids)

  data <- dbGetQuery(conn, get_customers_query)

  return(data)
}
