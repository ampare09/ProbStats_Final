library(lattice)


histogram(~ Petal.Length | Species, data = iris,
          main = "Length of Petals by Species",
          xlab = "Length (cm)",)

histogram(~ Petal.Width | Species, data = iris,
          main = "Width of Petals by Species",
          xlab = "Width (cm)",)