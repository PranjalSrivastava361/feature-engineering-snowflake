# feature-engineering-snowflake

End-to-end feature engineering and feature store pipeline using Snowflake

# Feature Engineering Using Snowflake and Feature Stores

## Objective

This project demonstrates an end-to-end feature engineering workflow using Snowflake.
Raw transactional data is transformed into reusable features and stored in a Feature Store.
An ML-ready dataset is prepared entirely inside Snowflake.

## Architecture

RAW_DATA.ORDERS → RAW_DATA.USER_FEATURES → FEATURE_STORE.USER_FEATURES_V1 → ML.TRAINING_DATA

## Tech Stack

- Snowflake (Azure)
- Snowflake SQL
- Feature Store (Schema-based)

## Workflow

1. Raw data creation in Snowflake
2. Feature engineering using SQL aggregations
3. Storing features in a Feature Store
4. Preparing ML-ready training data

## Video Walkthrough

(Add your Google Drive / OneDrive video link here)

## Author

Pranjal, IIIT Allahabad
