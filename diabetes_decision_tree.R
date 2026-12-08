# Diabetes prediction with a decision tree
library(rpart)
library(rpart.plot)
library(caret)

diabet <- read.csv("data/diabetes.csv")
diabet$Outcome <- factor(diabet$Outcome, levels = c(0, 1), labels = c("No", "Yes"))

set.seed(3)
id <- sample(2, nrow(diabet), prob = c(0.7, 0.3), replace = TRUE)
diabet_train <- diabet[id == 1, ]
diabet_test  <- diabet[id == 2, ]

diabet_model <- rpart(Outcome ~ ., data = diabet_train, method = "class")
rpart.plot(diabet_model, type = 4, extra = 104)

pred_diabet <- predict(diabet_model, diabet_test, type = "class")
confusionMatrix(table(pred_diabet, diabet_test$Outcome))