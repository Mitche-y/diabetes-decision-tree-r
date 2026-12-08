# Diabetes Prediction with a Decision Tree (R)

## Overview
A classification project in R that predicts whether a patient has diabetes from diagnostic measurements such as glucose, BMI and age.

## Dataset
- Source: Pima Indians Diabetes dataset (National Institute of Diabetes and Digestive and Kidney Diseases)
- File: `data/diabetes.csv`
- 768 rows, 9 columns
- Target variable: Outcome (No / Yes)

## Tools and Packages
R, RStudio, rpart, rpart.plot, caret

## Methodology
1. Loaded the data and labelled Outcome as No / Yes
2. Split into 70% training and 30% testing (seed 3)
3. Built a decision tree with rpart
4. Plotted the tree with rpart.plot
5. Evaluated predictions with a confusion matrix

## Results
- Accuracy: [0.7113]

## How to Run
1. Clone this repository
2. Install the packages: `install.packages(c("rpart", "rpart.plot", "caret"))`
3. Open `diabetes_decision_tree.R` in RStudio, set the working directory to the script's folder, and run it

## Author
Mitche-y
