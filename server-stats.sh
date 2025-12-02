#!/bin/bash

echo "##-----System Info-----##"
echo "User: $(whoami)"
echo "OS: $(cat /etc/os-release | grep -i "pretty_name" | cut -d '"' -f 2)"
echo "Uptime: $(uptime -p | cut -d " " -f 2-)"
echo "Load Average: $(uptime | cut -d "," -f 3- | cut -d ":" -f 2 | awk -F "," '{print $1 * 100"%", $2 * 100"%", $3 * 100"%"}')"


echo

echo "##-----CPU Usage-----##"
top -bn1 | grep "%Cpu(s)" | cut -d "," -f 4 | awk '{print "Load: " 100 - $1"%\nIdle: " $1"%"}'

echo

# Actual Used calculated by Used = Total - (Free + Buff/Cache)
echo "##-----Memory Usage-----##"
free -m | grep "Mem" | awk '{ 
  printf "Total: %.2fGb\nUsed: %.2fGb %.1f%%\nActual Used: %.2fGb %.1f%%\nAvailable: %.2fGb %.1f%%\n", 
  $2/1024, 
  $3/1024, 
  $3/$2 *100, 
  ($2 - $4 - $6)/1024, 
  ($2 - $4 - $6)/$2 *100, $7/1024, $7/$2 *100 
}'

echo

echo "##-----Disk Usage-----##"
df -m | grep -E "^/dev/sd.|^/dev/nvme|^/dev/mapper" | awk '{
  total += $2;
  used += $3;
  available += $4 
  } 
  END { printf "Total: %.2fGb \nUsed: %.2fGb %.1f%% \nAvailable: %.2fGb %.1f%%\n",
  total/1024,
  used/1024,
  used/total * 100,
  available/1024,
  available/total * 100
}'

echo

echo "##-----Process by Memory Usage-----##"
ps aux --sort=-%mem | head -n 6 | awk '{print $1 "\t" $2 "\t" $3 "\t" $4 "\t" $11}'

echo

echo "##-----Process by CPU Usage-----##"
ps aux --sort=-%cpu | head -n 6 | awk '{print $1 "\t" $2 "\t" $3 "\t" $4 "\t" $11}'