# NOAA Surface Weather Maps Archive

Automated archival repository for surface synoptic analysis charts issued by the **National Oceanic and Atmospheric Administration (NOAA)** — specifically the **Ocean Prediction Center (OPC)** and the **Weather Prediction Center (WPC)**.

The archive is updated automatically four times a day via **GitHub Actions** using an R script (`download_usa.R`).

---

##  Archived Charts

Every scheduled run downloads 4 full-resolution surface analysis charts covering the Pacific Ocean, North Atlantic, and North America:

| Output Filename Suffix | Region & Coverage | Issuing Center | Update Frequency |
| :--- | :--- | :--- | :--- |
| `*_NOAA_West_Pacific.gif` | Western North Pacific (Far East, Japan, Kamchatka, Kuril Islands) | NOAA OPC | Every 6 hours (`00`, `06`, `12`, `18 UTC`) |
| `*_NOAA_Full_Pacific.gif` | Full North Pacific Ocean (Asia to North America, Bering Sea, Alaska) | NOAA OPC | Every 6 hours (`00`, `06`, `12`, `18 UTC`) |
| `*_NOAA_North_Atlantic.gif` | North Atlantic Ocean | NOAA OPC | Every 6 hours (`00`, `06`, `12`, `18 UTC`) |
| `*_NOAA_North_America.gif` | North America (CONUS & Canada surface stations, fronts, isobars) | NOAA WPC | Every 3 hours |

---

##  Repository Structure

```text
.
├── .github/
│   └── workflows/
│       └── download.yml        # GitHub Actions workflow configuration
├── usa_maps/
│   └── YYYY-MM-DD/             # Daily archive folders (UTC date)
│       ├── YYYYMMDD_HHMM_NOAA_West_Pacific.gif
│       ├── YYYYMMDD_HHMM_NOAA_Full_Pacific.gif
│       ├── YYYYMMDD_HHMM_NOAA_North_Atlantic.gif
│       ├── YYYYMMDD_HHMM_NOAA_North_America.gif
│       └── download_log.txt    # Execution and download status log
├── download_usa.R              # Main R download script
├── LICENSE                     # Code license (MIT)
└── README.md                   # Project documentation
```

---

##  Automation & Setup

### Schedule (GitHub Actions)
The workflow runs automatically via `cron` at **02:30, 08:30, 14:30, and 20:30 UTC** (approximately 2.5 hours after each primary synoptic observation time `00Z`, `06Z`, `12Z`, `18Z` to ensure all charts are published on NOAA servers). Manual runs are also supported via `workflow_dispatch`.

### Local Execution
To run the script locally, ensure **R** (`>= 4.0`) and the `httr` package are installed:

```r
install.packages("httr")
source("download_usa.R")
```

---

##  Data Sources & Attribution

All meteorological charts are retrieved directly from official public portals of the **National Weather Service (NWS) / NOAA**:

* **NOAA Ocean Prediction Center (OPC) — Pacific Analysis:**  
  [https://weather.gov](https://weather.gov)
* **NOAA Ocean Prediction Center (OPC) — Atlantic Analysis:**  
  [https://weather.gov](https://weather.gov)
* **NOAA Weather Prediction Center (WPC) — Surface Analysis:**  
  [https://noaa.gov](https://noaa.gov)

---

##  Licenses & Terms of Use

### 1. Meteorological Data (Public Domain)
Weather charts, maps, and data produced by **NOAA / National Weather Service (NWS)** are works of the United States Federal Government and are in the **Public Domain** under [17 U.S.C. § 105](https://cornell.edu).  
* **Attribution:** *Source: National Oceanic and Atmospheric Administration (NOAA) / National Weather Service (NWS).*
* **Disclaimer:** *Archived charts are provided for educational, research, and historical reference purposes only and must not be used for operational navigation or life-safety decisions.*

### 2. Source Code (`download_usa.R` & Workflows)
The automation scripts and repository configuration are licensed under the **MIT License**. See the `LICENSE` file for details.
