# Introduction to Data Science — Course Project

![Language](https://img.shields.io/badge/Language-R-276DC3?logo=r&logoColor=white)
![Packages](https://img.shields.io/badge/Packages-dplyr%20%7C%20DescTools-blue)
![Dataset](https://img.shields.io/badge/Dataset-Heart%20Disease%20UCI-red)

An end-to-end data preprocessing, exploratory data analysis (EDA), feature engineering, class balancing, and statistical analysis project built in **R** using the **Heart Disease UCI** dataset for the **Introduction to Data Science** course (Fall 2026–2027, Section O, American International University-Bangladesh).

---

## Read the analysis

Start with the [group report](Group_04_Section_O.pdf) for the charts and interpretation. Then compare the [input dataset](final_heart_disease.csv) with the [R analysis](Group_04_Section_O.r) to trace how the target classes were grouped and balanced.

## Repository Structure

| File | Description |
| :--- | :--- |
| [`Group_04_Section_O.r`](Group_04_Section_O.r) | Complete R script implementing data cleaning, imputation, outlier handling, encoding, normalization, filtering, feature engineering, resampling, train-test splitting, and grouped statistical analysis. |
| [`final_heart_disease.csv`](final_heart_disease.csv) | Prepared Heart Disease UCI dataset (930 rows × 16 columns) with categorical target labels (`No Disease`, `Mild`, `Moderate`, `Severe`, `Critical`). |
| [`Group_04_Section_O.pdf`](Group_04_Section_O.pdf) | Full Mid-Term Project Report detailing methodology, R code, execution outputs, and analytical findings. |

---

## Dataset Overview

The dataset is derived from the **Heart Disease UCI** multi-cohort clinical dataset spanning four medical centers (**Cleveland**: 314, **Hungary**: 293, **VA Long Beach**: 200, **Switzerland**: 123). It contains **930 records** (920 unique patient records + 10 intentionally introduced duplicates for data-cleaning evaluation) and **16 attributes**.

### Feature Summary

| Type | Columns | Description |
| :--- | :--- | :--- |
| **Numerical** | `id`, `age`, `trestbps`, `chol`, `thalch`, `oldpeak`, `ca` | Patient ID, age (years), resting blood pressure, serum cholesterol, max heart rate achieved, exercise-induced ST depression, and number of major vessels (0–3). |
| **Categorical** | `sex`, `dataset`, `cp`, `fbs`, `restecg`, `exang`, `slope`, `thal` | Gender, hospital cohort, chest pain type, fasting blood sugar (>120 mg/dl), resting ECG results, exercise-induced angina, peak exercise ST slope, and thalassemia status. |
| **Target** | `num` | Heart disease severity stage converted from `0–4` into 5 categorical classes. |

### Initial Target Class Distribution (`num`)

| Class | Count |
| :--- | :---: |
| `No Disease` | 416 |
| `Mild` | 267 |
| `Moderate` | 111 |
| `Severe` | 108 |
| `Critical` | 28 |

---

## Workflow & Tasks Implemented

1. **Dataset Preparation** — Prepared `final_heart_disease.csv` with categorical target labels (`No Disease`, `Mild`, `Moderate`, `Severe`, `Critical`), duplicate rows, and invalid edge cases to validate cleaning pipelines.
2. **Initial Exploratory Analysis** — Inspected dimensions (`dim`), sample records (`head`), structure (`str`), summary statistics (`summary`), and target class counts (`table`).
3. **Duplicate Detection & Removal** — Identified duplicate rows with `duplicated()` and removed them using `dplyr::distinct()`.
4. **Imputation Method Comparison** — Evaluated mean vs. median imputation on `trestbps` by comparing standard deviation before and after imputation.
5. **Invalid Data Detection & Handling** — Detected biologically impossible `age` values (`<= 0` or `> 120`) and filtered valid records via `subset()`.
6. **Dataset-Wide Missing Value Handling** — Demonstrated listwise deletion (`na.omit()`), numerical imputation (median for `trestbps`, `chol`, `oldpeak`, `ca`; mean for `thalch`), and mode imputation for categorical attributes (`fbs`, `restecg`, `exang`, `slope`, `thal`).
7. **Outlier Detection & Treatment** — Identified cholesterol (`chol`) outliers with `boxplot.stats()` and capped extreme values using the `1.5 × IQR` rule.
8. **Attribute Type Conversion** — Encoded `sex` into numeric factor labels (`sex_num`: `1` = Male, `0` = Female) and binned `age` into `age_group` (`Young`, `Middle_Aged`, `Senior`).
9. **Continuous Feature Normalization** — Applied Min-Max scaling `[0, 1]` to `chol` (`chol_norm`).
10. **Data Filtering** — Filtered subsets using base R `subset()` (`sex == "Male"`) and `dplyr::filter()` (`trestbps <= 120`).
11. **Feature Engineering** — Created the derived clinical ratio `bp_chol_ratio = trestbps / chol` using `dplyr::mutate()`.
12. **Class Balancing** — Balanced target classes in `num` using both random under-sampling and random over-sampling (`set.seed(42)`).
13. **Train-Test Split** — Performed an 80% / 20% random train-test split using `sample()`.
14. **Descriptive Statistics by Target Class** — Computed grouped mean and standard deviation of `age`, `trestbps`, `chol`, and `thalch` across heart disease severity levels (`num`).
15. **Cross-Category Average Comparison** — Compared mean and median maximum heart rate (`thalch`) between `Male` and `Female` patients.
16. **Cross-Category Variability Comparison** — Computed IQR, standard deviation, variance, and range of resting blood pressure (`trestbps`) across chest pain types (`cp`).

---

## Getting Started

### Prerequisites

- **R** (4.0 or higher) / **RStudio**
- Required R packages:
  ```r
  install.packages(c("dplyr", "DescTools"))
  ```

### Running the Script

1. Clone this repository:
   ```bash
   git clone https://github.com/shohagranasuvo/data-science-course-project.git
   cd data-science-course-project
   ```
2. Update the CSV file path on line 7 of `Group_04_Section_O.r` to point to the local file:
   ```r
   heart <- read.csv("final_heart_disease.csv", header = TRUE, sep = ",")
   ```
3. Run the script in RStudio or from the terminal:
   ```bash
   Rscript Group_04_Section_O.r
   ```

---

## Author

- **Shohag Rana** — [@shohagranasuvo](https://github.com/shohagranasuvo)
