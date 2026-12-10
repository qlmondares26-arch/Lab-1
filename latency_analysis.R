
# ==========================================
# LATENCY ANALYSIS
# Research Technique with Statistical Methods
# Prepared by: Luzvilla Mondares
# ==========================================


# 1. LOAD THE SAMPLE DATASET

csv_file <- file.choose()
setwd(dirname(csv_file))

data <- read.csv(csv_file, stringsAsFactors = FALSE)

# Convert timestamp into date and time format
data$timestamp <- as.POSIXct(
  data$timestamp,
  format = "%Y-%m-%d %H:%M:%S"
)

# Display first six rows
head(data)

# Check dataset structure
str(data)


# 2. PRINT SUMMARY STATISTICS FOR EACH VARIABLE

# Summary statistics for all variables
summary(data)

# Detailed statistics for numeric variables
numeric_data <- data[sapply(data, is.numeric)]

statistics <- data.frame(
  Variable = names(numeric_data),
  Mean = sapply(numeric_data, mean, na.rm = TRUE),
  Median = sapply(numeric_data, median, na.rm = TRUE),
  SD = sapply(numeric_data, sd, na.rm = TRUE),
  Min = sapply(numeric_data, min, na.rm = TRUE),
  Max = sapply(numeric_data, max, na.rm = TRUE)
)

# Display results
print(statistics)

# Save summary statistics
write.csv(statistics,
          "summary_statistics.csv",
          row.names = FALSE)


# 3. PLOT A HISTOGRAM OF RESPONSE TIME

# Save histogram as PNG
png("response_time_histogram.png",
    width = 1000,
    height = 700)

hist(data$latency_ms,
     main = "Distribution of Response Time",
     xlab = "Latency (milliseconds)",
     ylab = "Number of Observations",
     col = "red",
     border = "white")

dev.off()

# Display histogram in RStudio
hist(data$latency_ms,
     main = "Distribution of Response Time",
     xlab = "Latency (milliseconds)",
     ylab = "Number of Observations",
     col = "red",
     border = "white")


# 4. COMPLETION MESSAGE

cat("\nLATENCY ANALYSIS COMPLETED SUCCESSFULLY!\n")
cat("Total observations:", nrow(data), "\n")
cat("Total variables:", ncol(data), "\n")

