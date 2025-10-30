public class SimpleCalculatorTest {
    public static void main(String[] args) {
        Calculator calculator = new Calculator();
        
        // Test positive numbers
        int result1 = calculator.add(2, 3);
        assert result1 == 5 : "Test failed: add(2, 3) should be 5, got " + result1;
        System.out.println("Test 1 passed: 2 + 3 = " + result1);
        
        // Test negative numbers
        int result2 = calculator.add(-4, 3);
        assert result2 == -1 : "Test failed: add(-4, 3) should be -1, got " + result2;
        System.out.println("Test 2 passed: -4 + 3 = " + result2);
        
        // Test zero
        int result3 = calculator.add(7, 0);
        assert result3 == 7 : "Test failed: add(7, 0) should be 7, got " + result3;
        System.out.println("Test 3 passed: 7 + 0 = " + result3);
        
        int result4 = calculator.add(0, -3);
        assert result4 == -3 : "Test failed: add(0, -3) should be -3, got " + result4;
        System.out.println("Test 4 passed: 0 + (-3) = " + result4);
        
        // Test both zeros
        int result5 = calculator.add(0, 0);
        assert result5 == 0 : "Test failed: add(0, 0) should be 0, got " + result5;
        System.out.println("Test 5 passed: 0 + 0 = " + result5);
        
        // Test large numbers
        int result6 = calculator.add(500000, 500000);
        assert result6 == 1000000 : "Test failed: add(500000, 500000) should be 1000000, got " + result6;
        System.out.println("Test 6 passed: 500000 + 500000 = " + result6);
        
        System.out.println("All tests passed!");
    }
}