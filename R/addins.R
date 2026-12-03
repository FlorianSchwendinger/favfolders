# RStudio addins. They are listed in inst/rstudio/addins.dcf.

ff_pick <- function(title) {
  favs <- ff_list()
  if (length(favs) == 0L) {
    message("No favorite folders saved yet.")
    return(NULL)
  }
  choice <- utils::menu(favs, title = title)
  if (choice == 0L) NULL else favs[choice]
}

addin_jump <- function() {
  path <- ff_pick("Jump to favorite folder")
  if (!is.null(path)) ff_jump(path)
  invisible(path)
}

addin_add <- function() {
  ff_add(getwd())
  message("Added: ", ff_tilde(getwd()))
  invisible(getwd())
}

addin_remove <- function() {
  path <- ff_pick("Remove favorite folder")
  if (!is.null(path)) {
    ff_remove(path)
    message("Removed: ", path)
  }
  invisible(path)
}
