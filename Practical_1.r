# Practical 1 (7COM1079) - Your Name
# Date: YYYY-MM-DD
# This script imports the bad_drivers dataset, renames columns, explores stats,
# and answers the required questions.

# --- 1) Load data -------------------------------------------------------------

# If you imported via RStudio's "Import Dataset", keep that code here instead.
# Example (adjust path to the CSV inside the cloned repo):
# For many clones the folder is "bad-drivers" and file is "bad-drivers.csv".
bad_drivers <- read.csv("bad-drivers/bad-drivers.csv", check.names = FALSE)

# Peek
cat("Rows:", nrow(bad_drivers), "\n")
print(colnames(bad_drivers))

# --- 2) Rename long columns to short, code-friendly names ---------------------
# Match the order in your dataset; these are the names described in the brief.
colnames(bad_drivers)[2] <- "nDeadDriversPerBillMiles"
colnames(bad_drivers)[3] <- "pcDeadSpeeding"
colnames(bad_drivers)[4] <- "pcDeadAlcohol"
colnames(bad_drivers)[5] <- "pcDeadUndistracted"
colnames(bad_drivers)[6] <- "pcDeadFirstAccident"
colnames(bad_drivers)[7] <- "premiums"
colnames(bad_drivers)[8] <- "lossesPerDriver"

print(colnames(bad_drivers))

# --- 3) Basic summaries -------------------------------------------------------

# Example summaries mentioned in the brief:
cat("\nMean fatal collisions per billion miles:\n")
print(mean(bad_drivers$nDeadDriversPerBillMiles, na.rm = TRUE))

cat("\nSummary of % fatalities involving alcohol:\n")
print(summary(bad_drivers$pcDeadAlcohol))
cat("SD of % fatalities involving alcohol:\n")
print(sd(bad_drivers$pcDeadAlcohol, na.rm = TRUE))

# --- 4) Answer the specific questions ----------------------------------------

# Q: Which state has the highest/lowest % fatalities caused by speeding?
idx_max_speed <- which.max(bad_drivers$pcDeadSpeeding)
idx_min_speed <- which.min(bad_drivers$pcDeadSpeeding)
state_max_speed <- bad_drivers$State[idx_max_speed]
state_min_speed <- bad_drivers$State[idx_min_speed]

cat("\nHighest % fatalities caused by speeding:", state_max_speed,
    "(", bad_drivers$pcDeadSpeeding[idx_max_speed], "% )\n", sep = "")
cat("Lowest  % fatalities caused by speeding:", state_min_speed,
    "(", bad_drivers$pcDeadSpeeding[idx_min_speed], "% )\n", sep = "")

# Q: Which state has the highest and lowest premiums?
idx_max_prem <- which.max(bad_drivers$premiums)
idx_min_prem <- which.min(bad_drivers$premiums)
state_max_prem <- bad_drivers$State[idx_max_prem]
state_min_prem <- bad_drivers$State[idx_min_prem]

cat("\nHighest premiums:", state_max_prem,
    "(", bad_drivers$premiums[idx_max_prem], ")\n", sep = "")
cat("Lowest  premiums:", state_min_prem,
    "(", bad_drivers$premiums[idx_min_prem], ")\n", sep = "")

# --- 5) Optional: quick checks/prints ----------------------------------------

# Show first few rows to verify:
cat("\nFirst 5 rows:\n")
print(head(bad_drivers, 5))
