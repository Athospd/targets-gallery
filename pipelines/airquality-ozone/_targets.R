library(targets)
tar_source()

list(
  tar_target(raw, datasets::airquality),
  tar_target(air, clean_air(raw)),
  tar_target(model, fit_ozone(air)),
  tar_target(coefs, coef(summary(model))),
  tar_target(by_month, monthly_means(air))
)
