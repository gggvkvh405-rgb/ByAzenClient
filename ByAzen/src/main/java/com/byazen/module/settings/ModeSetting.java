package com.byazen.module.settings;

import java.util.List;

/**
 * Настройка с выбором из нескольких режимов (строковых).
 */
public class ModeSetting extends Setting<String> {

    private final List<String> modes;

    public ModeSetting(String name, String description, String defaultValue, List<String> modes) {
        super(name, description, defaultValue);
        this.modes = modes;
    }

    public List<String> getModes() {
        return modes;
    }

    public int getModeIndex() {
        return modes.indexOf(getValue());
    }

    public void cycleForward() {
        int idx = getModeIndex();
        int next = (idx + 1) % modes.size();
        setValue(modes.get(next));
    }

    public void cycleBackward() {
        int idx = getModeIndex();
        int prev = (idx - 1 + modes.size()) % modes.size();
        setValue(modes.get(prev));
    }
}
