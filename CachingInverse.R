makeCacheMatrix <- function(m = matrix()){
    inv <- NULL 
    
    setmatrix <- function(newMatrix){
        m <<- newMatrix 
        inv <<- NULL # clear old inv 
    }
    
    getmatrix <- function() m 
    
    setinv <- function(inverse){
        inv <<- inverse # use <<- ONLY 
    }
    
    getinv <- function() inv 
    
    list(set = setmatrix ,
        get = getmatrix,
        setinv = setinv , 
        getinv = getinv
    )  # makeCacheMatrix() fn returns this list , taaki hum chaaro fn's use kr paaye
}


cacheSolve <- function(x , ...){
    i <- x$getinv() 
    
    if( ! is.null(i) ){   
        message("Already present in cache yeh lo ji!")
        return (i)
    }
    
    # calculate krna pdega bcoz not in cache
    data <- x$get()
    inverse <- solve(data , ...)  # additional arguments aage tak paas ho ske 
    
    x$setinv(inverse)
    return (inverse)
}
