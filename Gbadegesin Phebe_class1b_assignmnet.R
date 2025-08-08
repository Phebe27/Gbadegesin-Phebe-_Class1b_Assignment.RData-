# Organize Project folder
# raw_data
# clean_data
# scripts
# results

# create folder
dir.create('raw_data')

dir.create('clean_data')

dir.create('scripts')

dir.create('results')

# import csv file
data<-read.csv(file.choose())
View(data)
str(data) # check structure
# convert gender to factor
data$gender_fac <-as.factor(data$gender)
str(data)
# convert smoker to factor
data$smoker_fac <-as.factor(data$smoker)
str(data)
# convert factor into numeric factor
data$smoker_num <- ifelse(data$smoker_fac == "Yes", 1, 0)
class(data$smoker_num)
class(data$smoker_num)
data$smoker_num <-as.factor(data$smoker_num)
# save file as csv format
write.csv(data, file = 'scipt/ class_b1 csv')
