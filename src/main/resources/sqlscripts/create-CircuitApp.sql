CREATE DATABASE IF NOT EXISTS CircuitApp;

CREATE TABLE CircuitApp.circuits (
    `circuit_id` INT AUTO_INCREMENT,
    `circuit_number` VARCHAR(255),
    `circuit_type` VARCHAR(255),
    `voltage` DOUBLE,
    `max_amps` DOUBLE,
    `status` VARCHAR(255),
PRIMARY KEY (circuit_id)) ENGINE=MyISAM DEFAULT CHARSET=latin1;

CREATE TABLE CircuitApp.circuit_endpoints (
    `circuit_endpoint_id` INT AUTO_INCREMENT,
    `circuit_id` INT,
    `endpoint_type` VARCHAR(255),
    `endpoint_reference` VARCHAR(255),
PRIMARY KEY (circuit_endpoint_id)) ENGINE=MyISAM DEFAULT CHARSET=latin1;

CREATE TABLE CircuitApp.circuit_readings (
    `circuit_reading_id` INT AUTO_INCREMENT,
    `circuit_id` INT,
    `current_amps` DOUBLE,
    `power_kw` DOUBLE,
    `recorded_at` DATETIME,
PRIMARY KEY (circuit_reading_id)) ENGINE=MyISAM DEFAULT CHARSET=latin1;

USE drcvelocity;
