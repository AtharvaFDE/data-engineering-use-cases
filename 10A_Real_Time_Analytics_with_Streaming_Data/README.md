# 📊 Real-Time Analytics with Streaming Data

## 📌 Project Overview

This project implements a beginner-friendly **Real-Time Analytics System** using Python, MySQL, and Jupyter Notebook.

The system simulates IoT sensor devices that continuously generate temperature and humidity readings. Incoming data is stored in MySQL, analyzed using SQL queries, and visualized through Python dashboards.

It also uses MySQL Triggers to automatically detect high-temperature events and generate alerts.

## 🎯 Project Objectives

- Ingest real-time sensor data into MySQL.
- Continuously generate and process incoming data.
- Perform SQL-based data aggregations.
- Analyze temperature and humidity metrics.
- Build real-time dashboards using Python.
- Implement automated alerts using MySQL Triggers.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Python | Data generation and processing |
| MySQL | Database management |
| Jupyter Notebook | Development environment |
| Pandas | Data analysis |
| Matplotlib | Data visualization |
| MySQL Connector | Python-MySQL connectivity |
| SQL | Data aggregation and analysis |

## 📁 Project Structure

```text
Real_Time_Analytics_Project/
│
├── 01_data_ingestion.ipynb
│
├── 02_sql_analytics.ipynb
│
├── 03_live_dashboard.ipynb
│
├── requirements.txt
│
└── README.md
```

## ⚙️ Installation and Setup

### 1. Clone the Repository

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
```

### 2. Navigate to the Project Folder

```bash
cd Real_Time_Analytics_Project
```

### 3. Install Required Libraries

```bash
pip install -r requirements.txt
```

### 4. Create MySQL Database

Open MySQL Workbench and execute:

```sql
CREATE DATABASE realtime_analytics;

USE realtime_analytics;
```

### 5. Create Sensor Data Table

```sql
CREATE TABLE sensor_data (
    id INT AUTO_INCREMENT PRIMARY KEY,
    device_id VARCHAR(50),
    temperature FLOAT,
    humidity FLOAT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

### 6. Configure MySQL Connection

Update your MySQL credentials in the Python notebook:

```python
connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password="YOUR_MYSQL_PASSWORD",
    database="realtime_analytics"
)
```

Replace `YOUR_MYSQL_PASSWORD` with your MySQL password.

## 🚀 Project Implementation

### 1. Data Ingestion

- Generate simulated IoT sensor readings.
- Create multiple sensor devices.
- Continuously insert temperature and humidity readings into MySQL.

### 2. SQL Analytics

Perform SQL-based aggregations:

- Total sensor readings.
- Average temperature.
- Maximum temperature.
- Device-wise analytics.
- Last 5-minute analytics.
- Minute-wise temperature analysis.

### 3. Alert System

Implement MySQL Triggers to automatically detect high-temperature readings.

**Alert Condition:**

```text
Temperature > 40°C
```

When the temperature exceeds 40°C, an alert is automatically inserted into the `sensor_alerts` table.

### 4. Real-Time Dashboard

Build dashboards using Python and Matplotlib to visualize:

- Temperature monitoring.
- Humidity monitoring.
- Average temperature.
- Maximum temperature.
- Total sensor readings.

The dashboard refreshes periodically to display updated metrics.

## 📊 Expected Results

The project provides:

- Continuous IoT sensor data ingestion.
- Real-time database updates.
- SQL-based analytical reports.
- Temperature and humidity visualizations.
- Automated high-temperature alerts.

## 📚 Learning Outcomes

Through this project, I learned:

- Python and MySQL integration.
- Real-time data ingestion concepts.
- SQL aggregations and analytical queries.
- MySQL Triggers.
- Data visualization using Matplotlib.
- Building beginner-level real-time analytics solutions.

## 🔮 Future Enhancements

- Integrate actual IoT devices.
- Implement Apache Kafka for scalable streaming.
- Build interactive dashboards using Streamlit.
- Add email notifications for critical alerts.
- Implement advanced real-time data processing.

## 👨‍💻 Author

**Atharva**

Software Developer | Python | MySQL | Data Analytics

---

⭐ If you find this project useful, consider giving this repository a star!
