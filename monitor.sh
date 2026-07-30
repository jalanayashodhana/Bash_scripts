echo "===================="
echo "Server Monitor System"
echo "===================="

echo "Host name: $(hostname)"
echo "Operating system: " 
cat /etc/os-release | grep PRETTY_NAME


echo "Kernal: " $(uname -r)
echo "Uptime: " $(uptime -p)

decho
echo "CPU INFORMATION"
echo "------------------"
CPU_IDLE=$(top -bn1 | grep "Cpu(s)" | awk '{print $8}')
CPU_USAGE=$(echo "100 - $CPU_IDLE" | bc)
echo "CPU Usage: ${CPU_USAGE}%"

echo
echo "MEMORY INFORMATION"
echo "------------------"
MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.1f", $3/$2  100}')
echo "MEMORU USAGE: ${MEMORY_USAGE}%"

echo 
echo "DISK INFORMATION"
echo "-----------------"
DISK_USAGE=$(df / | awk  'NR==2 {print $5}')
echo "DISK USGE:  ${DISK_USAGE}"

echo
echo "LOGED IN USERS"
echo "-----------------"
who
	



echo
echo "===================="
echo "MONITORING COMPLETED"
echo "===================="

