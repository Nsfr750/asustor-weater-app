#!/bin/sh

# Start-stop script with logging for debugging
APKG_PKG_DIR=/usr/local/AppCentral/weather-app
PID_FILE_DD=/var/run/weather-app.pid
LOG_FILE=/var/log/weather-app.log
PYTHON_CMD=/usr/local/bin/python3

case $1 in
	start)
		# start weather service
		if [ -f "$PYTHON_CMD" ] && [ -f "$APKG_PKG_DIR/data/app.py" ]; then
			cd "$APKG_PKG_DIR/data"
			"$PYTHON_CMD" app.py > "$LOG_FILE" 2>&1 &
			echo $! > "$PID_FILE_DD"
			echo "Weather App started, log: $LOG_FILE"
		else
			echo "Error: Python or app.py not found"
			if [ ! -f "$PYTHON_CMD" ]; then
				echo "Python not found at: $PYTHON_CMD"
			fi
			if [ ! -f "$APKG_PKG_DIR/data/app.py" ]; then
				echo "app.py not found at: $APKG_PKG_DIR/data/app.py"
			fi
		fi
		;;
	stop)
		# stop weather service
		if [ -f "$PID_FILE_DD" ]; then
			kill -9 $(cat "$PID_FILE_DD") 2> /dev/null
			rm -f "$PID_FILE_DD"
			echo "Weather App stopped"
		fi
		# Also try to kill by process name
		pkill -f "app.py" 2> /dev/null
		;;
	*)
		echo "usage: $0 {start|stop}"
		exit 1
		;;
esac

exit 0