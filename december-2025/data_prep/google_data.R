library(readr)
library(dplyr)
library(googledrive)
library(googlesheets4)

# Customer list that got the increase ----
read_sherlock_xmas_customers <- function(drive_dir) {
  # Get and download from Google Drive
  drive_ls(drive_dir, type = "csv") |>
    pull(id) |>
    drive_download(
      path = "data/sherlock_xmas_customers.csv",
      overwrite = TRUE
    )
  
  data <- read_csv("data/sherlock_xmas_customers.csv")
  
  return(data)
}

# All customers included in the Sherlock run ----
read_sherlock_run <- function(gsheets_link) {
  read_sheet(gsheets_link, sheet = "Borrower Details")
}

# Apply all functions ----
read_google_stored_data <- function() {
  list(
    sherlock_run = read_sherlock_run("https://docs.google.com/spreadsheets/d/1E0JxyEuBUSMWss2IR-LiBXBnwiYR6kN95xaP3ZTgsmo"),
    sherlock_xmas_customers = read_sherlock_xmas_customers("kasuki/2025-11-sherlock-seasonal-xmas/")
  )
}
