if (!file.exists("UCI HAR Dataset")) {
  download.file("https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip", "data.zip")
  unzip("data.zip")
}
features <- read.table("UCI HAR Dataset/features.txt")
activity <- read.table("UCI HAR Dataset/activity_labels.txt")
x_train <- read.table("UCI HAR Dataset/train/X_train.txt")
y_train <- read.table("UCI HAR Dataset/train/y_train.txt")
s_train <- read.table("UCI HAR Dataset/train/subject_train.txt")
x_test <- read.table("UCI HAR Dataset/test/X_test.txt")
y_test <- read.table("UCI HAR Dataset/test/y_test.txt")
s_test <- read.table("UCI HAR Dataset/test/subject_test.txt")
x <- rbind(x_train, x_test)
y <- rbind(y_train, y_test)
s <- rbind(s_train, s_test)
names(x) <- features[,2]
keep <- grep("mean\\(\\)|std\\(\\)", names(x))
x <- x[,keep]
names(x) <- gsub("^t", "time", names(x))
names(x) <- gsub("^f", "frequency", names(x))
names(x) <- gsub("Acc", "Accelerometer", names(x))
names(x) <- gsub("Gyro", "Gyroscope", names(x))
names(x) <- gsub("Mag", "Magnitude", names(x))
names(x) <- gsub("BodyBody", "Body", names(x))
y[,1] <- activity[y[,1],2]
names(y) <- "activity"
names(s) <- "subject"
data <- cbind(s, y, x)
tidy <- aggregate(. ~ subject + activity, data, mean)
write.table(tidy, "tidy_data.txt", row.name=FALSE)