#Exploratory data analysis of the data set: 

data(iris) 

# 6 scatter plots 

#variables for length and width
sepal_l <- iris$Sepal.Length
sepal_w <- iris$Sepal.Width
petal_l <- iris$Petal.Length
petal_w <- iris$Petal.Width

#Setting up color association 
species <- iris$Species
colors <- c("red","blue","green")
flower_colors <- colors[species] 

#Display all plots together with space at the bottom for a legend
par(mfrow = c(3,2), oma = c(3,0,0,0))
par(cex.lab = 1.4, cex.axis = 1.4)

#making the plots
plot(sepal_l,sepal_w,col=flower_colors,
     xlab = "Sepal Length (cm)",
     ylab = "Sepal Width (cm)",
     pch = 19) 
plot(sepal_l,petal_l,col=flower_colors,
     xlab = "Sepal Length (cm)",
     ylab = "Petal Length (cm)",
     pch = 19)
plot(sepal_l,petal_w,col=flower_colors,
     xlab = "Sepal Length (cm)",
     ylab = "Petal Width (cm)",
     pch = 19)
plot(sepal_w,petal_l,col=flower_colors,
     xlab = "Sepal Width (cm)",
     ylab = "Petal Length (cm)",
     pch = 19)
plot(sepal_w,petal_w,col=flower_colors,
     xlab = "Sepal Width (cm)",
     ylab = "Petal Width (cm)",
     pch = 19)
plot(petal_l,petal_w,col=flower_colors,
     xlab = "Petal Length (cm)",
     ylab = "Petal Width (cm)",
     pch = 19)

# Creating a legend
par(fig = c(0, 1, 0, 0.06),
    oma = c(0, 0, 0, 0),
    mar = c(0, 0, 0, 0),
    new = TRUE)

plot.new()

legend("center",
       legend = c("Setosa", "Versicolor", "Virginica"),
       col = colors,
       pch = 19,
       horiz = TRUE,
       bty = "n",
       cex = 1.4)

# Question 2: Feature analysis for each species

# Separating the dataset by species
setosa <- subset(iris, Species == "setosa")
versicolor <- subset(iris, Species == "versicolor")
virginica <- subset(iris, Species == "virginica")

# Setting up the box plot layout
par(mfrow = c(2,2),
    mar = c(4,4,2,1),
    oma = c(0,0,0,0),
    cex.axis = 1,
    cex.lab = 1.2,
    las = 1)

# Creating box plots
boxplot(setosa$Sepal.Length,
        versicolor$Sepal.Length,
        virginica$Sepal.Length,
        names = c("Setosa", "Versicolor", "Virginica"),
        col = colors,
        xlab = "Species",
        ylab = "Sepal Length (cm)",
        cex.names = 0.7)

boxplot(setosa$Sepal.Width,
        versicolor$Sepal.Width,
        virginica$Sepal.Width,
        names = c("Setosa", "Versicolor", "Virginica"),
        col = colors,
        xlab = "Species",
        ylab = "Sepal Width (cm)",
        cex.names = 0.7)

boxplot(setosa$Petal.Length,
        versicolor$Petal.Length,
        virginica$Petal.Length,
        names = c("Setosa", "Versicolor", "Virginica"),
        col = colors,
        xlab = "Species",
        ylab = "Petal Length (cm)",
        cex.names = 0.7)

boxplot(setosa$Petal.Width,
        versicolor$Petal.Width,
        virginica$Petal.Width,
        names = c("Setosa", "Versicolor", "Virginica"),
        col = colors,
        xlab = "Species",
        ylab = "Petal Width (cm)",
        cex.names = 0.7)
