# Week 1 Task: Data Cleaning and Preliminary Analysis with R
# Dataset: Titanic passenger dataset (891 rows, 15 columns)
# Source: https://raw.githubusercontent.com/mwaskom/seaborn-data/master/titanic.csv

# 1. Install packages once if required:
# install.packages(c("tidyverse", "ggplot2"))

library(tidyverse)

# 2. Load data
url <- "https://raw.githubusercontent.com/mwaskom/seaborn-data/master/titanic.csv"
titanic <- read.csv(url, stringsAsFactors = FALSE)

# 3. Initial inspection
dim(titanic)
str(titanic)
summary(titanic)

# 4. Missing values and duplicates
colSums(is.na(titanic))
sum(duplicated(titanic))

# 5. Select useful variables and remove redundant/high-missing fields
cleaned <- titanic %>%
  select(survived, pclass, sex, age, sibsp, parch, fare, embarked)

# 6. Handle missing Embarked using the mode
embarked_mode <- names(sort(table(cleaned$embarked), decreasing = TRUE))[1]
cleaned$embarked[is.na(cleaned$embarked)] <- embarked_mode

# 7. Handle missing Age using median within sex + passenger class groups
age_medians <- cleaned %>%
  group_by(sex, pclass) %>%
  summarise(age_median = median(age, na.rm = TRUE), .groups = "drop")

cleaned <- cleaned %>%
  left_join(age_medians, by = c("sex", "pclass")) %>%
  mutate(age = ifelse(is.na(age), age_median, age)) %>%
  select(-age_median)

# Fallback, if any missing values remain
cleaned$age[is.na(cleaned$age)] <- median(cleaned$age, na.rm = TRUE)

# 8. Feature transformation
cleaned <- cleaned %>%
  mutate(
    family_size = sibsp + parch + 1,
    is_alone = ifelse(family_size == 1, 1, 0)
  )

# 9. Outlier detection using IQR on Fare
Q1 <- quantile(cleaned$fare, 0.25)
Q3 <- quantile(cleaned$fare, 0.75)
IQR_value <- Q3 - Q1
lower_bound <- Q1 - 1.5 * IQR_value
upper_bound <- Q3 + 1.5 * IQR_value

fare_outliers <- cleaned %>%
  filter(fare < lower_bound | fare > upper_bound)

print(nrow(fare_outliers))
print(c(lower_bound, upper_bound))

# Cap extreme Fare values instead of deleting valid passengers
cleaned <- cleaned %>%
  mutate(fare_capped = pmin(pmax(fare, lower_bound), upper_bound))

# 10. Normalize numeric variables using z-score
cleaned <- cleaned %>%
  mutate(
    age_z = as.numeric(scale(age)),
    fare_capped_z = as.numeric(scale(fare_capped)),
    family_size_z = as.numeric(scale(family_size))
  )

# 11. Encode categorical variables using one-hot encoding
encoded <- model.matrix(~ sex + embarked - 1, data = cleaned) %>% as.data.frame()

model_ready <- bind_cols(
  cleaned %>% select(survived, pclass, age_z, fare_capped_z, family_size_z, is_alone),
  encoded
)

# 12. Final validation
colSums(is.na(cleaned))
summary(cleaned)
summary(model_ready)

# 13. Descriptive analysis
mean(cleaned$survived)
cleaned %>% group_by(sex) %>% summarise(survival_rate = mean(survived))
cleaned %>% group_by(pclass) %>% summarise(survival_rate = mean(survived))
cleaned %>% group_by(sex, pclass) %>% summarise(survival_rate = mean(survived))

# 14. Correlations
cor(cleaned %>% select(survived, pclass, age, sibsp, parch, fare, family_size, is_alone))

# 15. Visualizations
ggplot(cleaned, aes(x = age)) +
  geom_histogram(bins = 25) +
  labs(title = "Age Distribution After Missing-Value Treatment")

ggplot(cleaned, aes(x = sex, y = survived)) +
  stat_summary(fun = mean, geom = "bar") +
  labs(title = "Survival Rate by Sex", y = "Survival Rate")

ggplot(cleaned, aes(x = factor(pclass), y = survived)) +
  stat_summary(fun = mean, geom = "bar") +
  labs(title = "Survival Rate by Passenger Class", x = "Passenger Class")

ggplot(cleaned, aes(y = fare)) +
  geom_boxplot() +
  labs(title = "Fare Outlier Detection")

# 16. Export results
write.csv(cleaned, "titanic_cleaned.csv", row.names = FALSE)
write.csv(model_ready, "titanic_model_ready.csv", row.names = FALSE)
