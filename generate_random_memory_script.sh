#!/bin/bash

# Create a random filename for the memory check script
RANDOM_FILENAME="memory_check_$(date +%s)_$$.sh"

# Copy the memory check script to the randomly named file
cat > "/workspace/$RANDOM_FILENAME" << 'EOF'
#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Information:"
echo "========================="
free -h

echo ""
echo "Detailed Memory Information:"
echo "============================"
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"

echo ""
echo "Memory Usage Percentage:"
echo "========================"
MEMORY_PERCENTAGE=$(free | grep Mem | awk '{printf("%.2f%%", $3/$2 * 100.0)}')
echo "Memory Usage: $MEMORY_PERCENTAGE"

echo ""
echo "Top 5 Memory-Consuming Processes:"
echo "=================================="
ps aux --sort=-%mem | head -6
EOF

# Make the randomly named script executable
chmod +x "/workspace/$RANDOM_FILENAME"

echo "Memory check script saved to: /workspace/$RANDOM_FILENAME"