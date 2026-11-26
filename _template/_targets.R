library(targets)
tar_source()
tar_option_set(packages = character())

list(
  tar_target(data, load_data())
)
