# Project-3-Employee Onboarding

# Employee Provisioning Automation with Bash

## Project Overview

This project automates the provisioning of new employees using a Bash script. The script reads employee names from an input file, creates Linux user accounts and employee directories, displays a standardized welcome message for each employee, and records all successful and failed operations in a log file.

This project demonstrates the use of Bash scripting concepts such as variables, loops, conditional statements, file handling, user management, directory creation, logging, and input validation.

---

## Project Files

The repository contains the following files:

* `script.sh` – Bash script that automates employee provisioning.
* `employees.txt` – Input file containing the list of employee usernames.
* `onboarding.log` – Log file generated after running the script.
* `README.md` – Project documentation.
* `screenshots/`  – Screenshots showing successful script execution.

---

## Prerequisites

Before running the script, ensure that:

* You are using a Linux system.
* Bash is installed.
* You have `sudo` privileges to create Linux user accounts.
* The input file (`employees.txt`) exists in the same directory as the script.

---

## Input File Format

The `employees.txt` file should contain one employee username per line.

Example:
#List of employees (First_name and Last_name)
James_Udor
Mary_Jane
Henry_Walker
John_Smith


**Note:** Usernames should not contain spaces. Use an underscore (`_`) instead of spaces (for example, `Mary_Jane`).

---

## Features

The script performs the following tasks:

* Reads employee names from an input file.
* Ignores blank lines.
* Ignores comment lines beginning with `#`.
* Creates a Linux user account and home directory for each employee.
* Creates an employee directory inside the `employees` folder.
* Displays a standardized welcome message for each employee.
* Records successful and failed provisioning operations in `onboarding.log`.
* Validates that the input file exists before processing.

---

## How to Run the Script

1. Make the script executable.

chmod +x script.sh


2. Run the script.

./script.sh

Alternatively:

bash script.sh


Because the script creates Linux user accounts, you may be prompted for your password when `sudo` executes the `useradd` command.

---

## Expected Output

For every successfully provisioned employee, the script:

* Creates a Linux user account.
* Creates a corresponding directory inside the `employees` folder.
* Displays a welcome message on the terminal.
* Records the successful operation in `onboarding.log`.

Example terminal output:
Welcome, James_Udor! We are excited to have you on the team.
Welcome, Mary_Jane! We are excited to have you on the team.
Welcome, Henry_Walker! We are excited to have you on the team.
Welcome, John_Smith! We are excited to have you on the team.

Provisioning completed successfully.

Example log file:
Sun Jul 05 20:15:31 WAT 2026: SUCCESS - Provisioned James_Udor.
Sun Jul 05 20:15:33 WAT 2026: SUCCESS - Provisioned Mary_Jane.
Sun Jul 05 20:15:35 WAT 2026: SUCCESS - Provisioned Henry_Walker.
Sun Jul 05 20:15:37 WAT 2026: SUCCESS - Provisioned John_Smith.

---

## Error Handling

The script includes basic error handling by:

* Checking whether the input file exists before execution.
* Ignoring blank lines in the input file.
* Ignoring comment lines beginning with `#`.
* Recording failed provisioning attempts in the log file.

---

## Author

**Amaka-Joy Okolocha**

This project was developed as part of a Linux Bash scripting assignment to demonstrate automation of employee provisioning using shell scripting.

