CREATE DATABASE IF NOT EXISTS realtime_analytics;

USE realtime_analytics;

CREATE TABLE IF NOT EXISTS sensor_data (
    id INT AUTO_INCREMENT,
    device_id VARCHAR(50),
    temperature FLOAT,
    humidity FLOAT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_id PRIMARY KEY (id)
);

SELECT * FROM sensor_data
ORDER BY created_at DESC;

-- Create SQL-based real-time aggregations

-- Total readings received

SELECT COUNT(*) AS total_readings
FROM sensor_data;

-- Average temperature

SELECT
    ROUND(AVG(temperature), 2) AS average_temperature
FROM sensor_data;

-- Maximum temperature

SELECT
    MAX(temperature) AS maximum_temperature
FROM sensor_data;

-- Device-wise analytics

SELECT
    device_id,
    COUNT(*) AS total_readings,
    ROUND(AVG(temperature), 2) AS avg_temperature,
    ROUND(AVG(humidity), 2) AS avg_humidity,
    MAX(temperature) AS max_temperature
FROM sensor_data
GROUP BY device_id;

-- Analytics for the last 5 minutes

SELECT
    COUNT(*) AS total_readings,
    ROUND(AVG(temperature), 2) AS avg_temperature,
    ROUND(AVG(humidity), 2) AS avg_humidity
FROM sensor_data
WHERE created_at >= NOW() - INTERVAL 5 MINUTE;

-- Temperature readings grouped by minute

SELECT
    DATE_FORMAT(created_at, '%Y-%m-%d %H:%i') AS reading_minute,
    ROUND(AVG(temperature), 2) AS avg_temperature
FROM sensor_data
GROUP BY reading_minute
ORDER BY reading_minute;


-- Implement an alert system using MySQL triggers

-- If temperature exceeds 40°C, generate an alert.

CREATE TABLE sensor_alerts (
    alert_id INT AUTO_INCREMENT PRIMARY KEY,
    device_id VARCHAR(50),
    temperature FLOAT,
    alert_message VARCHAR(255),
    alert_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //
CREATE TRIGGER high_temperature_alert
AFTER INSERT ON sensor_data
FOR EACH ROW
BEGIN
    IF NEW.temperature > 40 THEN
        INSERT INTO sensor_alerts
        (
            device_id,
            temperature,
            alert_message
        )
        VALUES
        (
            NEW.device_id,
            NEW.temperature,
            'WARNING: High Temperature Detected!'
        );
    END IF;
END //
DELIMITER ;

SELECT * FROM sensor_alerts
ORDER BY alert_time DESC;
