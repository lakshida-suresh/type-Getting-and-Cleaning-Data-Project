# CodeBook

## Data Source
Human Activity Recognition Using Smartphones Dataset
http://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones

## Variables
- subject: ID of the volunteer who performed the activity (1 to 30)
- activity: Type of activity - WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, LAYING

## Measurements
The other 66 variables are mean and standard deviation of accelerometer and gyroscope signals.
- time = time domain, frequency = frequency domain
- Accelerometer = Acc, Gyroscope = Gyro, Magnitude = Mag
- Example: timeBodyAccelerometer-mean()-X, frequencyBodyAccelerometer-std()-Z

## Transformations Done in run_analysis.R
1. Merged training and test sets into one data set
2. Kept only measurements on mean and standard deviation
3. Replaced activity numbers (1-6) with descriptive activity names
4. Renamed variables with descriptive names
5. Created second tidy data set with the average of each variable for each subject and each activity

## Tidy Data Set
File: tidy_data.txt
- 180 rows (30 subjects x 6 activities)
- 68 columns (subject + activity + 66 measurements)
