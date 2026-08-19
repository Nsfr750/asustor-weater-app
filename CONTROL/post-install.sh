#!/bin/sh

# Post-install script with dependency installation and icon creation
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
		# Copy icon to desktop directory
		if [ -f "$APKG_PKG_DIR/CONTROL/icon.png" ]; then
			mkdir -p /usr/local/AppCentral/desktop
			cp -f "$APKG_PKG_DIR/CONTROL/icon.png" /usr/local/AppCentral/desktop/weather-app.png
			chmod 644 /usr/local/AppCentral/desktop/weather-app.png
			echo "Icon copied to /usr/local/AppCentral/desktop/weather-app.png"
			
			# Try to create symlink in admin home directory
			if [ -d /home/admin ]; then
				mkdir -p /home/admin/Desktop
				ln -sf /usr/local/AppCentral/desktop/weather-app.png /home/admin/Desktop/weather-app.png 2>/dev/null || true
				echo "Symlink created in /home/admin/Desktop/weather-app.png"
			fi
			
			# Try to create ADM-specific configuration
			if [ -d /usr/local/AppCentral/ADM ]; then
				mkdir -p /usr/local/AppCentral/ADM/desktop
				cp -f "$APKG_PKG_DIR/CONTROL/icon.png" /usr/local/AppCentral/ADM/desktop/weather-app.png
				chmod 644 /usr/local/AppCentral/ADM/desktop/weather-app.png
				echo "Icon copied to /usr/local/AppCentral/ADM/desktop/weather-app.png"
			fi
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
		# Copy icon to desktop directory
		if [ -f "$APKG_PKG_DIR/CONTROL/icon.png" ]; then
			mkdir -p /usr/local/AppCentral/desktop
			cp -f "$APKG_PKG_DIR/CONTROL/icon.png" /usr/local/AppCentral/desktop/weather-app.png
			chmod 644 /usr/local/AppCentral/desktop/weather-app.png
			echo "Icon copied to /usr/local/AppCentral/desktop/weather-app.png"
			
			# Try to create symlink in admin home directory
			if [ -d /home/admin ]; then
				mkdir -p /home/admin/Desktop
				ln -sf /usr/local/AppCentral/desktop/weather-app.png /home/admin/Desktop/weather-app.png 2>/dev/null || true
				echo "Symlink created in /home/admin/Desktop/weather-app.png"
			fi
			
			# Try to create ADM-specific configuration
			if [ -d /usr/local/AppCentral/ADM ]; then
				mkdir -p /usr/local/AppCentral/ADM/desktop
				cp -f "$APKG_PKG_DIR/CONTROL/icon.png" /usr/local/AppCentral/ADM/desktop/weather-app.png
				chmod 644 /usr/local/AppCentral/ADM/desktop/weather-app.png
				echo "Icon copied to /usr/local/AppCentral/ADM/desktop/weather-app.png"
			fi
		fi
		;;
	*)
		;;

esac

exit 0
