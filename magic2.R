csvData = read.csv("SystemAdministrators.csv", header = TRUE)
View(csvData)

#Experience vs Training, blank data makes little sense.
plot(csvData$Experience, csvData$Training, main="Experience vs training", xlab="Experience", ylab="Training") 

#Experience vs Training, color coded based on task completion.
#Those with more experience and more training are doing better than those 
#with less training and less experience.
plot(csvData$Experience, csvData$Training,
     col = ifelse(csvData$Completed.task == "Yes", "red", "blue"),
     pch = 19,
     xlab = "Experience",
     ylab = "Training",
     main = "Experience vs Training (Colored by Task Completion)")

legend("topleft",
       legend = c("Completed", "Not completed"),
       col = c("red", "blue"),
       pch = 19)
