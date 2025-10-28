#!/bin/bash

# Function to check memory usage
check_memory_usage() {
    echo "Memory Usage Information:"
    echo "-------------------------"
    
    # Display memory usage in a human-readable format
    free -h
    
    echo ""
    echo "Detailed Memory Information:"
    echo "----------------------------"
    
    # More detailed memory information
    cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"
    
    echo ""
    echo "Memory Usage Percentage:"
    echo "------------------------"
    
    # Calculate and display memory usage percentage
    total_mem=$(free | awk 'NR==2{print $2}')
    used_mem=$(free | awk 'NR==2{print $3}')
    mem_percentage=$(echo "scale=2; $used_mem * 100 / $total_mem" | bc)
    
    echo "Memory Usage: $mem_percentage%"
}

# Call the function
check_memory_usage