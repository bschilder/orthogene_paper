## Load orthogene for the benchmarks.
##
## Uses the installed package. To use the source code in a local folder instead,
## set the environment variable ORTHOGENE_PATH to that folder.
local({
    path <- Sys.getenv("ORTHOGENE_PATH")
    if (nzchar(path)) {
        devtools::load_all(path, quiet = TRUE)
    } else {
        library(orthogene)
    }
    ## Earlier versions have bugs that change the results
    if (utils::packageVersion("orthogene") < "1.21.1") {
        stop("The benchmarks need orthogene 1.21.1 or later.")
    }
})
