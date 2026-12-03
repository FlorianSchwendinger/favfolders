\name{ff_jump}
\alias{ff_jump}
\title{Jump to a Folder}
\description{
  Set the working directory to a folder and, when running inside
  'RStudio', move the Files pane there as well.
}
\usage{
ff_jump(path)
}
\arguments{
  \item{path}{a character string giving the folder path. A leading
    \code{~} is expanded.}
}
\value{
  The previous working directory, invisibly.
}
\seealso{\code{\link{ff_list}}}
\examples{
old <- ff_jump(tempdir())
getwd()
setwd(old)
}
