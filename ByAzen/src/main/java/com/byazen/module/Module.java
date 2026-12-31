package com.byazen.module;

import com.byazen.client.ByAzenClient;
import com.byazen.module.settings.Setting;
import com.byazen.utils.ClientProfile;
import net.minecraft.client.MinecraftClient;
import java.util.ArrayList;
import java.util.List;

/**
 * Базовый класс для всех модулей ByAzen.
 */
public abstract class Module {

    protected final MinecraftClient mc = MinecraftClient.getInstance();
    private final String name;
    private final String description;
    private final Category category;
    private final List<Setting<?>> settings = new ArrayList<>();

    private boolean enabled;
    private int bind = -1; // -1 = no bind

    protected Module(String name, String description, Category category) {
        this.name = name;
        this.description = description;
        this.category = category;
    }

    /**
     * Вызывается при инициализации модуля.
     */
    public void onInit() {
        setupSettings();
    }

    /**
     * Переопредели для регистрации настроек.
     */
    protected void setupSettings() {}

    /**
     * Вызывается при включении модуля.
     */
    public void onEnable() {}

    /**
     * Вызывается при выключении модуля.
     */
    public void onDisable() {}

    /**
     * Вызывается каждый тик когда модуль включён.
     */
    public void onTick() {}

    /**
     * Вызывается при смене активного профиля клиента.
     */
    public void onProfileChange(ClientProfile profile) {}

    public void toggle() {
        setEnabled(!enabled);
    }

    public void setEnabled(boolean enabled) {
        if (this.enabled == enabled) return;
        this.enabled = enabled;
        if (enabled) {
            onEnable();
            ByAzenClient.LOGGER.debug("[ByAzen] Модуль включён: " + name);
        } else {
            onDisable();
            ByAzenClient.LOGGER.debug("[ByAzen] Модуль выключён: " + name);
        }
    }

    public boolean isEnabled() {
        return enabled;
    }

    public boolean defaultEnabled() {
        return false;
    }

    public String getName() {
        return name;
    }

    public String getDisplayName() {
        return name;
    }

    public String getDescription() {
        return description;
    }

    public Category getCategory() {
        return category;
    }

    public List<Setting<?>> getSettings() {
        return settings;
    }

    public <T> Setting<T> register(Setting<T> setting) {
        settings.add(setting);
        return setting;
    }

    public int getBind() {
        return bind;
    }

    public void setBind(int keyCode) {
        this.bind = keyCode;
    }

    @Override
    public String toString() {
        return name;
    }
}
