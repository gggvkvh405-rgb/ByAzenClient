package com.byazen.module.settings;

/**
 * Булевая настройка (вкл/выкл).
 */
public class BooleanSetting extends Setting<Boolean> {

    public BooleanSetting(String name, String description, boolean defaultValue) {
        super(name, description, defaultValue);
    }

    public boolean isTrue() {
        return getValue();
    }

    public void toggle() {
        setValue(!getValue());
    }
}
