"""
Function to solve quadratic equations of the form ax^2 + bx + c = 0
Returns the solutions as a tuple (x1, x2) or appropriate values for special cases
"""
function solve_quadratic(a::Float64, b::Float64, c::Float64)
    # Handle the case where 'a' is zero (not a quadratic equation)
    if a == 0.0
        if b == 0.0
            # If both a and b are zero, the equation is c = 0
            if c == 0.0
                return (NaN, NaN)  # Infinite solutions
            else
                return (Inf, Inf)  # No solution
            end
        else
            # Linear equation: bx + c = 0, so x = -c/b
            x = -c / b
            return (x, x)
        end
    end
    
    # Calculate the discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real solutions
        sqrt_discriminant = sqrt(discriminant)
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    elseif discriminant == 0
        # One real solution (repeated root)
        x = -b / (2*a)
        return (x, x)
    else
        # Complex solutions
        real_part = -b / (2*a)
        imaginary_part = sqrt(-discriminant) / (2*a)
        x1 = complex(real_part, imaginary_part)
        x2 = complex(real_part, -imaginary_part)
        return (x1, x2)
    end
end

# Example usage:
println("Example: Solving x^2 - 5x + 6 = 0")
a, b, c = 1.0, -5.0, 6.0
x1, x2 = solve_quadratic(a, b, c)
println("Solutions: x1 = $x1, x2 = $x2")

println("\nExample: Solving x^2 - 2x + 1 = 0")
a, b, c = 1.0, -2.0, 1.0
x1, x2 = solve_quadratic(a, b, c)
println("Solutions: x1 = $x1, x2 = $x2")

println("\nExample: Solving x^2 + 1 = 0")
a, b, c = 1.0, 0.0, 1.0
x1, x2 = solve_quadratic(a, b, c)
println("Solutions: x1 = $x1, x2 = $x2")