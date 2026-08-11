#Indexing vectors

survey_years <- seq(2008, 2024, by = 2)
coral_cover_pct <- c(
  34.53,
  22.26,
  11.66,
  9.25,
  14.05,
  22.30,
  30.35,
  16.35,
  5.74
)
n_observations <- c(Acropora = 13882, Pocillopora = 13988, Porites = 3192)

#Indexing with positive integers
coral_cover_pct[8:9]
coral_cover_pct[c(1, length(coral_cover_pct))]
#out of order works too
coral_cover_pct[9:8]
coral_cover_pct[c(8, 8, 8)]

#Negative integers
coral_cover_pct[-c(1, 3, 5, 7, 9)]
coral_cover_pct[-(2:length(coral_cover_pct))] #drops everything but the first element of the vector
#oh no, a bug
coral_cover_pct[-1:2] #this mixes negative and positive integers, which is not able to be done
#fix it
coral_cover_pct[-(1:2)] #this drops element 1 and 2

#Names
n_observations["Porites"]
n_observations[c("Porites", "Pocillopora")] #you need to use the c() to combine it into one vector
#(gives the values for Porites and Pocillopora)
#Logic
cyclone_year <- 2010
survey_years == cyclone_year #gives FALSE TRUE FALSE FALSE FALSE FALSE FALSE FALSE FALSE
survey_years[survey_years == cyclone_year] #gives 2010 because you are indexing survey years where survey years are equal to
#cyclone year
coral_cover_pct[survey_years == cyclone_year] #gives 22.26 because you are indexing the percent of coral cover when the
#survey years are equal to the cyclone year

#2D data structures

#Up first: matrices
simple_matrix <- matrix(1:12, nrow = 3, ncol = 4)
simple_matrix

#Index a single value
simple_matrix[3, 4] #in this matrix, the 3rd row and the 4th column equals 12

#Entire rows or columns with _blanks_
simple_matrix[2, ] #pulls only the 2nd row
simple_matrix[, 2] #pulls only the 2nd column

#Index a submatrix
simple_matrix[1:2, 2:3] #pulls out the 1st and 2nd rows and the 2nd and 3rd columns

#Indexing can assign to elements too
simple_matrix[2, 3] <- 100L #if you forgot to add the L, R would change the entire matrix from integers to doubles
simple_matrix

#Data frames represent things like data sheets
bird_species <- c("California Towhee", "House Finch", "House Sparrow")
bird_counts <- c(9L, 6L, 8L)
song_freq_khz <- c(4.99, 2.66, 4.08)
is_native <- c(TRUE, TRUE, FALSE)

#Creating a data frame
songbird_survey <- data.frame(
  species = bird_species,
  count = bird_counts,
  song_freq_khz = song_freq_khz,
  is_native = is_native
)

#To pull out columns, index by name (we need shortcuts for pulling out columns, we do not need shortcuts for rows)
songbird_survey[, "species"]
#The 'buck' operator is a $ and it is used to pull out a column
songbird_survey$species
#NOTE: using rm() in the console gets rid of a variable
