library(tidyverse)
library(lubridate)
library(forecast)
library(ggplot2)
library(scales)

# --- 1. Data Simulation ---
# Simulating historical Mombasa Auction data (Tea and Coffee)
set.seed(2025)

generate_auction_data <- function(commodity, base_price, volatility) {
  dates <- seq(as.Date("2020-01-01"), as.Date("2024-12-01"), by = "month")
  n <- length(dates)
  prices <- base_price + cumsum(rnorm(n, mean = 0.05, sd = volatility))
  
  data.frame(
    date = dates,
    commodity = commodity,
    price_usd_kg = pmax(prices, 1.5) # Ensure price doesn't go below floor
  )
}

tea_data <- generate_auction_data("Tea (BP1)", 2.2, 0.15)
coffee_data <- generate_auction_data("Coffee (AA)", 4.5, 0.35)

auction_df <- rbind(tea_data, coffee_data)

# --- 2. Visualization ---
plot_trends <- function(df) {
  ggplot(df, aes(x = date, y = price_usd_kg, color = commodity)) +
    geom_line(size = 1) +
    geom_smooth(method = "loess", linetype = "dashed", alpha = 0.1) +
    labs(
      title = "Mombasa Auction Price Trends (2020-2024)",
      subtitle = "Historical Analysis of Tea and Coffee Index",
      x = "Year",
      y = "Price (USD/kg)",
      color = "Commodity"
    ) +
    theme_minimal() +
    scale_y_continuous(labels = dollar_format()) +
    theme(legend.position = "bottom")
}

# Save visual
ggsave("price_trends_2025.png", plot = plot_trends(auction_df), width = 10, height = 6)

# --- 3. Predictive Modeling (ARIMA) ---
predict_commodity <- function(df, commodity_name, months_ahead = 6) {
  sub_data <- df %>% filter(commodity == commodity_name) %>% pull(price_usd_kg)
  ts_data <- ts(sub_data, frequency = 12)
  
  model <- auto.arima(ts_data)
  fcast <- forecast(model, h = months_ahead)
  
  return(fcast)
}

cat("\n--- 2025 Forecast Summary ---\n")
tea_forecast <- predict_commodity(auction_df, "Tea (BP1)")
coffee_forecast <- predict_commodity(auction_df, "Coffee (AA)")

print("Tea Forecast (Next 6 Months):")
print(tea_forecast)

# --- 4. Export Clean Data ---
write.csv(auction_df, "mombasa_auction_cleaned.csv", row.names = FALSE)
cat("\nAnalysis complete. Data exported to 'mombasa_auction_cleaned.csv' and plot saved.")