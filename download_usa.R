library(httr)

ua <- "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/125.0.0.0 Safari/537.36"

now_utc <- as.POSIXct(format(Sys.time(), tz = "UTC"), tz = "UTC")
date_folder <- format(now_utc, "%Y-%m-%d")
time_tag <- format(now_utc, "%Y%m%d_%H%M")

file_path <- file.path("usa_maps", date_folder)
dir.create(file_path, recursive = TRUE, showWarnings = FALSE)

log_file <- file.path(file_path, "download_log.txt")
cat("Start:", format(now_utc, "%Y-%m-%d %H:%M:%S"), "\n", file = log_file, append = TRUE)

# Прямые ссылки на приземные карты NOAA (США)
urls <- c(
  paste0("https://www.", "ocean.weather.gov/P_w_sfc_color.png"),          # Западная часть Тихого океана (Дальний Восток, Камчатка, Япония)
  paste0("https://www.", "ocean.weather.gov/P_sfc_full_ocean_color.png"), # Весь Тихий океан (от Азии до Америки)
  paste0("https://www.", "ocean.weather.gov/A_sfc_full_ocean_color.png"), # Северная Атлантика
  paste0("https://www.", "www.wpc.ncep.noaa.gov/sfc/namussfcwbg.gif"),    # Северная Америка (подробный анализ со станциями)
  paste0("https://www.", "www.wpc.ncep.noaa.gov/sfc/akussfcwbg.gif")      # Аляска и Берингово море
)

names_out <- c(
  "NOAA_West_Pacific.png",
  "NOAA_Full_Pacific.png",
  "NOAA_North_Atlantic.png",
  "NOAA_North_America.gif",
  "NOAA_Alaska.gif"
)

downloaded <- 0

for (i in seq_along(urls)) {
  dest <- file.path(file_path, paste0(time_tag, "_", names_out[i]))
  
  res <- tryCatch(
    GET(urls[i], user_agent(ua), write_disk(dest, overwrite = TRUE), timeout(25)),
    error = function(e) NULL
  )
  
  if (!is.null(res) && status_code(res) == 200 && file.size(dest) > 0) {
    downloaded <- downloaded + 1
    cat("Downloaded:", basename(dest), "\n", file = log_file, append = TRUE)
    Sys.sleep(1)
  } else {
    if (file.exists(dest)) unlink(dest)
    cat("Skipped / Error:", names_out[i], "\n", file = log_file, append = TRUE)
  }
}

cat("Total downloaded:", downloaded, "\n", file = log_file, append = TRUE)
print(paste("Скачано карт США:", downloaded))
