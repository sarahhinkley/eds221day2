#Creating vectors 

#Integers 

#integer()
integer(5)

#Sequence operator
1:5

#seq() used for creating sequences
seq(1, 5)
seq(2004, 2024, by = 2) #counts by 2

#c() "combine"
c(1L, 2L, -1L) #L is a clue to us and to R that those values are integers, not a double (decimal number)

#Sampling random numbers from a distribution
rpois(5, lambda = 10) #lambda is a parameter that describes the distribution 

#Doubles (i.e., decimals)

#double()
double(5) #produces 5 0's

#c()
c(1, 2, -1)

#seq() function
seq(1, 5, by =0.9)
seq(1, 5, length.out = 4)

#Random numbers
rnorm(5, mean = 5, sd = 2) #gives us 5 random numbers from the distribution

#Coercion
1L / 2L #produces 0.5 (a double)

#Characters 

#character()
character(5) #produces "" , which is an empty string

#c()
c("R", "Python", "SQL")

#What happens if I drop the quotes? 
c(R, Python, SQL) #produces an error message, because R thinks that R, Python, and SQL are variables that were never made
#Without quotes, R interprets these as variables

#What is the type of this vector? 
c("1", "2", "3") #these are characters because they are in quotes

#Logical 

#logical()
logical(5) #produces 5 FALSE

#c()
c(TRUE, FALSE) #produces TRUE FALSE
#However, this is useless, you will never create a logical vector by combining TRUEs and FALSEs

#Relational operators
5 > 1 #produces TRUE
5 > 3:6 #produces TRUE TRUE FALSE FALSE
"R" == "Python" #produces FALSE
"R" == "R" #produces TRUE

#Predicates (any function that returns logic)
3:6 > 2 #produces TRUE TRUE TRUE TRUE
all(3:6 > 2) #produces TRUE

5:10 > 7 #produces FALSE FALSE FALSE TRUE TRUE TRUE
any(5:10 > 7) #tells us if any of them are true (so this function produces TRUE since 8, 9, and 10 are greater than 7)
