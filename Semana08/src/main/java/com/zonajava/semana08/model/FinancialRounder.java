package com.zonajava.semana08.model;
import java.io.Serializable;
public class FinancialRounder implements Serializable {
    private String rawValue;
    private String roundedValue;
    private boolean success;
    public FinancialRounder() {
        this.rawValue = "";
        this.roundedValue = "0.00";
        this.success = false;
    }
    public void process(String valueStr) {
        this.rawValue = valueStr == null ? "" : valueStr.trim();
        if (this.rawValue.isEmpty()) {
            this.roundedValue = "0.00";
            this.success = false;
            return;
        }
        try {
            double val = Double.parseDouble(this.rawValue);
            double escala = Math.pow(10, 2);
            double result = Math.round(val * escala) / escala;
            this.roundedValue = String.format(java.util.Locale.US, "%.2f", result);
            this.success = true;
        } catch (NumberFormatException e) {
            this.roundedValue = "0.00";
            this.success = false;
        }
    }
    public String getRawValue() { return rawValue; }
    public void setRawValue(String rawValue) { this.rawValue = rawValue; }
    public String getRoundedValue() { return roundedValue; }
    public void setRoundedValue(String roundedValue) { this.roundedValue = roundedValue; }
    public boolean isSuccess() { return success; }
    public void setSuccess(boolean success) { this.success = success; }
}