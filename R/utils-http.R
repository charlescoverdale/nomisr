## Every request to the Nomis API goes through these helpers, so that a
## network failure, a timeout or an HTTP error ends in one informative error
## rather than a parser failure further down.

# Send a GET request with a timeout. No custom user agent: the Nomis API
# resets connections from one when requests arrive in quick succession.
# A failed connection becomes an informative error. HTTP errors also become errors unless
# `check_status = FALSE`, so callers can inspect the response themselves.
nomis_http_get <- function(url, check_status = TRUE) {
  resp <- tryCatch(
    httr::GET(
      url,
      httr::timeout(getOption("nomisr.timeout", 60))
    ),
    error = function(e) {
      stop(
        "Could not reach the Nomis API: ", conditionMessage(e), "\n",
        "Check your internet connection, or try again later.",
        call. = FALSE
      )
    }
  )

  if (check_status && httr::http_error(resp)) {
    stop(
      "Nomis API request failed with status ", httr::status_code(resp),
      call. = FALSE
    )
  }

  resp
}

# Parse the JSON body of a response.
nomis_parse_json <- function(resp) {
  jsonlite::fromJSON(
    httr::content(resp, as = "text", encoding = "UTF-8"),
    flatten = TRUE
  )
}

# Fetch a JSON document.
nomis_get_json <- function(url) {
  nomis_parse_json(nomis_http_get(url))
}

# Fetch an SDMX-ML document and parse it with rsdmx.
nomis_get_sdmx <- function(url) {
  resp <- nomis_http_get(url)
  tmp <- tempfile(fileext = ".xml")
  on.exit(unlink(tmp), add = TRUE)
  writeBin(httr::content(resp, as = "raw"), tmp)
  rsdmx::readSDMX(tmp, isURL = FALSE)
}
