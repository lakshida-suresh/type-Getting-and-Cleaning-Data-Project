# Getting and Cleaning Data - Course Project

This project demonstrates collecting, working with, and cleaning a data set to create tidy data.

## Files in this repo
- run_analysis.R - R script that performs all cleaning steps
- tidy_data.txt - Final tidy data set
- CodeBook.md - Describes variables, data, and transformations

## How to run
1. Download the UCI HAR Dataset and keep it in your working directory, or let the script download it automatically.
2. In R / RStudio, run: source("run_analysis.R")
3. The script will create tidy_data.txt

## What the script does
1. Merges training and test sets
2. Extracts only mean and standard deviation measurements
3. Uses descriptive activity names
4. Labels data set with descriptive variable names
5. Creates tidy data set with average of each variable for each activity and each subject
