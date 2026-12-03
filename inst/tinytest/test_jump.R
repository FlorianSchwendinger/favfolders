old <- getwd()
dir <- tempfile("ff_dir")
dir.create(dir)

expect_error(ff_jump(file.path(dir, "missing")), "does not exist")

ff_jump(dir)
expect_equal(normalizePath(getwd()), normalizePath(dir))

setwd(old)
