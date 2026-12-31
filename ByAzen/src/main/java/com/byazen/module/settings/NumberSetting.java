package com.byazen.module.settings;

/**
 * Числовая настройка (слайдер).
 */
public class NumberSetting extends Setting<Double> {

    private final double min;
    private final double max;
    private final double step;

    public NumberSetting(String name, String description, double defaultValue, double min, double max, double step) {
        super(name, description, defaultValue);
        this.min = min;
        this.max = max;
        this.step = step;
    }

    public double getMin() {
        return min;
    }

    public double getMax() {
        return max;
    }

    public double getStep() {
        return step;
    }

    public void setClamped(double value) {
        double clamped = Math.max(min, Math.min(max, value));
        // Snap to step
        clamped = Math.round(clamped / step) * step;
        setValue(clamped);
    }

    public float getFloatValue() {
        return getValue().floatValue();
    }

    public int getIntValue() {
        return getValue().intValue();
    }
}
