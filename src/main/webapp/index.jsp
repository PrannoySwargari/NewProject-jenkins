import javax.swing.*;
import java.awt.*;
import java.awt.event.*;

public class EcommerceApp extends JFrame implements ActionListener {

    JLabel title, totalLabel;
    JButton addLaptop, addPhone, addHeadphones;
    JTextArea cartArea;

    double total = 0;

    public EcommerceApp() {
        setTitle("Simple E-Commerce Application");
        setSize(500, 450);
        setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
        setLayout(new FlowLayout());

        title = new JLabel("Welcome to Online Store");
        title.setFont(new Font("Arial", Font.BOLD, 20));

        addLaptop = new JButton("Laptop - ₹50000");
        addPhone = new JButton("Phone - ₹20000");
        addHeadphones = new JButton("Headphones - ₹3000");

        addLaptop.addActionListener(this);
        addPhone.addActionListener(this);
        addHeadphones.addActionListener(this);

        cartArea = new JTextArea(12, 35);
        cartArea.setEditable(false);

        totalLabel = new JLabel("Total: ₹0");

        add(title);
        add(addLaptop);
        add(addPhone);
        add(addHeadphones);

        add(new JScrollPane(cartArea));
        add(totalLabel);

        setVisible(true);
    }

    @Override
    public void actionPerformed(ActionEvent e) {

        if (e.getSource() == addLaptop) {
            cartArea.append("Laptop - ₹50000\n");
            total += 50000;
        }

        if (e.getSource() == addPhone) {
            cartArea.append("Phone - ₹20000\n");
            total += 20000;
        }

        if (e.getSource() == addHeadphones) {
            cartArea.append("Headphones - ₹3000\n");
            total += 3000;
        }

        totalLabel.setText("Total: ₹" + total);
    }

    public static void main(String[] args) {
        new EcommerceApp();
    }
}
