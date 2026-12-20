package cm.dclic.devops;

public final class Application {
    public static void main(String[] args) {
        Calculator calculator = new Calculator();
        System.out.println("DCLIC CI: 7 + 5 = " + calculator.add(7, 5));
    }
}
