public class NumberProcessor {

    public static String process(int[] arr) {
        int sumEven = 0;
        int sumOdd = 0;

        for (int num : arr) { // loop
            if (num % 2 == 0) { // rẽ nhánh
                sumEven += num;
            } else {
                sumOdd += num;
            }
        }

        if (sumEven > sumOdd) {
            return "Even";
        } else if (sumEven < sumOdd) {
            return "Odd";
        } else {
            return "Equal";
        }
    }
}