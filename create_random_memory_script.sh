#!/bin/bash

# Generate a random name for the script
random_name="memory_check_$(date +%s)_$$.sh"

# Create the memory checking script with random name
cat > "/workspace/$random_name" << 'EOF'
#!/bin/bash

# Function to check memory usage
check_memory() {
    echo "Memory Usage Information:"
    echo "========================="
    free -h
    echo ""
    
    echo "Memory Usage by Percentage:"
    echo "==========================="
    # Get memory usage percentage
    mem_info=$(free | grep Mem)
    total_mem=$(echo $mem_info | awk '{print $2}')
    used_mem=$(echo $mem_info | awk '{print $3}')
    mem_percentage=$(echo "scale=2; $used_mem * 100 / $total_mem" | bc)
    echo "Memory Usage: $mem_percentage%"
    echo ""
    
    echo "Detailed Memory Information:"
    echo "============================"
    cat /proc/meminfo | head -10
}

# Run the function
check_memory
EOF

# Make the script executable
chmod +x "/workspace/$random_name"

echo "Created memory checking script: $random_name"