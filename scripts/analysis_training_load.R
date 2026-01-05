# ---- Load data ----
df_strava <- read.csv("data/raw/activities.csv")

# ---- Parse date ----
x <- as.character(df_strava[["Activity.Date"]])
dt <- strptime(x, format = "%b %d, %Y, %I:%M:%S %p")
df_strava$date <- as.Date(dt)

# ---- Filter training activities ----
keep_types <- c("Ride","E-Bike Ride","Stair-Stepper","Weight Training","Workout","Rowing","Run")
df_train <- df_strava[df_strava$Activity.Type %in% keep_types, ]

# ---- Weekly summary ----
df_train$Distance <- as.numeric(df_train$Distance)
df_train$Moving.Time <- as.numeric(df_train$Moving.Time)
df_train$hours <- df_train$Moving.Time / 3600

df_train$week <- as.Date(df_train$date - (as.POSIXlt(df_train$date)$wday + 6) %% 7)

weekly <- aggregate(cbind(hours, Distance) ~ week, data = df_train, FUN = sum, na.rm = TRUE)
weekly$sessions <- aggregate(date ~ week, data = df_train, FUN = length)$date
weekly <- weekly[order(weekly$week), ]

# ---- Events (HYROX + interruptions) ----
events <- data.frame(
  date = as.Date(c("2025-02-03","2025-03-08","2025-04-26","2025-05-30","2025-06-05","2025-12-09")),
  label = c("HYROX Vegas","HYROX DC","HYROX (Apr)","HYROX NYC","Training Interruption","Training Interruption"),
  type  = c("HYROX race weekend","HYROX race weekend","HYROX race weekend","HYROX race weekend",
            "Training interruption","Training interruption"),
  stringsAsFactors = FALSE
)

# ---- Plot ----
install.packages("ggplot2")  # you can comment this out after first run
library(ggplot2)

p <- ggplot() +
  geom_line(data = weekly, aes(x = week, y = hours, color = "Weekly training hours"), linewidth = 0.6) +
  geom_point(data = weekly, aes(x = week, y = hours, color = "Weekly training hours"), size = 1.5) +
  geom_vline(data = events, aes(xintercept = date, color = type, linetype = type), linewidth = 0.8) +
  scale_color_manual(
    name = "",
    values = c("Weekly training hours" = "black",
               "HYROX race weekend" = "blue",
               "Training interruption" = "red")
  ) +
  scale_linetype_manual(
    name = "",
    values = c("HYROX race weekend" = "dashed",
               "Training interruption" = "dotted")
  ) +
  guides(
    color = guide_legend(order = 1, override.aes = list(linetype = c("solid","dashed","dotted"))),
    linetype = "none"
  ) +
  labs(title = "Training Load Over Time (HYROX race weekends)",
       x = "Week",
       y = "Weekly Training Hours") +
  theme_minimal() +
  theme(legend.position = "right")

# ---- Export ----
ggsave("training_load_hyrox_polished_wide.png", plot = p, width = 16, height = 6, dpi = 250)

