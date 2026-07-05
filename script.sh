#!/bin/bash

# ------------------------------------------------------
# Variable definition
# ------------------------------------------------------

# Input file containing employee names
 INPUT_FILE="employees.txt"

# Directory where employee folders will be created
EMPLOYEE_DIR="employees"

# Log file
LOG_FILE="onboarding.log"


# Create the employee directory if it doesn't exist
mkdir -p "$EMPLOYEE_DIR"

# Create the log file if it doesn't exist
touch "$LOG_FILE"


# -----------------------------------------------------
# Check whether the input file exists
# -----------------------------------------------------

if [ ! -f "$INPUT_FILE" ]; then
	echo "$(date): ERROR - Input file not found." >> "$LOG_FILE"
	echo "ERROR - Input file not found."
	exit 1
fi

# Read employee names one by one to provision their resources
while read -r employee
do 
	# Skip blank lines
	if [ -z "$employee" ]; then
		continue
	fi

	# Skip comment lines
        if [[ "$employee" == \#* ]]; then
            continue
        fi

	# Create the Linux user and home directory
	if useradd -m "$employee"; then

	 # Create the employee directory
	 mkdir -p "$EMPLOYEE_DIR/$employee"

	 # Display a welcome message
	 echo "Welcome, $employee! We are excited to have you on the team."

	 # Record successful provisioning
        echo "$(date): SUCCESS - Provisioned $employee." >> "$LOG_FILE"

	else
       # Record failed provisioning
        echo "$(date): ERROR - Failed to provision $employee." >> "$LOG_FILE"
	fi

# < means take the contents of this file (INPUT-FILE) and use it as the input to the loop.
done < "$INPUT_FILE"

echo " Provisioning completed successfully"

	








