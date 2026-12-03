# Storage of favorite folders: a plain text file with one path per line.

ff_file <- function() {
  getOption(
    "favfolders.file",
    file.path(tools::R_user_dir("favfolders", "config"), "favorites.txt")
  )
}

# Replace the home directory prefix by "~" so stored paths stay portable.
ff_tilde <- function(path) {
  path <- sub("[/\\\\]+$", "", path)
  home <- sub("[/\\\\]+$", "", path.expand("~"))
  if (nzchar(home) && startsWith(path, home)) {
    rest <- substring(path, nchar(home) + 1L)
    if (!nzchar(rest) || grepl("^[/\\\\]", rest)) path <- paste0("~", rest)
  }
  path
}

ff_list <- function() {
  file <- ff_file()
  if (!file.exists(file)) return(character(0))
  favs <- readLines(file, warn = FALSE)
  favs[nzchar(favs)]
}

ff_add <- function(path = getwd()) {
  path <- ff_tilde(path)
  favs <- ff_list()
  if (path %in% favs) {
    message("Already a favorite: ", path)
    return(invisible(favs))
  }
  file <- ff_file()
  # Create the config directory only when something is first stored.
  dir.create(dirname(file), recursive = TRUE, showWarnings = FALSE)
  favs <- c(favs, path)
  writeLines(favs, file)
  invisible(favs)
}

ff_remove <- function(path) {
  path <- ff_tilde(path)
  favs <- ff_list()
  if (!path %in% favs) {
    message("Not a favorite: ", path)
    return(invisible(favs))
  }
  favs <- favs[favs != path]
  writeLines(favs, ff_file())
  invisible(favs)
}
