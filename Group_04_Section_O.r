install.packages("dplyr")

install.packages("DescTools", repos = "https://cloud.r-project.org")
library(dplyr)
library(DescTools)

heart<-read.csv("/run/media/shohag-rana/New Volume/STUDY/10th semester Fall 2026-2027/Introduction to Data Science/project/Main/final_heart_disease.csv",header=TRUE,sep=",")


dim(heart)
head(heart)
str(heart)
summary(heart)
table(heart$num)



nrow(heart)
heart[duplicated(heart),]
heart<-distinct(heart)
nrow(heart)


which(is.na(heart$trestbps))
sd_before<-sd(heart$trestbps,na.rm=TRUE)
print(sd_before)

trestbps_mean<-heart$trestbps
trestbps_mean[is.na(trestbps_mean)]<-mean(trestbps_mean,na.rm=TRUE)
sd_mean<-sd(trestbps_mean)
print(sd_mean)

trestbps_median<-heart$trestbps
trestbps_median[is.na(trestbps_median)]<-median(trestbps_median,na.rm=TRUE)
sd_median<-sd(trestbps_median)
print(sd_median)



subset(heart,age<=0 | age>120)
heart<-subset(heart,age>0 & age<=120)
summary(heart$age)


colSums(is.na(heart))

remove<-na.omit(heart)
dim(remove)

heart$trestbps[is.na(heart$trestbps)]<-median(heart$trestbps,na.rm=TRUE)
heart$chol[is.na(heart$chol)]<-median(heart$chol,na.rm=TRUE)
heart$thalch[is.na(heart$thalch)]<-mean(heart$thalch,na.rm=TRUE)
heart$oldpeak[is.na(heart$oldpeak)]<-median(heart$oldpeak,na.rm=TRUE)
heart$ca[is.na(heart$ca)]<-median(heart$ca,na.rm=TRUE)

heart$fbs[is.na(heart$fbs) | heart$fbs==""]<-names(sort(-table(heart$fbs)))[1]
heart$restecg[is.na(heart$restecg) | heart$restecg==""]<-names(sort(-table(heart$restecg)))[1]
heart$exang[is.na(heart$exang) | heart$exang==""]<-names(sort(-table(heart$exang)))[1]
heart$slope[is.na(heart$slope) | heart$slope==""]<-names(sort(-table(heart$slope)))[1]
heart$thal[is.na(heart$thal) | heart$thal==""]<-names(sort(-table(heart$thal)))[1]

colSums(is.na(heart))



boxplot.stats(heart$chol)$out

Q1<-quantile(heart$chol,0.25)
Q3<-quantile(heart$chol,0.75)
IQR_val<-Q3-Q1
lower_bound<-Q1-1.5*IQR_val
upper_bound<-Q3+1.5*IQR_val

heart$chol<-ifelse(heart$chol<lower_bound,lower_bound,ifelse(heart$chol>upper_bound,upper_bound,heart$chol))
boxplot.stats(heart$chol)$out


heart$sex_num<-factor(heart$sex,levels=c("Male","Female"),labels=c(1,0))
head(heart$sex_num)

heart$age_group<-ifelse(heart$age<45,"Young",ifelse(heart$age<60,"Middle_Aged","Senior"))
heart$age_group<-factor(heart$age_group)
table(heart$age_group)


heart$chol_norm<-(heart$chol-min(heart$chol))/(max(heart$chol)-min(heart$chol))
head(heart$chol_norm)
summary(heart$chol_norm)


filter_1<-subset(heart,sex=="Male")
dim(filter_1)

filter_2<-filter(heart,trestbps<=120)
dim(filter_2)



heart<-mutate(heart,bp_chol_ratio=trestbps/chol)
head(heart$bp_chol_ratio)


table(heart$num)

min_size<-min(table(heart$num))
set.seed(42)
under_sampled<-heart%>%group_by(num)%>%sample_n(min_size,replace=FALSE)
table(under_sampled$num)

max_size<-max(table(heart$num))
set.seed(42)
over_sampled<-heart%>%group_by(num)%>%sample_n(max_size,replace=TRUE)
table(over_sampled$num)


set.seed(42)
sample_index<-sample(1:nrow(heart),0.8*nrow(heart))
train_data<-heart[sample_index,]
test_data<-heart[-sample_index,]

dim(train_data)
dim(test_data)


heart%>%group_by(num)%>%summarise(
  mean_age=mean(age),
  sd_age=sd(age),
  mean_bp=mean(trestbps),
  sd_bp=sd(trestbps),
  mean_chol=mean(chol),
  sd_chol=sd(chol),
  mean_thalch=mean(thalch),
  sd_thalch=sd(thalch)
)


heart%>%group_by(sex)%>%summarise(
  avg_thalch=mean(thalch),
  median_thalch=median(thalch)
)


heart%>%group_by(cp)%>%summarise(
  IQR_bp=IQR(trestbps),
  SD_bp=sd(trestbps),
  Var_bp=var(trestbps),
  Range_bp=max(trestbps)-min(trestbps)
)

