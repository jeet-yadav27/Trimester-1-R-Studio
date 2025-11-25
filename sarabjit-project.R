
num_samples <- nrow(the.data)   # total rows in ENB.txt
num_col     <- ncol(the.data)   # total columns in ENB.txt

num_samples
num_col

num_row <-650

my.data <- the.data[sample(1:num_samples, num_row), 1:num_col]



dim(my.data) ## verify the Subset
head(my.data)


# Set layout: 2 rows, 3 columns
par(mfrow = c(2,3))

plot(my.data[,1], my.data[,7], xlab="X1 (V1)", ylab="Y (V7)", main="Scatterplot X1 vs Y")
plot(my.data[,2], my.data[,7], xlab="X2 (V2)", ylab="Y (V7)", main="Scatterplot X2 vs Y")
plot(my.data[,3], my.data[,7], xlab="X3 (V3)", ylab="Y (V7)", main="Scatterplot X3 vs Y")
plot(my.data[,4], my.data[,7], xlab="X4 (V4)", ylab="Y (V7)", main="Scatterplot X4 vs Y")
plot(my.data[,5], my.data[,7], xlab="X5 (V5)", ylab="Y (V7)", main="Scatterplot X5 vs Y")
plot(my.data[,6], my.data[,7], xlab="X6 (V6)", ylab="Y (V7)", main="Scatterplot X6 vs Y")


### Apply Tranformation
# Extract selected columns and Y
X1 <- log(my.data[,1])         # log-transform to reduce skew
X2 <- scale(my.data[,2])       # standardize (zero mean, unit variance)
X3 <- sqrt(my.data[,3])        # square root to reduce range
X4 <- sqrt(my.data[,4])           # square to emphasize larger values
Y  <- log1p(my.data[,7])       # log(1 + Y) to handle zeroes and reduce skew


head(X1)   # log-transformed V1
head(X2)   # standardized V2
head(X3)   # sqrt-transformed V3
head(X4)   # squared V4
head(Y)    # log1p-transformed V7




### BIND THE dATA
df1.data <- cbind(X1, X2, X3, X4, Y)




dim(df1.data)   # should return 650 5
head(df1.data)  # preview first few rows

#Save to a text file


write.table(df1.data, "Sarabjit-transformed.txt", 
            row.names = FALSE, col.names = TRUE)



##T3. Build models and investigate the importance of each variable.  


#(i) Download the AggWaFit.R file to your working directory and load into the  R workspace using, source("AggWaFit718.R") 

library(lpSolve)

source("AggWaFit718.R")






