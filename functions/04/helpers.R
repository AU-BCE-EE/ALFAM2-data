
blank2na <- function(x) {
  x <- trimws(x)
  x[x %in% ''] <- NA
  x
}

