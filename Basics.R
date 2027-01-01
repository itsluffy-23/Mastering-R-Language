# age <- 20 mtlb Double BY DEFAULT 
age <- 20L  # L mtlb integer 
price <- 99.5 

print(age)
print(price)

typeof(age)
class(price) # numeric 


# R Vectors - 

v <- c(10,20,30)  # c mtlb COMBINE
print(v)
typeof(v) # double
length(v) # 3

# NOTE - R mai Indexing starts from 1 

print(v[1]) # 10
print(v[0]) # numeric(0) - mtlb EMPTY numeric vector


print(v[-2]) # mtlb everything EXCEPT index 2 

print(v[4]) # NA 
print(v[-4]) # 10 20 30 

print(v[1:2])  # 2 is included 

# Fancy Indexing - 
print(v[c(1,3)])
print(v[-c(1,3)]) 

v[1] <- 100
cat("Modified:", v)


# Vectorized operations
x  <- c(2,4,6)

print(x + 10) 
print(x * 3)
print(x^2)
print(x/2)


z <- c(2, 4, 6, 8)
y <- c(10, 20)  # isko 10,20,10,20 bna dega "RECYCLING" 
print(z + y)


# Good Ones - 
x <- 1:5 
print(x)

seq(from = 2, to = 10, by = 2)
r <- rep(5 , times=4) # 5 5 5 5
print(r[1])


# Boolean - TRUE/FALSE 
b1 <- TRUE
b2 <- FALSE
print(b1==0) 
print(b1+2) # 1+2 = 3 

v <- c(1,2,3,4,5)
print(v>=3)
print( v[v>=3] )

# if , else , else if - 
if(40 > 45){
    print("idk")
} else if( 30 > 20){
    print("idk man")
} else{
    print("what")
}


# ifelse() for vectors - 
v <- c(10,20,30,40,50)
ifelse(v>25 , "25 se bada " , "25 se chota")


# Functions in R - 
merafun <- function(a,b=10){
    a+b  
    # return( a+b )  # () compulsory h bcoz return() is a fn in R 
}
merafun(10)
res <- merafun(10,20)
print(res)

mysquare <- function(a){
    a^2
}
mysquare(5)



# LOOPS IN R - 

for(i in 1:5){
   if(i==2) next  # like continue in C++ 
   if(i==4) break
   print(i)
}

v <- c(10,20,30)

for(element in v) print(element)


for (i in 1:3) {
    for (j in 1:3) {
        cat("i = ",i , "j = ",j , '\n')
    }
}

# 2D Matrix - 

m <- matrix(
   c(1,2,3,4,5,6,7,8,9) , 
   nrow = 3 ,
   ncol = 3 ,
   byrow = TRUE # NOTE - mtlb row wise fill kro , by default col wise hota h 
)
print(m) # or m[ , ]
print( m[2,3] )

m[1, ]    # Entire first row
m[, 2]    # Entire second column

m <- matrix(1:9 , nrow=3)
m[,]
m[1,] <- c(67,68,69)
m[,]

print(dim(m))
print(nrow(m))
print(ncol(m))
print(length(m))


a <- matrix(c(1, 2, 3, 4), nrow = 2)
b <- matrix(c(5, 6, 7, 8), nrow = 2)

print(a + b)
print(a * b)
print(a %*% b) # dot product


# INVERSE OF A MATRIX - solve(A)
A <- matrix(c(1, 2, 3, 4), nrow = 2)
solve(A)

# verify inverse is correct - 
solve(A)%*%A # should be I2 

# LISTS - allows different data types unlike vector 

l <- list(name="aryan",
          age=19 , 
          greet = function(){
              print("hello world")
          }
)
l

print(l$name)
print(l$age)
print(l[["age"]])
l$greet()



# Nested Functions - 
outer <- function() {

    a <- 5

    inner <- function() {
        b <- 10
        a <<- 50  # Enclosing environments mein existing variable search karke assignment 
        b <- 20
    }

    inner()

    print(a) # 50 ho jayega kyuki we used << 
}

outer()
