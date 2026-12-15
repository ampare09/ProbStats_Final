library(lattice)

histogram(~ Petal.Length | Species, data = iris, main = "Length of Petals by Species",
        xlab = "Length (cm)",)

histogram(~ Petal.Width | Species, data = iris, main = "Width of Petals by Species",
        xlab = "Width (cm)",)

confidence_interval <- function(sample, alpha=0.1){
        xbar = mean(sample)
        s = sd(sample)
        n = length(sample)
        t = qt(1-alpha/2,n-1)
        margin = t*(s/sqrt(n))
        return(c(xbar-margin,xbar+margin))
}

#use the confidence interval function here for petal length of each species

hypothesis_test <- function(sample1, sample2, alpha=0.05){
    xbar1 = mean(sample1)
    xbar2 = mean(sample2)
    
    s1 = sd(sample1)
    s2 = sd(sample2)
    
    n1 = length(sample1)
    n2 = length(sample2)
    
    se = sqrt(s1^2/n1 + s2^2/n2)
    
    t = (xbar1-xbar2)/se
    
    df = (s1^2/n1 + s2^2/n2)^2 /
      ((s1^2/n1)^2/(n1-1) + (s2^2/n2)^2/(n2-1))
    
    p = pt(t,df,lower.tail=FALSE)
    
    return(p<alpha)
}

#use hypothesis test for:
#Petal length of Virginica iris is larger than that of Versicolor
#Petal length of Versicolor iris is larger than that of Setosa