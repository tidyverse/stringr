test_that("word extraction", {
  expect_equal("walk", word("walk the moon"))
  expect_equal("walk", word("walk the moon", 1))
  expect_equal("moon", word("walk the moon", 3))
  expect_equal("the moon", word("walk the moon", 2, 3))
})

test_that("words past end return NA", {
  expect_equal(word("a b c", 4), NA_character_)
})

test_that("negative parameters", {
  expect_equal("moon", word("walk the moon", -1, -1))
  expect_equal("walk the moon", word("walk the moon", -3, -1))
  expect_equal("walk the moon", word("walk the moon", -5, -1))
})

test_that("word() preserves names", {
  x <- c(C = "3", B = "2", A = "1")
  expect_equal(names(word(x, 1)), names(x))
})

test_that("first word stops at the first space or the end of the string", {
  x <- c(a = "one  two", b = " leading", c = "café", d = "", e = NA_character_)
  expect_identical(
    word(x),
    c(a = "one", b = "", c = "café", d = "", e = NA_character_)
  )
  expect_identical(word(x, 1), word(x, rep(1, length(x))))
  expect_identical(word(c("a-b", "-c", "d"), 1, sep = "-"), c("a", "", "d"))
  expect_identical(word("one.two", sep = fixed(".")), "one")
  expect_identical(word("abc", sep = "(?=b)"), "a")
  expect_identical(word(character()), character())
})
