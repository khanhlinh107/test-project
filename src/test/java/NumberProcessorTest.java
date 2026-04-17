import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

public class NumberProcessorTest {

    // ===== Statement coverage =====
    @Test
    void testEvenGreater() {
        int[] arr = {2, 4, 6};
        assertEquals("Even", NumberProcessor.process(arr));
    }

    @Test
    void testOddGreater() {
        int[] arr = {1, 3, 5};
        assertEquals("Odd", NumberProcessor.process(arr));
    }

    @Test
    void testEqual() {
        int[] arr = {2, 1, 1};
        assertEquals("Equal", NumberProcessor.process(arr));
    }

    // ===== Path coverage =====
    @Test
    void testMixedEvenWins() {
        int[] arr = {2, 4, 1};
        assertEquals("Even", NumberProcessor.process(arr));
    }

    @Test
    void testMixedOddWins() {
        int[] arr = {1, 3, 2};
        assertEquals("Odd", NumberProcessor.process(arr));
    }

    @Test
    void testEmptyArray() {
        int[] arr = {};
        assertEquals("Equal", NumberProcessor.process(arr));
    }
}