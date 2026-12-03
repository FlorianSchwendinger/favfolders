ff_jump <- function(path) {
  full <- path.expand(path)
  if (!dir.exists(full)) {
    stop("Folder does not exist: ", path, call. = FALSE)
  }
  old <- setwd(full)
  if (rstudioapi::isAvailable()) rstudioapi::filesPaneNavigate(full)
  invisible(old)
}
