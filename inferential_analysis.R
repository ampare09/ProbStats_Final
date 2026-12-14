library(lattice)


histogram(~ Petal.Length | Species, data = iris, main = "Length of Petals by Species",
        xlab = "Length (cm)",)

histogram(~ Petal.Width | Species, data = iris, main = "Width of Petals by Species",
        xlab = "Width (cm)",)

confidence_interval <- function(sample, alpha=0.1){
        xbar = mean(sample)
        s = sd(sample)
        n = length(sample)
        t = qt(s,n-1)
        margin = t*(s/sqrt(n))
        return(c(xbar-margin,xbar+margin))
}

#use the confidence interval function here for petal length of each species

hypothesis_test <- function(sample, m, alpha=0.05){
      interval = confidence_interval(sample,alpha)
      if (m>=interval(1) && m>=interval(2)){
        return (True)
      }
      return (False)
}

#use hypothesis test for:
#Petal length of Virginica iris is larger than that of Versicolor
#Petal length of Versicolor iris is larger than that of Setosa