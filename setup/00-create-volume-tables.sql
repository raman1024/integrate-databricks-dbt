-- CREATE CATALOG
CREATE CATALOG IF NOT EXISTS practice;

-- CREATE SCHEMA
CREATE SCHEMA IF NOT EXISTS practice.bronze;

-- CREATE A VOLUME TO UPLOAD DATA FILES
CREATE VOLUME IF NOT EXISTS practice.bronze.files;

-- CREATE TABLES
CREATE TABLE IF NOT EXISTS practice.bronze.customers;
CREATE TABLE IF NOT EXISTS practice.bronze.orders;
CREATE TABLE IF NOT EXISTS practice.bronze.order_items;
CREATE TABLE IF NOT EXISTS practice.bronze.employees;
CREATE TABLE IF NOT EXISTS practice.bronze.products;
CREATE TABLE IF NOT EXISTS practice.bronze.stores;

-- DROP TABLES
-- DROP TABLE practice.bronze.customers;
-- DROP TABLE practice.bronze.orders;
-- DROP TABLE practice.bronze.order_items;
-- DROP TABLE practice.bronze.employees;
-- DROP TABLE practice.bronze.products;
-- DROP TABLE practice.bronze.stores;
