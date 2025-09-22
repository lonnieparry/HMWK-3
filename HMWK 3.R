###PART 1###

#question 1
temp_c<-18.5

#question 2
temp_f<-temp_c*(9/5)+32

#question 3
cat(sprintf("The water temperature is %.1f °C (%.1f °F)", temp_c, temp_f))
#cat function produces a cleaner output with data not in its R formatting. Basically you can make your own output and supplement your data or values when needed. Sprintf allows for formatted strings with embedded values. So here the % is a placeholder for the value I want there. 


###Part 2###

#question 1
species_counts <- c(Bluegill = 12, Bass = 7, Sunfish = 21, Carp = 3)
total_fish_counted <- sum(species_counts)

#question 2
#2a. Find the total number of fish counted
total_fish <- sum(species_counts)
cat("Total number of fish counted:", total_fish, "\n")

#2b. Find the species with the highest count
most_common_species <- names(species_counts[which.max(species_counts)])
cat("Species with the highest count:", most_common_species, "\n")

#question 3

chlorophyll_matrix <- matrix(c(12.5, 8.3, 5.2,
                               20.1, 14.8, 10.4,
                               35.0, 28.7, 22.1),
                             nrow = 3, ncol = 3, byrow = FALSE)

rownames(chlorophyll_matrix) <- c("Surface", "Mid", "Bottom")
colnames(chlorophyll_matrix) <- c("Day 1", "Day 2", "Day 3")

# Print the matrix
averageChlorophyll<-rowMeans(chlorophyll_matrix)
print(averageChlorophyll)


###PART 3###

#question 1
Lake<-c("Mendota", "Wingra", "Monona", "Waubesa", "Kegonsa")
Temp_C<-c(22.4, 25.1, 23.7, 24.6, 26.0)
DO_mgL<-c(8.3, 6.7, 7.5, 7.9, 6.2)
lakes<-data.frame(Lake, Temp_C, DO_mgL)

#question 2
mean_temp<-mean(lakes$Temp_C)
print(mean_temp)
mean_do<-mean(lakes$DO_mgL)
print(mean_do)

#question 3
lakes$Temp_F <- lakes$Temp_C * 9/5 + 32

#question 4
install.packages("LakeMetabolizer")
library(LakeMetabolizer)
lakes$DO_eq<-o2.at.sat(lakes$Temp_C)
#I dont think I can figure out how to do this, apparently this package has a lot of problems, I was getting errors left and right


###PART 4###

#question 1
for (i in 1:10) {
  print(i^2)
}

#question 2
N0 <- 10
r <- 0.3
time_steps <- 10

pop <- numeric(time_steps)
for (t in 0:(time_steps - 1)) {
  pop[t + 1] <- N0 * exp(r * t)
}

#question 3
phosphorus <- list(
  Lake1 = c(12.5, 15.3, 14.7, 13.2),
  Lake2 = c(25.4, 27.1, 30.2, 29.8),
  Lake3 = c(7.5, 9.2, 6.8, 8.1),
  Lake4 = c(18.0, 20.5, 19.3, 17.8),
  Lake5 = c(35.2, 32.9, 38.1, 36.5)
)

#question 4
lake_means <- numeric(length(phosphorus))

lake_means <- numeric(length(phosphorus))

for (i in 1:length(phosphorus)) {
  mean_value <- mean(phosphorus[[i]])
  lake_means[i] <- mean_value
  cat(paste0("Lake", i, " mean phosphorus = ", mean_value, " μg/L\n"))
}
#i is each of the lakes

#question 5
print(lake_means)


###PART 5###

#question 1

    #depth mean concentration
depth_means <- apply(chlorophyll_matrix, 1, mean)
print(depth_means)

    #day mean concentration
day_means <- apply(chlorophyll_matrix, 2, mean)
print(day_means)

#question 2

#I am going to make a new dataset with just the numeric data to make it easier on myself
numeric_lakes <- lakes[sapply(lakes, is.numeric)]
column_ranges <- apply(numeric_lakes, 2, function(x) max(x) - min(x))
print(column_ranges)

#question3


pop_sapply <- sapply(time_steps, function(t) N0 * exp(r * t))
print(pop_sapply)

#I would say that the sapply function is better because you get the same results as for loops with less code.


