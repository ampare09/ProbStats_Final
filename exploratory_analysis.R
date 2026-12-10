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


