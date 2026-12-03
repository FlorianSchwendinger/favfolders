\name{ff_list}
\alias{ff_list}
\alias{ff_add}
\alias{ff_remove}
\title{Manage Favorite Folders}
\description{
  List, add and remove favorite folders. Favorites are stored in a plain
  text file with one path per line. Paths below the home directory are
  stored with a leading \code{~} so the list stays portable.
}
\usage{
ff_list()
ff_add(path = getwd())
ff_remove(path)
}
\arguments{
  \item{path}{a character string giving the folder path.}
}
\details{
  The file defaults to \code{favorites.txt} in
  \code{tools::R_user_dir("favfolders", "config")}. Set
  \code{options(favfolders.file = ...)} to use another file. The directory
  is created on the first call to \code{ff_add}. Adding a path that is
  already stored does nothing.
}
\value{
  \code{ff_list} returns a character vector of the stored paths.
  \code{ff_add} and \code{ff_remove} invisibly return the updated vector.
}
\seealso{\code{\link{ff_jump}}}
\examples{
old <- options(favfolders.file = tempfile(fileext = ".txt"))
ff_add(tempdir())
ff_list()
ff_remove(tempdir())
ff_list()
options(old)
}
