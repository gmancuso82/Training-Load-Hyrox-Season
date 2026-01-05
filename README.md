# Training Load Patterns Before and After a Training Interruption

## Overview
This project explores how training volume changes over time using wearable activity data. The goal is to examine patterns in training load before and during a return-to-training phase, using weekly summaries and simple statistical models.

The analysis focuses on understanding variability, progression, and deviations from expected trends rather than predicting performance outcomes.

## Data
The dataset comes from a personal Strava activity export and includes activities such as indoor cycling, stair-stepper workouts, and strength training.

Key variables used:

- Activity date
- Activity type
- Move time
- Distance

All personal identifiers beyond activity-level metrics were excluded.

## Methods
The analysis was conducted in R and includes the following steps:

1. Data cleaning and filtering to relevant training activities.
2. Weekly aggregation of training volume and session counts.
3. Feature engineering, including acute and chronic training load.
4. Linear modeling of weekly training hours over from 2024.12.05 to 2026.01.03.
5. Residual analysis to diagnose model fit and identify temporal structure.

## Key Findings

- A simple linear model of training hours over time explains little overall variance.
- Residual plots reveal clear temporal structure, including periods of sustained positive and negative deviations.
- These patterns suggest changes in training behavior over time, consistent with post hyrox races, a training interruption and subsequent return-to-training phase.
- The residual structure indicates that a single linear trend is insufficient to capture the underlying dynamics of training load.

## Training Load Around Competition Periods

Weekly training volume increased leading into multiple HYROX race weekends, with limited reductions following competition. 
Aligning training load with race dates highlights sustained periods of elevated volume and rapid week-over-week changes.
Also to note, during late spring, overall training volume spike reflects the addition of seasonal activities (e.g., tennis) alongside HYROX preparation.


This visualization illustrates how cumulative training stress and recovery timing shape training dynamics across a competitive season.

![Training Load Over Time](training_load_hyrox_polished_wide.png)

## Next Steps

Potential extensions of this work include:

- Modeling training hours as a function of chronic load.
- Modeling different phases of competition training. 
- Comparing different activity types.
- Incorporating physiological recovery metrics from wearable devices.
- Exploring piecewise or nonlinear models.

## Tools
- R (base R functions)
- Posit Cloud
