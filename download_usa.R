library(httr)

ua <- "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/125.0.0.0 Safari/537.36"

now_utc <- as.POSIXct(format(Sys.time(), tz = "UTC"), tz = "UTC")
date_folder <- format(now_utc, "%Y-%m-%d")
time_tag <- format(now_utc, "%Y%m%d_%H%M")

file_path <- file.path("usa_maps", date_folder)
dir.create(file_path, recursive = TRUE, showWarnings = FALSE)

log_file <- file.path(file_path, "download_log.txt")
cat("Start:", format(now_utc, "%Y-%m-%d %H:%M:%S"), "\n", file = log_file, append = TRUE)

# Склеиваем базовые пути, чтобы не повредить при копировании
opc <- paste0("https://", "ocean.", "weather.gov/shtml/")
wpc <- paste0("https://", "www.", "wpc.ncep.noaa.gov/sfc/")

urls <- c(
  paste0(opc, "P_w_00hrsfc.gif"),     # Запад Тихого океана (Дальний Восток, Камчатка, Япония)
  paste0(opc, "P_full_00hrsfc.gif"),  # Весь Тихий океан (как на твоей картинке)
  paste0(opc, "A_full_00hrsfc.gif"),  # Северная Атлантика
  paste0(wpc, "namussfcwbg.gif"),     # Северная Америка
  paste0(wpc, "akussfcwbg.gif")       # Аляска и Берингово море
)

names_out <- c(
  "NOAA_West_Pacific.gif",
  "NOAA_Full_Pacific.gif",
  "NOAA_North_Atlantic.gif",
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
    status_txt <- if (!is.null(res)) paste("HTTP", status_code(res)) else "Connection error"
    cat("Error [", names_out[i], "]:", status_txt, "\n", file = log_file, append = TRUE)
  }
}

cat("Total downloaded:", downloaded, "\n", file = log_file, append = TRUE)
