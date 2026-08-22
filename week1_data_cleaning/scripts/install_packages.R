options(repos = c(CRAN = "https://cloud.r-project.org"))
pkgs <- c("ggplot2", "dplyr", "tidyr", "corrplot", "scales")
for (p in pkgs) {
  if (!requireNamespace(p, quietly = TRUE)) {
    tryCatch(install.packages(p), error = function(e) message("Failed: ", p))
  }
}
