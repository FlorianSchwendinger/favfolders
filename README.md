# favfolders

RStudio addin to save favorite folders and jump between them quickly.
Jumping sets the working directory and moves the RStudio Files pane to the folder.

## Installation

```r
install.packages("https://github.com/FlorianSchwendinger/favfolders/archive/refs/heads/main.tar.gz",
                 repos = NULL, type = "source")
```

The package needs `rstudioapi`. Install it first with `install.packages("rstudioapi")` if it is missing.

## Addins

After installation the *Addins* menu in RStudio offers:

- **Jump to favorite folder** - pick a folder from a menu in the console and jump there.
- **Add current directory to favorites** - store the current working directory.
- **Remove favorite** - pick a folder and remove it from the list.

Tip: bind "Jump to favorite folder" to a keyboard shortcut under
*Tools -> Modify Keyboard Shortcuts*.

## Functions

```r
library(favfolders)
ff_add("~/projects/foo")   # store a folder
ff_list()                  # show stored folders
ff_jump("~/projects/foo")  # set working directory and Files pane
ff_remove("~/projects/foo")
```

Favorites live in a plain text file, one path per line, in
`tools::R_user_dir("favfolders", "config")`. Set `options(favfolders.file = "...")`
to use a different file. Paths below the home directory are stored with a leading `~`.
