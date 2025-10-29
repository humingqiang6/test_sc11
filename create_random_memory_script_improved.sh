#!/bin/bash

# Generate a random name for the script
random_name="memory_check_$(date +%s)_$$.sh"

# Create the memory checking script with random name (without bc dependency)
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
    # Get memory usage percentage (using bash arithmetic instead of bc)
    mem_info=$(free | grep Mem)
    total_mem=$(echo $mem_info | awk '{print $2}')
    used_mem=$(echo $mem_info | awk '{print $3}')
    
    # Calculate percentage using bash (convert to integer to avoid bc dependency)
    if [ $total_mem -ne 0 ]; then
        mem_percentage=$((used_mem * 100 / total_mem))
        echo "Memory Usage: ${mem_percentage}%"
    else
        echo "Memory Usage: Cannot calculate"
    fi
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