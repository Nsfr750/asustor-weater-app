# Changelog

All significant changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/lang/it/spec/v2.0.0.html).

## [1.2.2] - 2027-01-01

### Fixed - 2027-01-01

- Statistics were never saved: `daily_weather` table stayed empty because `save_daily_weather()` was never called
- Daily weather summary now saved on every forecast request (one row per city+date)
- Case-insensitive city matching in statistics queries (`COLLATE NOCASE`) - "roma" now matches "Roma"
- ADM desktop icon now appears automatically: added `adm-desktop` section in `config.json` (custom web app on port 8000)

### Added - 2027-01-01

- Dynamic copyright year in the footer (automatically shows the current year)
- Flask context processor that injects the copyright string into all templates
- Centralized copyright string in `version.py` (`__copyright__`)
- Daily aggregates from Open-Meteo: `temperature_2m_mean`, `pressure_msl_mean`, `wind_speed_10m_mean`

### Changed - 2027-01-01

- Footer in `index.html` and `stats.html` now renders `{{ copyright }}` from `version.py`
- `__copyright__` in `version.py` and `apkg-tools.py` computed dynamically with `datetime.now().year`
- Copyright headers updated to 2024-2027
- `apkg-tools.py`: package filter now excludes `.git`, `.github`, `__pycache__`, `*.apk`, `*.pyc` from data archive (APK size reduced from ~1.5 MB to ~91 KB)
- `post-install.sh`: removed manual icon copy hacks - ADM creates the desktop icon natively via `config.json`
- `post-uninstall.sh`: removed obsolete desktop icon cleanup
- `config.json`: added `register.port` for port 8000 registration

## [1.2.1] - 2026-08-19

### Fixed - 2026-08-19

- **Critical**: Resolved segmentation fault during installation by simplifying config.json structure
- Fixed app startup issues by adding automatic Python dependency installation
- Improved start-stop.sh script with proper logging and error handling
- Removed problematic external library dependencies from scripts

### Added - 2026-08-19

- Automatic pip dependency installation during post-install
- Enhanced logging system for debugging startup issues
- Desktop entry file creation for ADM integration
- Multiple icon copy paths for better ADM compatibility
- Type hints and documentation to apkg-tools.py

### Changed - 2026-08-19

- Simplified config.json to avoid app-upload.cgi crashes
- Improved post-install.sh with dependency management
- Enhanced start-stop.sh with detailed error messages
- Updated post-uninstall.sh for proper cleanup

## [1.2.0] - 2026-05-17

### Added - 2026-05-17

- Updated CONTROL scripts for correct file paths
- Updated all documentation to English language
- Fixed version consistency across all configuration files
- Improved package build scripts and installation process

## [1.1.0] - 2026-04-13

### Added - 2026-04-13

- **SQLite database** for storing historical data
- **Statistics page** (`/stats`) with interactive charts (Chart.js)
- **Automatic storage** of weather data with every search
- **Historical charts**: temperature (max/avg/min), humidity, pressure, wind
- **Hourly trend** for the last 24 hours with dual axes
- **Summary cards** with key statistics
- **Multilingual support (IT/EN)** with language selector in the navigation menu
- **Complete internationalization system** (backend + frontend)
- API endpoints for language management (`/api/language`, `/api/translations`)
- Period selector: 7, 30, 90 days, or 1 year
- Navigation menu between Home and Statistics
- API endpoints for statistical data (`/api/stats/*`)
- Automatic cleanup of old data (configurable)

### Changed - 2026-04-13

- ADM compatibility extended to version 2.0+ (previously 4.0+)
- Removed screenshot requirement from `apkg.xml` for ADM 2.0
- Project structure: files divided into `CONTROL/` and `data/` (standard ASUSTOR APK format)
- Added `icon-enable.png` and `icon-disable.png` icons for ADM desktop view
- Automatic installation: app launches automatically upon completion of installation
- Improved `install.sh` script for copying files to the app root (`CONTROL/` and `data/`)
- Updated `uninstall.sh` script for removing the ADM desktop symlink

## [1.0.0] - 2026-04-10

### Added - 2026-04-10

- Initial release of the Weather app for ASUSTOR NAS
- **Migration to Open-Meteo API** - No API key required
- Current weather support with descriptions in Italian
- 5-day forecast with minimum/maximum temperatures
- Italian interface
- Integrated SVG weather icons with a modern design
- Support for any city worldwide
- User preferences (city) saved in localStorage
- Multilingual support (Italian/English)
- ASUSTOR APK package compatible with App Central
- Automated installation, startup, and shutdown scripts

### Technical Features

- Python Flask backend
- HTML5, CSS3, and vanilla JavaScript frontend
- RESTful API for weather data
- Compatibility with ASUSTOR ADM 2.0+
- Configurable port 8000
- Built-in SQLite database

---

© Copyright 2024-2027 Nsfr750 - All rights reserved.
