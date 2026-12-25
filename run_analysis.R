if (!file.exists("UCI HAR Dataset")) {
  download.file("https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip", "dataset.zip")
  unzip("dataset.zip")
}

trainX <- read.table("UCI HAR Dataset/train/X_train.txt")
trainY <- read.table("UCI HAR Dataset/train/y_train.txt")
trainS <- read.table("UCI HAR Dataset/train/subject_train.txt")
testX <- read.table("UCI HAR Dataset/test/X_test.txt")
testY <- read.table("UCI HAR Dataset/test/y_test.txt")
testS <- read.table("UCI HAR Dataset/test/subject_test.txt")

X <- rbind(trainX, testX)
Y <- rbind(trainY, testY)
S <- rbind(trainS, testS)

features <- read.table("UCI HAR Dataset/features.txt")
meanStd <- grep("mean\\(\\)|std\\(\\)", features[,2])
X <- X[, meanStd]
names(X) <- features[meanStd, 2]

activity <- read.table("UCI HAR Dataset/activity_labels.txt")
Y[,1] <- activity[Y[,1], 2]
names(Y) <- "activity"
names(S) <- "subject"

names(X) <- gsub("^t", "time", names(X))
names(X) <- gsub("^f", "frequency", names(X))
names(X) <- gsub("Acc", "Accelerometer", names(X))
names(X) <- gsub("Gyro", "Gyroscope", names(X))
names(X) <- gsub("Mag", "Magnitude", names(X))
names(X) <- gsub("BodyBody", "Body", names(X))

allData <- cbind(S, Y, X)
tidy <- aggregate(. ~ subject + activity, allData, mean)
tidy <- tidy[order(tidy$subject, tidy$activity), ]
write.table(tidy, "tidy_data.txt", row.name = FALSE)
