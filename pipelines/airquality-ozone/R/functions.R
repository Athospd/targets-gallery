# Days with every measurement.
clean_air <- function(data) data[stats::complete.cases(data), ]

fit_ozone <- function(data) stats::lm(Ozone ~ Temp + Wind + Solar.R, data = data)

monthly_means <- function(data) stats::aggregate(Ozone ~ Month, data = data, FUN = mean)
