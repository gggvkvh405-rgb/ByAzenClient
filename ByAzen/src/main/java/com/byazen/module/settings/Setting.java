package com.byazen.module.settings;

import java.util.function.Consumer;

/**
 * Базовый класс настроек модуля.
 */
public class Setting<T> {

    private final String name;
    private final String description;
    private T value;
    private final T defaultValue;
    private Consumer<T> changeListener;

    public Setting(String name, String description, T defaultValue) {
        this.name = name;
        this.description = description;
        this.value = defaultValue;
        this.defaultValue = defaultValue;
    }

    public String getName() {
        return name;
    }

    public String getDescription() {
        return description;
    }

    public T getValue() {
        return value;
    }

    public void setValue(T value) {
        T old = this.value;
        this.value = value;
        if (changeListener != null && !value.equals(old)) {
            changeListener.accept(value);
        }
    }

    public T getDefaultValue() {
        return defaultValue;
    }

    public void reset() {
        setValue(defaultValue);
    }

    public Setting<T> setChangeListener(Consumer<T> listener) {
        this.changeListener = listener;
        return this;
    }
}
