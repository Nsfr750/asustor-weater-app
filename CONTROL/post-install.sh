#!/bin/sh

# Post-install script with dependency installation
APKG_PKG_DIR=/usr/local/AppCentral/weather-app
PYTHON_CMD=/usr/local/bin/python3

case "$APKG_PKG_STATUS" in

	install)
		# Make main script executable
		if [ -f "$APKG_PKG_DIR/data/app.py" ]; then
			chmod 755 "$APKG_PKG_DIR/data/app.py"
		fi
		# Install Python dependencies
		if [ -f "$PYTHON_CMD" ] && [ -f "$APKG_PKG_DIR/data/requirements.txt" ]; then
			"$PYTHON_CMD" -m pip install -r "$APKG_PKG_DIR/data/requirements.txt" --user --quiet
		fi
		;;
	upgrade)
		# Make main script executable
		if [ -f "$APKG_PKG_DIR/data/app.py" ]; then
			chmod 755 "$APKG_PKG_DIR/data/app.py"
		fi
		# Install/upgrade Python dependencies
		if [ -f "$PYTHON_CMD" ] && [ -f "$APKG_PKG_DIR/data/requirements.txt" ]; then
			"$PYTHON_CMD" -m pip install -r "$APKG_PKG_DIR/data/requirements.txt" --user --quiet --upgrade
		fi
		;;
	*)
		;;

esac

exit 0
