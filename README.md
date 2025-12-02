
# Server Performance Stats

A script to analyze basic server performance statistics on a Linux server — inspired by the roadmap.sh “Server Performance Stats” project.

https://roadmap.sh/projects/server-stats

## 🎯 Project Goal

Write a shell script (`server-stats.sh`) that gathers and displays essential server performance information, to help you quickly assess server health and resource usage.  

The script should output:  
- Total CPU usage  
- Total memory usage (Free vs Used, including percentage)  
- Total disk usage (Free vs Used, including percentage)  
- Top 5 processes by CPU usage  
- Top 5 processes by memory usage  

## 🛠️ Prerequisites

- A Linux server (or local Linux / WSL / container)  
- Bash shell (or a compatible shell) 

## 🚀 Usage

1. Copy or download `server-stats.sh` to your Linux server.  
2. Make the script executable:  
   ```bash
   chmod +x server-stats.sh
   ```   
 3. Run the file
	 ```bash
	 ./server-stats.sh
	```

## 🧑‍💻 What it shows

- System info: current user, OS pretty name, uptime, load averages.

- CPU usage: load vs idle (from top).

- Memory usage: total, used, actual used (uses formula below), available.

- Disk usage: aggregated totals for block devices.

- Top processes by memory and CPU.

  

The script computes "Actual Used" memory using:

$$Used = Total - (Free + Buff/Cache)$$
