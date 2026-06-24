# Nairobi Tea Index 2025

An R-based analysis tool for visualizing and predicting historical tea and coffee auction prices at the Mombasa exchange.

## Features
- **Historical Trend Visualization**: Compares Tea (BP1) and Coffee (AA) prices from 2020 to 2025.
- **Forecasting**: Uses ARIMA (AutoRegressive Integrated Moving Average) to predict prices for the next 6 months.
- **Data Export**: Generates cleaned datasets and high-resolution plots for reporting.

## Installation

Ensure you have R installed, then install the required libraries:

```r
install.packages(c("tidyverse", "lubridate", "forecast", "ggplot2", "scales"))
```

## Usage

1. Open `auction_analysis.R` in RStudio or your preferred IDE.
2. Run the script to generate synthetic data based on Mombasa market volatility patterns.
3. View `price_trends_2025.png` for the visual summary.
4. Check the console for the 2025 statistical forecast.

## Data Source
This project simulates price movements observed at the East African Tea Trade Association (EATTA) and Nairobi Coffee Exchange based on public historical volatility benchmarks.