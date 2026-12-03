# RStudio addins. They are listed in inst/rstudio/addins.dcf.

# Use the small dialog when shiny is installed and RStudio is running.
# Set options(favfolders.gui = FALSE) to always use the console menu.
ff_use_gui <- function() {
  isTRUE(getOption("favfolders.gui", TRUE)) &&
    rstudioapi::isAvailable() &&
    requireNamespace("shiny", quietly = TRUE)
}

ff_pick <- function(title, button = "OK") {
  favs <- ff_list()
  if (length(favs) == 0L) {
    message("No favorite folders saved yet.")
    return(NULL)
  }
  if (ff_use_gui()) return(ff_pick_gui(favs, title, button))
  choice <- utils::menu(favs, title = title)
  if (choice == 0L) NULL else favs[choice]
}

# A tiny shiny gadget: a list box with an action button and a cancel button.
# Double click or Enter confirms, Escape cancels.
ff_pick_gui <- function(favs, title, button) {
  js <- "
    $(document).on('dblclick', '#path option', function() { $('#ok').click() })
    $(document).on('keydown', function(e) {
      if (e.key === 'Enter') $('#ok').click()
      if (e.key === 'Escape') $('#cancel').click()
    })
    $(function() { $('#path').focus() })
  "
  ui <- shiny::fluidPage(
    shiny::tags$script(shiny::HTML(js)),
    shiny::tags$style(shiny::HTML(
      "#path { font-family: monospace } .btns { margin-top: 8px }"
    )),
    shiny::selectInput(
      "path", NULL, choices = favs, selected = favs[1L],
      selectize = FALSE, size = max(2L, min(length(favs), 12L)), width = "100%"
    ),
    shiny::div(
      class = "btns",
      shiny::actionButton("ok", button, class = "btn-primary"),
      shiny::actionButton("cancel", "Cancel")
    )
  )
  server <- function(input, output, session) {
    shiny::observeEvent(input$ok, shiny::stopApp(input$path))
    shiny::observeEvent(input$cancel, shiny::stopApp(NULL))
    session$onSessionEnded(function() shiny::stopApp(NULL))
  }
  viewer <- shiny::dialogViewer(title, width = 520, height = 380)
  shiny::runGadget(ui, server, viewer = viewer, stopOnCancel = FALSE)
}

addin_jump <- function() {
  path <- ff_pick("Jump to favorite folder", "Jump")
  if (!is.null(path)) ff_jump(path)
  invisible(path)
}

addin_add <- function() {
  ff_add(getwd())
  message("Added: ", ff_tilde(getwd()))
  invisible(getwd())
}

# Choose any folder with the RStudio folder dialog, starting at getwd().
addin_add_folder <- function() {
  if (!rstudioapi::isAvailable()) return(addin_add())
  path <- rstudioapi::selectDirectory("Add favorite folder", path = getwd())
  if (!is.null(path)) {
    ff_add(path)
    message("Added: ", ff_tilde(path))
  }
  invisible(path)
}

addin_remove <- function() {
  path <- ff_pick("Remove favorite folder", "Remove")
  if (!is.null(path)) {
    ff_remove(path)
    message("Removed: ", path)
  }
  invisible(path)
}
