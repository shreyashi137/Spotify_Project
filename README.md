# 🎵 Spotify Songs Data Analysis

## 📌 Project Overview

This project focuses on **data cleaning, exploratory data analysis (EDA), and visualization** of a Spotify songs dataset. It also demonstrates how to **connect Python with MySQL** and store the cleaned dataset into a database for further querying and analysis.

The analysis covers:

* Genre distribution and trends
* Most popular songs & artists
* Language distribution
* Duration and popularity patterns
* Artist-level and year-wise analysis
* SQL integration for database storage

---

## 📂 Dataset Information

Each row in the dataset represents a song, with the following columns:

* **song\_id** → Unique identifier for each song
* **song\_title** → Title of the song
* **artist** → Singer/Band/Musician
* **album** → Album name
* **genre** → Style/category (Pop, Rock, Classical, etc.)
* **release\_date** → Official release date
* **duration** → Song length (seconds/minutes)
* **popularity** → Popularity score
* **stream** → Number of times the song was streamed
* **language** → Song language
* **explicit\_content** → Explicit lyrics (Yes/No)
* **label** → Music company
* **composer** → Music writer
* **producer** → Producer of the song
* **collaboration** → Whether it’s a collab (Yes/No)
* **popularity\_Tier** → Categorized as *Low, Mid, Hit*
* **Year** → Extracted release year

---

## ⚙️ Data Preprocessing

1. **Converted** `release_date` to datetime format.
2. **Handled missing values**:

   * Duration → Filled with median
   * Language → Filled with `"Unknown"`
   * Collaboration → Filled with `"No"`
3. **Created a new feature** → `popularity_Tier` (*Low, Mid, Hit*)

---

## 📊 Exploratory Data Analysis (EDA)

### 🔹 Genre Analysis

* Count of songs per genre

### 🔹 Most Popular Songs / Artists

* Top 10 songs ranked by popularity
* Top 10 artists by total streams

### 🔹 Streams by Genre

* Total streams aggregated by music genre

### 🔹 Explicit vs Non-Explicit

* Compared average popularity of explicit vs non-explicit songs

### 🔹 Trends by Year

* Yearly distribution of streams

### 🔹 Duration Distribution

* Histogram & Boxplot by genre

### 🔹 Correlation Heatmap

* Relationships between **duration, popularity, streams, etc.**

### 🔹 Language Distribution

* Pie chart of different languages

### 🔹 Artist Frequency

* Top 10 artists with most songs

### 🔹 Popularity by Genre

* Bar chart showing average popularity of each genre

---

## 📌 Key Visualizations

* 📈 **Heatmap** → Correlations between features
* 🥧 **Pie Chart** → Language distribution
* 📊 **Bar Plots** → Top artists, streams by genre, popularity by genre
* 📉 **Histograms & Boxplots** → Duration analysis

---

## 🗄️ Database Integration (MySQL)

The cleaned dataset is stored in a **MySQL database** for further querying.

### 🔹 Connection Code

```python
import mysql.connector
from sqlalchemy import create_engine

# MySQL Connection
Mydb = mysql.connector.connect(
    host="127.0.0.1",
    username="root",
    password="Shreyashi137",
    database="Spotify"
)
print("You Successfully Connected To The Database")

# SQLAlchemy Engine
Engine = create_engine("mysql+mysqlconnector://root:Shreyashi137@127.0.0.1/Spotify")

# Save DataFrame into MySQL
df.to_sql("Spotify_Songs", con=Engine, if_exists="replace", index=False)
```

---

## 🚀 How to Run the Project

1. **Install dependencies**

```bash
pip install pandas numpy matplotlib seaborn mysql-connector-python sqlalchemy
```

2. **Run Jupyter Notebook / Python script**

   * Load & clean dataset
   * Perform EDA & visualizations

3. **Connect to MySQL**

   * Ensure MySQL is installed & running
   * Create a database named `Spotify`
   * Run the Python SQL integration code

---

## 📌 Future Enhancements

* Build an **interactive dashboard** (Power BI / Streamlit / Tableau)
* Perform **predictive modeling** (e.g., predicting popularity or streams)
* Implement **recommendation system** based on similarity of songs/artists

---

## 📷 Sample Outputs

* ✅ Top Artists by Streams (Bar Chart)
* ✅ Genre Popularity Distribution (Bar Plot)
* ✅ Language Distribution (Pie Chart)
* ✅ Correlation Heatmap

---

## 👩‍💻 Author

**Shreyashi Chavan**
📊 Data Analytics Enthusiast | Python • SQL • Power BI • Machine Learning
