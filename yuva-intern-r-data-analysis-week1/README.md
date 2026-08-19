# Yuva Intern – Virtual R Data Analyst Internship

## Week 1: Data Cleaning and Preliminary Analysis with R

This repository contains my Week 1 project for the **Yuva Intern Virtual R Data Analyst Internship**.

### Project Objective

The objective of this project is to perform data cleaning, preprocessing, transformation, and preliminary exploratory analysis using R on a publicly available dataset.

### Dataset

**Dataset:** Titanic Passenger Dataset

The dataset contains numerical and categorical passenger information and includes missing values, making it suitable for practicing data cleaning and preprocessing.

**Public dataset source:**  
https://github.com/mwaskom/seaborn-data/blob/master/titanic.csv

### Tasks Completed

- Dataset selection and loading
- Initial inspection using `dim()`, `str()` and `summary()`
- Missing-value identification and treatment
- Median-based imputation for missing Age values
- Mode-based imputation for missing Embarked values
- Outlier detection using the IQR method
- Outlier capping for Fare
- Feature engineering
- Family Size calculation
- Is Alone indicator
- Z-score normalization
- Categorical-variable encoding
- Descriptive statistics
- Correlation analysis
- Exploratory visualizations
- Export of cleaned and model-ready datasets

### Repository Structure

```text
yuva-intern-r-data-analysis-week1/
│
├── code/
│   └── week1_titanic_analysis.R
│
├── data/
│   ├── titanic_cleaned.csv
│   └── titanic_model_ready.csv
│
├── report/
│   └── Week1_Titanic_Data_Cleaning_Report.docx
│
├── outputs/
│   ├── 01_missing_values.png
│   ├── 02_age_distribution.png
│   ├── 03_fare_outliers.png
│   ├── 04_survival_by_sex.png
│   ├── 05_survival_by_class.png
│   └── 06_correlation_matrix.png
│
└── README.md
```

### Tools and Technologies

- R
- RStudio
- tidyverse
- ggplot2
- CSV
- GitHub

### Key Analysis

The original dataset contains 891 records and 15 variables. Missing values were identified and treated using appropriate methods. Age was imputed using group-based medians, while Embarked was imputed using the mode. Fare outliers were detected using the IQR method and capped to avoid unnecessarily deleting valid observations.

Categorical variables were encoded into numeric indicator variables, and selected numerical variables were standardized using z-score normalization.

Exploratory analysis was performed to examine survival patterns across sex and passenger class, along with relationships among selected numerical variables.

### How to Run

1. Install R and RStudio.
2. Open `code/week1_titanic_analysis.R`.
3. Install the required package if necessary:

```r
install.packages("tidyverse")
```

4. Run the R script.
5. The cleaned and model-ready datasets can be found in the `data` folder.

### Internship Deliverable

The detailed DOCX report is available in the `report` folder. Visual evidence generated during the analysis is available in the `outputs` folder.

### Author

**Yuva Intern – Virtual R Data Analyst Internship**  
Week 1 Project – Data Cleaning and Preliminary Analysis with R
