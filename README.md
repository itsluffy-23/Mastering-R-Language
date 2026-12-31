# Mastering-R-Language

### Introduction

- This 2nd programming assignment will require you to write an R
function that is able to cache potentially time-consuming computations.

- For example, taking the MEAN of a numeric VECTOR is typically a fast
operation. However, for a very LONG vector, it may take too long to
compute the mean, especially if it has to be computed REPEATEDLY (e.g.
in a loop). If the contents of a vector are NOT CHANGING, it may make
sense to CACHE the value of the mean so that when we need it again, it
can be looked up in the cache rather than recomputed.

- In this Programming Assignment you will take advantage of the SCOPING RULES of
the R language and how they can be manipulated to preserve state inside
of an R object.

### Example: Caching the Mean of a Vector -

In this example we introduce the `<<-` operator which can be used to
assign a value to an object in an environment that is different from the
current environment. Below are two functions that are used to create a
SPECIAL object that stores a numeric vector and caches its mean.

The first function, `makeVector` creates a special "vector", which is
really a LIST containing a function to - 

1.  set the value of the vector
2.  get the value of the vector
3.  set the value of the mean
4.  get the value of the mean


<!-- -->

    makeVector <- function(x = numeric()) {   # by default x is empty vector if u dont pass 
    
            m <- NULL  # to store cached mean
            
            set <- function(y) {  # to update vector x 
                    x <<- y  # yaha pe <<- JARURI H TAAKI BAHAR WALA x UPDATE HO 
                    m <<- NULL  # delete old cached mean 
            }
            get <- function(){  # returns vector x 
                x
            }
            
            setmean <- function(mean) m <<- mean    # outer environment ke m ko update karega BCOZ <<- 
            getmean <- function() m
            
            list(set = set, 
                 get = get,   
                 setmean = setmean,
                 getmean = getmean 
            ) # this fn returns this list
    }




The following function CALCULATES THE MEAN of the special "vector"
created with the above function. However, it first checks to see if the
mean has already been calculated. If so, it `get`s the mean from the
cache and skips the computation. Otherwise, it calculates the mean of
the data and sets the value of the mean in the cache via the `setmean`
function.

    cachemean <- function(x, ...) {      # ... = additional args 
            m <- x$getmean()
            
            if(!is.null(m)) {    # check if cached
                    message("getting cached data")
                    return(m)
            }
            
            data <- x$get()
            m <- mean(data, ...)  # addition args yaha tak pass hogye
            x$setmean(m)
            m   # return (m)
    }

### Coursera Assignment: Caching the INVERSE of a Matrix -  

Matrix inversion is usually a costly computation and there may be some
benefit to caching the inverse of a matrix rather than computing it
repeatedly (there are also alternatives to matrix inversion that we will
not discuss here). Your assignment is to write a pair of functions that
cache the inverse of a matrix.

Write the following functions:

1.  `makeCacheMatrix`: This function creates a special "matrix" object
    that can cache its inverse.
    
2.  `cacheSolve`: This function computes the INVERSE of the special
    "matrix" returned by `makeCacheMatrix` above. If the inverse has
    already been calculated (and the matrix has not changed), then
    `cacheSolve` should retrieve the inverse from the cache.

Computing the inverse of a square matrix can be done with the `solve`
function in R. For example, if `X` is a square invertible matrix, then
`solve(X)` returns its inverse.

For this assignment, assume that the matrix supplied is always
invertible.
