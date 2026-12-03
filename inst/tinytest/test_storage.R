options(favfolders.file = tempfile(fileext = ".txt"))

# Add then list round-trips, and duplicates are stored once.
a <- tempfile("ff_a")
b <- tempfile("ff_b")
ff_add(a)
expect_message(ff_add(a))
ff_add(b)
expect_equal(ff_list(), c(a, b))

# Remove deletes only the target path.
ff_remove(a)
expect_equal(ff_list(), b)

options(favfolders.file = NULL)
