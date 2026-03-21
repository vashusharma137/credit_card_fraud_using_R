# Credit Card Fraud Detection & Analytics using R

## 📌 Project Overview

This project focuses on detecting fraudulent credit card transactions using data analytics and machine learning techniques in R.

Credit card fraud is a major challenge in the financial sector because fraudulent transactions are extremely rare compared to legitimate ones. This imbalance makes fraud detection a difficult task.

In this project, we perform:

* Exploratory Data Analysis (EDA)
* Data Visualization
* Predictive Modeling using Logistic Regression

---

## 📊 Dataset

* Dataset: Credit Card Transactions
* File used: `creditcard.csv`
* Contains:

  * Time, Amount
  * PCA-transformed features (V1–V28)
  * Target variable: `Class`

    * 0 → Legitimate
    * 1 → Fraud

⚠️ Note: Dataset is not included in this repository due to size constraints.

---

## 🛠️ Technologies & Libraries Used

* R Programming Language
* Tidyverse

  * `ggplot2` → Data Visualization
  * `dplyr` → Data Manipulation
* `stats` → Logistic Regression

---

## 🔍 Project Workflow

### 1. Data Loading

* Dataset is loaded using `read.csv()`

### 2. Exploratory Data Analysis (EDA)

* Visualized class distribution (Fraud vs Legit)
* Analyzed transaction amount distribution using log scale

### 3. Handling Imbalance

* Observed that fraud cases are very rare (<1%)
* This affects model performance and evaluation

### 4. Model Building

* Used Logistic Regression (`glm`)
* Data split:

  * 80% Training
  * 20% Testing

### 5. Prediction

* Model predicts probability of fraud
* Threshold of 0.5 used for classification

### 6. Evaluation

* Confusion Matrix used to evaluate performance
* Key metrics:

  * True Positives
  * False Positives
  * False Negatives

---

## 📈 Results

* Model successfully identifies patterns in fraudulent transactions
* However, some fraud cases are missed (False Negatives)

👉 This indicates need for improvement using advanced techniques like:

* SMOTE (oversampling)
* Random Forest / XGBoost
* Threshold tuning

---

## 🚀 How to Run the Project

1. Clone the repository:

```bash
git clone https://github.com/<your-username>/<repo-name>.git
```

2. Navigate to project folder:

```bash
cd <repo-name>
```

3. Add dataset:

* Place `creditcard.csv` in the root directory

4. Run the R script:

```r
source("creditcard_project.R")
```

---

## 📁 Project Structure

```
creditcard_project/
│── creditcard_project.R
│── README.md
│── unit_2_hns_project.pdf
│── creditcard.csv (not included)
```

---

## 📌 Conclusion

This project demonstrates how data visualization and machine learning can be used to detect fraudulent transactions.

Although Logistic Regression provides a baseline solution, handling class imbalance and improving recall remains a key challenge.

---

## 👨‍💻 Contributors

* Vishal Sharma (2023UCM2321)
* Shatrughan (2023UCM2386)
* Kawal Yadav (2023UCM2373)

---

## ⭐ Future Improvements

* Apply SMOTE for balancing dataset
* Use advanced ML models
* Optimize classification threshold
* Deploy model as a real-time fraud detection system

---

## 📜 License

This project is for academic purposes only.
