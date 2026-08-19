# Yuva Intern – Virtual R Data Analyst Internship

# Week 1: Data Cleaning and Preliminary Analysis with R

This repository contains my Week 1 project completed as part of the Virtual R Data Analyst Internship at Yuva Intern.

Project Objective

The objective of this project is to perform data cleaning, preprocessing, transformation, and preliminary exploratory data analysis using R on a publicly available dataset.

The Titanic Passenger Dataset was selected because it contains both numerical and categorical variables, missing values, and potential outliers, making it suitable for practicing real-world data preprocessing techniques.

Dataset

Dataset: Titanic Passenger Dataset

The dataset contains information about passengers, including:

- Survival status
- Passenger class
- Sex
- Age
- Number of siblings/spouses
- Number of parents/children
- Passenger fare
- Port of embarkation

Dataset Source:
https://github.com/mwaskom/seaborn-data/blob/master/titanic.csv

Tasks Completed

1. Data Loading and Inspection

The dataset was loaded into R and examined using:

- "dim()"
- "str()"
- "summary()"
- "head()"
- "colSums(is.na())"

2. Missing Value Treatment

Missing values were identified and handled using appropriate methods.

- Missing "Age" values were replaced using median values based on passenger sex and passenger class.
- Missing "Embarked" values were replaced using the mode.
- Highly incomplete and unnecessary variables were excluded from the main analytical dataset.

3. Outlier Detection

The Interquartile Range (IQR) method was used to detect potential outliers in the "Fare" variable.

Instead of deleting potentially valid passenger records, extreme Fare values were capped at the IQR boundaries.

4. Feature Engineering

Two additional variables were created:

- Family Size – calculated using siblings/spouses and parents/children.
- Is Alone – identifies whether a passenger travelled alone.

5. Normalization

Z-score normalization was applied to selected numerical variables:

- Age
- Fare
- Family Size

The standardized formula used was:

"z = (x - mean) / standard deviation"

6. Categorical Encoding

Categorical variables such as "sex" and "embarked" were converted into numerical indicator variables using one-hot encoding.

7. Exploratory Data Analysis

Preliminary analysis was performed using descriptive statistics, correlations, and visualizations.

The analysis included:

- Age distribution
- Fare outlier analysis
- Survival rate by sex
- Survival rate by passenger class
- Correlation analysis

Key Initial Insights

The analysis showed noticeable differences in survival rates between passenger groups.

Female passengers had a substantially higher observed survival rate than male passengers. Passenger class was also associated with survival, with first-class passengers showing a higher survival rate than passengers in lower classes.

The analysis also identified missing values and Fare outliers that required appropriate preprocessing before further statistical or machine-learning analysis.

These findings are exploratory and represent associations in the dataset rather than causal conclusions.

Tools and Technologies

- R
- RStudio
- tidyverse
- ggplot2
- CSV
- GitHub

Repository Structure

yuva-intern-r-data-analysis-week1/
│
├── code/
│   └── week1_titanic_analysis.R
│
├── data/
│   ├── titanic_cleaned.csv
│   └── titanic_model_ready.csv
│
├── outputs/
│   ├── 01_missing_values.png
│   ├── 02_age_distribution.png
│   ├── 03_fare_outliers.png
│   ├── 04_survival_by_sex.png
│   ├── 05_survival_by_class.png
│   └── 06_correlation_matrix.png
│
├── report/
│   └── Week1_Titanic_Data_Cleaning_Report.docx
│
└── README.md

How to Run the Project

1. Install R and RStudio.
2. Download or clone this repository.
3. Open "code/week1_titanic_analysis.R" in RStudio.
4. Install the required package if necessary:

install.packages("tidyverse")

5. Run the R script.
6. The cleaned datasets will be generated in the "data" folder.

Deliverables

This repository contains:

- Complete R source code
- Cleaned dataset
- Model-ready dataset
- Analysis visualizations
- Detailed Week 1 DOCX report
- Project documentation

Conclusion

This project demonstrates a complete data-cleaning and preliminary-analysis workflow using R. The dataset was inspected, missing values were handled, outliers were detected and treated, numerical variables were normalized, categorical variables were encoded, and exploratory analysis was performed.

The resulting cleaned dataset and analysis provide a foundation for further data analysis and machine-learning applications.

Internship

Program: Virtual R Data Analyst Internship
Organization: Yuva Intern
Task: Week 1 – Data Cleaning and Preliminary Analysis with R
