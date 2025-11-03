function solve_quadratic(a, b, c)
    """
    Solves the quadratic equation ax^2 + bx + c = 0
    Returns a tuple of the two solutions (real or complex)
    """
    # Calculate the discriminant
    discriminant = b^2 - 4*a*c
    
    # Calculate the two solutions using the quadratic formula
    if discriminant >= 0
        # Real solutions
        sqrt_discriminant = sqrt(discriminant)
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    else
        # Complex solutions
        sqrt_discriminant = sqrt(complex(discriminant))
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    end
end

# Example usage:
# println(solve_quadratic(1, -5, 6))  # Should give (3.0, 2.0)
# println(solve_quadratic(1, 0, 1))   # Should give complex solutions
# println(solve_quadratic(1, -2, 1))  # Should give (1.0, 1.0)