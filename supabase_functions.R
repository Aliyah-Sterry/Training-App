# supabase_functions.R
# Helpers for Supabase Storage (public bucket) + PostgREST, using httr2/jsonlite
 
# deps: install.packages(c("httr2","jsonlite"))
library(httr2)
library(jsonlite)
 
`%||%` <- function(x, y) if (is.null(x) || length(x) == 0 || (is.character(x) && !nzchar(x))) y else x
 
.sb <- new.env(parent = emptyenv())
 
sb_init <- function() {
  .sb$url  <- Sys.getenv("SUPABASE_URL")
  .sb$anon <- Sys.getenv("SUPABASE_ANON_KEY")
  if (!nzchar(.sb$url) || !nzchar(.sb$anon)) {
    stop("Set SUPABASE_URL and SUPABASE_ANON_KEY in .Renviron / server env.")
  }
  invisible(TRUE)
}
 
# URL-encode a full object path (handles spaces, etc.)
sb_urlencode <- function(path) {
  # encode reserved chars too so "A B.pdf" -> "A%20B.pdf"
  utils::URLencode(path, reserved = TRUE)
}
 
# Build a public URL for an object in a PUBLIC bucket
sb_public_url <- function(bucket, object_name) {
  sb_init()
  paste0(.sb$url, "/storage/v1/object/public/", bucket, "/", sb_urlencode(object_name))
}
 
# List objects in a bucket (optionally under a prefix)
# Returns a data.frame with at least a 'name' column
sb_list_objects <- function(bucket, prefix = NULL, limit = 1000, search = NULL) {
  sb_init()
  body <- list(prefix = prefix %||% "", limit = limit, offset = 0, sortBy = list(column = "name", order = "asc"))
  if (!is.null(search)) body$search <- search
 
  req <- request(paste0(.sb$url, "/storage/v1/object/list/", bucket)) |>
    req_headers(
      apikey        = .sb$anon,
      Authorization = paste("Bearer", .sb$anon),
      `Content-Type` = "application/json"
    ) |>
    req_body_json(body)
 
  resp <- req_perform(req)
  out  <- resp_body_json(resp, simplifyVector = TRUE)
  # 'out' is a list; coerce to data.frame if needed
  if (is.data.frame(out)) out else as.data.frame(out)
}
 
# Find the first object whose name matches a pattern (case-insensitive)
sb_first_match <- function(bucket, pattern, objects_df = NULL) {
  objects_df <- objects_df %||% sb_list_objects(bucket)
  if (!nrow(objects_df)) return(NA_character_)
  hits <- which(grepl(pattern, objects_df$name, ignore.case = TRUE))
  if (length(hits)) objects_df$name[hits[1]] else NA_character_
}
 
# Convenience: given friendly titles or expected basenames, produce URLs
# titles_or_patterns can be full filenames (e.g. "My Doc.pdf") or partial patterns
sb_links_by_titles <- function(bucket, titles_or_patterns) {
  objs <- sb_list_objects(bucket)
  found_names <- vapply(
    titles_or_patterns,
    function(t) {
      # try exact with/without .pdf, then pattern match
      exacts <- c(t, paste0(t, ".pdf"))
      idx <- which(tolower(objs$name) %in% tolower(exacts))
      if (length(idx) == 0) {
        sb_first_match(bucket, t, objects_df = objs)
      } else {
        objs$name[idx[1]]
      }
    },
    character(1)
  )
 
  urls <- ifelse(is.na(found_names), NA_character_, vapply(found_names, \(n) sb_public_url(bucket, n), character(1)))
 
  data.frame(
    title = titles_or_patterns,
    object_name = found_names,
    url = urls,
    found = !is.na(found_names),
    stringsAsFactors = FALSE
  )
}