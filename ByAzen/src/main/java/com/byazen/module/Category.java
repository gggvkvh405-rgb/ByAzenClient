package com.byazen.module;

/**
 * Категории модулей ByAzen.
 */
public enum Category {
    DISPLAY("Display", "Интерфейс"),
    VISUALS("Visuals", "Визуалы"),
    COMBAT("Combat", "Бой"),
    MOVEMENT("Movement", "Движение"),
    PLAYER("Player", "Игрок"),
    CLIENT("Client", "Клиент");

    private final String displayName;
    private final String displayNameRu;

    Category(String displayName, String displayNameRu) {
        this.displayName = displayName;
        this.displayNameRu = displayNameRu;
    }

    public String getDisplayName() {
        return displayName;
    }

    public String getDisplayNameRu() {
        return displayNameRu;
    }
}
