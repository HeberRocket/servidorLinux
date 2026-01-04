# Linux Monitoring Server

Practical project focused on Linux server administration and monitoring, designed for IT Support, Junior SysAdmin, and technical infrastructure roles.

This repository documents the **entire process**, from setting up a virtual machine to deploying a Python API as a system service, including troubleshooting, research, and problem-solving throughout the project.

---

## 🎯 Project Objective

Build a realistic Linux server environment that allows:
- Automated system monitoring
- Log generation and management
- Data exposure through a REST API
- Professional service deployment and management

This project was intentionally developed as a hands-on learning experience rather than a theoretical or academic exercise.

---

## 🖥️ Initial Environment Setup

- Creation of a **virtual machine**
- Installation of **Ubuntu Server**
- Network configuration using **NAT**
- Initial access via console
- System updates and base package installation

This stage required working entirely from the terminal without a graphical interface, reinforcing command-line proficiency.

---

## 🔐 Remote Administration (SSH)

- Configuration and usage of **SSH** for remote server administration
- User and permission verification
- Network inspection using commands like `ip a`
- Navigation and validation of Linux directory structure

Several issues related to user paths and permissions required **additional research and testing** to properly understand Linux filesystem behavior.

---

## 📝 Extensive Use of Nano Editor

The **nano** editor was used extensively throughout the project to:
- Create and modify Bash scripts
- Edit configuration files
- Define systemd services
- Develop the Python API

Frequent usage of nano strengthened file editing skills in a headless server environment.

---

## 🛠️ Bash Script Development

- Development of a monitoring script (`monitor.sh`)
- Use of core Linux commands such as:
  - `df`
  - `free`
  - `top`
  - `date`
- Output redirection to log files (`system.log`)
- Script permission management using `chmod`

During this phase, common Linux issues such as incorrect paths and execution permissions were encountered and resolved through investigation and testing.

---

## ⏱️ Task Automation with cron

- Configuration of scheduled jobs using **cron**
- Automatic execution of monitoring tasks every 5 minutes
- Validation through log growth analysis
- Debugging cron execution failures caused by environment limitations and incorrect paths

This stage required a deeper understanding of how cron operates differently from interactive shells.

---

## ⏰ Timezone Configuration

- Detection of incorrect system time
- Timezone correction using `timedatectl`
- Verification of accurate timestamps in log entries

Proper timezone configuration was essential to validate cron execution correctly.

---

## 🐍 Python Setup and Virtual Environment

- Verification and installation of **Python 3**
- Creation and management of a **virtual environment (venv)**
- Dependency installation using `pip`
- Generation of `requirements.txt`

This ensured proper dependency isolation and professional Python project structure.

---

## 🌐 REST API Development with Flask

- Development of a REST API using **Flask**
- Reading and parsing system log files
- Exposure of HTTP endpoints returning JSON responses
- Local testing using `curl` and `localhost`

This step bridged Linux system administration with backend development.

---

## ⚙️ Deployment as a systemd Service

- Creation of a custom **systemd service**
- Configuration of:
  - Service user
  - Working directory
  - Execution command
  - Automatic restart policies
- Service control using `systemctl`
- Enabling the service to start automatically at boot

This ensured high availability and resilience without manual intervention.

---

## 🧩 Project Architecture

The following diagram represents the complete flow of the system, from task automation to data exposure.

```text
+-------------------+
|   cron scheduler  |
|  (every 5 mins)   |
+---------+---------+
          |
          v
+-------------------+
|   monitor.sh      |
|  (Bash Script)    |
|                   |
| - CPU usage       |
| - RAM usage       |
| - Disk usage      |
| - Timestamp       |
+---------+---------+
          |
          v
+-------------------+
|   system.log      |
|  (Log File)       |
|                   |
| - Historical data |
| - Auto-generated |
+---------+---------+
          |
          v
+-------------------+
|   Flask API       |
|  (Python)         |
|                   |
| GET /             |
| GET /logs         |
+---------+---------+
          |
          v
+-------------------+
|   JSON Response   |
|                   |
| - System metrics  |
| - Readable data   |
+-------------------+
```

---

## ⚙️ Technologies Used

- Linux (Ubuntu Server)
- Bash scripting
- cron
- SSH
- Python 3
- Flask
- systemd
- Git / GitHub

---

## 🧠 Key Learnings

- Real-world Linux server administration
- Task automation and scheduling
- Log management and validation
- Debugging cron and systemd services
- Backend exposure of system data
- Independent technical research to overcome blockers

---

## 🚧 Project Complexity Note

This project was **intentionally complex** and required:
- Deep investigation of Linux commands and system behavior
- Troubleshooting real errors related to permissions, paths, environment variables, and services
- Iterative problem-solving rather than following a predefined guide

The challenges encountered and resolved throughout this project closely resemble real-world scenarios faced in IT support and system administration roles.

---

## 📌 Final Note

I built this project to honestly measure my real Linux knowledge.  
It’s easy to say you “know Linux” until you actually create, configure, and troubleshoot a server yourself 😄.

This project challenged me to go beyond theory and face real issues related to permissions, paths, automation, services, and system behavior. Through research, trial and error, and persistence, I was able to complete a fully functional and automated server setup.

Overall, this was a genuinely valuable hands-on technical experience that strengthened my confidence working with Linux in real-world scenarios.




