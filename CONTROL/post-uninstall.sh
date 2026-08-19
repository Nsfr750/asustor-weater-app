#!/bin/sh

# Post-uninstall script to clean up desktop entries
# Remove desktop entry file
rm -f /usr/local/AppCentral/desktop/applications/weather-app.desktop
# Remove icon
rm -f /usr/local/AppCentral/desktop/weather-app.png

exit 0
