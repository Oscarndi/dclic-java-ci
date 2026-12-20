package cm.dclic.devops;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;

class CalculatorTest {
    private final Calculator calculator = new Calculator();

    @Test void addsTwoNumbers() { assertEquals(13, calculator.add(7, 5)); }
    @Test void subtractsTwoNumbers() { assertEquals(-2, calculator.subtract(3, 5)); }
    @Test void multipliesTwoNumbers() { assertEquals(-12, calculator.multiply(-3, 4)); }
    @Test void dividesExactly() { assertEquals(4, calculator.divide(20, 5)); }
    @Test void truncatesIntegerDivision() { assertEquals(-2, calculator.divide(-7, 3)); }
    @Test void rejectsDivisionByZero() { assertThrows(ArithmeticException.class, () -> calculator.divide(7, 0)); }
}
