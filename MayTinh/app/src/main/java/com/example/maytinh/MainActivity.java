package com.example.maytinh;

import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.TextView;

import androidx.activity.EdgeToEdge;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.graphics.Insets;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowInsetsCompat;

public class MainActivity extends AppCompatActivity {

    private TextView txtResult;

    private String currentInput = "";
    private double firstNumber = 0;
    private String operator = "";
    private boolean isNewInput = true;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        EdgeToEdge.enable(this);
        setContentView(R.layout.activity_main);

        ViewCompat.setOnApplyWindowInsetsListener(findViewById(R.id.main), (v, insets) -> {
            Insets systemBars = insets.getInsets(WindowInsetsCompat.Type.systemBars());
            v.setPadding(systemBars.left, systemBars.top, systemBars.right, systemBars.bottom);
            return insets;
        });

        txtResult = findViewById(R.id.txtResult);

        setupNumberButtons();
        setupOperatorButtons();
        setupFunctionButtons();
    }

    private void setupNumberButtons() {
        int[] numberButtonIds = {
                R.id.btn0,
                R.id.btn1,
                R.id.btn2,
                R.id.btn3,
                R.id.btn4,
                R.id.btn5,
                R.id.btn6,
                R.id.btn7,
                R.id.btn8,
                R.id.btn9
        };

        View.OnClickListener numberClickListener = view -> {
            Button button = (Button) view;
            String number = button.getText().toString();

            if (isNewInput) {
                currentInput = "";
                isNewInput = false;
            }

            if (currentInput.equals("0")) {
                currentInput = number;
            } else {
                currentInput += number;
            }

            updateDisplay(currentInput);
        };

        for (int id : numberButtonIds) {
            findViewById(id).setOnClickListener(numberClickListener);
        }

        findViewById(R.id.btnDot).setOnClickListener(view -> {
            if (isNewInput) {
                currentInput = "0";
                isNewInput = false;
            }

            if (!currentInput.contains(".")) {
                currentInput += ".";
            }

            updateDisplay(currentInput);
        });
    }

    private void setupOperatorButtons() {
        findViewById(R.id.btnPlus).setOnClickListener(view -> chooseOperator("+"));
        findViewById(R.id.btnMinus).setOnClickListener(view -> chooseOperator("-"));
        findViewById(R.id.btnMultiply).setOnClickListener(view -> chooseOperator("×"));
        findViewById(R.id.btnDivide).setOnClickListener(view -> chooseOperator("÷"));
    }

    private void setupFunctionButtons() {
        findViewById(R.id.btnEqual).setOnClickListener(view -> calculateResult());
        findViewById(R.id.btnC).setOnClickListener(view -> clearCalculator());
        findViewById(R.id.btnDelete).setOnClickListener(view -> deleteLastCharacter());
        findViewById(R.id.btnPercent).setOnClickListener(view -> calculatePercent());
    }

    private void chooseOperator(String selectedOperator) {
        if (currentInput.isEmpty()) {
            return;
        }

        firstNumber = Double.parseDouble(currentInput);
        operator = selectedOperator;
        isNewInput = true;
    }

    private void calculateResult() {
        if (operator.isEmpty() || currentInput.isEmpty()) {
            return;
        }

        double secondNumber = Double.parseDouble(currentInput);
        double result;

        switch (operator) {
            case "+":
                result = firstNumber + secondNumber;
                break;

            case "-":
                result = firstNumber - secondNumber;
                break;

            case "×":
                result = firstNumber * secondNumber;
                break;

            case "÷":
                if (secondNumber == 0) {
                    updateDisplay("Không thể chia cho 0");
                    resetAfterError();
                    return;
                }
                result = firstNumber / secondNumber;
                break;

            default:
                return;
        }

        currentInput = formatResult(result);
        updateDisplay(currentInput);

        operator = "";
        isNewInput = true;
    }

    private void calculatePercent() {
        if (currentInput.isEmpty()) {
            return;
        }

        double number = Double.parseDouble(currentInput);
        number = number / 100;

        currentInput = formatResult(number);
        updateDisplay(currentInput);
    }

    private void deleteLastCharacter() {
        if (currentInput.isEmpty() || isNewInput) {
            return;
        }

        currentInput = currentInput.substring(0, currentInput.length() - 1);

        if (currentInput.isEmpty()) {
            updateDisplay("0");
        } else {
            updateDisplay(currentInput);
        }
    }

    private void clearCalculator() {
        currentInput = "";
        firstNumber = 0;
        operator = "";
        isNewInput = true;
        updateDisplay("0");
    }

    private void resetAfterError() {
        currentInput = "";
        firstNumber = 0;
        operator = "";
        isNewInput = true;
    }

    private void updateDisplay(String text) {
        txtResult.setText(text);
    }

    private String formatResult(double value) {
        if (value == (long) value) {
            return String.valueOf((long) value);
        } else {
            return String.valueOf(value);
        }
    }
}