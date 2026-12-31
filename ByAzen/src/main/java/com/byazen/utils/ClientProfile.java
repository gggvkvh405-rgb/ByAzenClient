package com.byazen.utils;

/**
 * Профиль клиента - описывает один из 24 доступных клиентов.
 */
public class ClientProfile {

    private final String name;
    private final String description;
    private final Style style;

    public ClientProfile(String name, String description, Style style) {
        this.name = name;
        this.description = description;
        this.style = style;
    }

    public String getName() {
        return name;
    }

    public String getDescription() {
        return description;
    }

    public Style getStyle() {
        return style;
    }

    public String getDisplayName() {
        return name;
    }

    /**
     * Стили клиентов - влияют на оформление GUI и HUD.
     */
    public enum Style {
        MODERN("Modern", "Современный минимализм"),
        SHIELD("Shield", "Защитный стиль"),
        MINIMAL("Minimal", "Минимализм"),
        AGGRESSIVE("Aggressive", "Агрессивный PvP"),
        DYNAMIC("Dynamic", "Динамичный"),
        NATURE("Nature", "Природный"),
        CRYSTAL("Crystal", "Кристальный"),
        CLASSIC("Classic", "Классический"),
        TECHNICAL("Technical", "Технический"),
        STYLISH("Stylish", "Стильный"),
        COSMIC("Cosmic", "Космический"),
        DARK("Dark", "Тёмный"),
        ;

        private final String name;
        private final String description;

        Style(String name, String description) {
            this.name = name;
            this.description = description;
        }

        public String getName() { return name; }
        public String getDescription() { return description; }
    }
}
