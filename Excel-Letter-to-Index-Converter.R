#### Excel Letter to Index Converter####
excel_to_index <- function(cols) {
  vapply(cols, function(s) {
    nums <- match(strsplit(toupper(s), "")[[1]], LETTERS)
    Reduce(function(acc, n) acc * 26L + n, nums, init = 0L)
  }, integer(1))
}

excel_to_index(c("A","Z","AA","AZ","BA","ZZ","AAA"))
