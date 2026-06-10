# Linux Log Analyzer

## Overview

Linux Log Analyzer is a Bash script that analyzes failed SSH login attempts from a log file.

The script extracts source IP addresses from failed login events, counts how many times each IP appears, and identifies the IP address responsible for the highest number of failed login attempts.

This project was built to practice Linux command-line skills, Bash scripting, text processing, and log analysis concepts that are commonly used in cybersecurity and SOC environments.

---

## Features

* Reads a log file containing SSH authentication events
* Filters failed login attempts
* Extracts source IP addresses
* Counts failed login attempts by IP address
* Identifies the top offending IP
* Displays a summary report

---

## Technologies Used

### Linux Commands

* grep
* cut
* sort
* uniq
* head
* wc

### Bash Concepts

* Variables
* Functions
* Conditionals
* Pipelines
* Script execution permissions

---

## How It Works

The script performs the following steps:

1. Reads the log file.
2. Searches for lines containing failed password attempts.
3. Extracts the source IP address field.
4. Sorts the extracted IP addresses.
5. Counts occurrences using `uniq -c`.
6. Sorts the results by frequency.
7. Displays the most common source IP address.

Pipeline used:

```bash
grep "Failed password" sample.log |
cut -d' ' -f11 |
sort |
uniq -c |
sort -nr
```

---

## Example Log Entry

```text
Jun 10 10:15:22 kali sshd[1234]: Failed password for root from 192.168.1.10 port 52311 ssh2
```

---

## Example Output

```text
==============================
 Failed Login Analyzer
==============================

Total failed login attempts:
6

Failed login attempts by IP:

      3 192.168.1.10
      2 10.0.0.5
      1 172.16.1.25

Top offender:

      3 192.168.1.10
```

---

## Challenges Faced

One challenge was understanding how to extract the correct field from log entries. The script assumes that the source IP address is located in field 11 when the line is separated by spaces.

Another challenge was understanding why `sort` must be used before `uniq -c`. Through testing, I learned that `uniq` only counts adjacent duplicate lines, so sorting is required before counting occurrences.

I also learned that log parsing depends heavily on log format. If the structure of the log changes, field positions may change and the script may need modification.

---

## What I Learned

* How to process log files using Linux command-line tools
* How to combine commands using pipelines
* How `grep`, `cut`, `sort`, and `uniq` work together
* How Bash functions help organize code
* How security analysts extract useful information from large amounts of log data
* How assumptions about log formats can affect parsing accuracy

---

## Future Improvements

* Accept log files as command-line arguments
* Extract usernames in addition to IP addresses
* Generate report files automatically
* Support multiple log formats
* Add detection for suspicious login thresholds

---

## Cybersecurity Relevance

Log analysis is a core skill in Security Operations Center (SOC) roles.

This project demonstrates basic event filtering, data extraction, frequency analysis, and reporting using standard Linux tools. These same concepts are used in larger security platforms such as SIEM tools and log management systems.
