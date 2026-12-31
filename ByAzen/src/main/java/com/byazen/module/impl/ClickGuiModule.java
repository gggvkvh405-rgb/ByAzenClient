package com.byazen.module.impl;

import com.byazen.client.ByAzenClient;
import com.byazen.module.Category;
import com.byazen.module.Module;

/**
 * ClickGui модуль - открывает GUI по Right Shift (key 344).
 * GUI взят от Kimiko (переработанный).
 */
public class ClickGuiModule extends Module {

    public ClickGuiModule() {
        super("Click GUI", "Открывает меню модулей ByAzen. Правый Shift.", Category.DISPLAY);
        setBind(344); // Right Shift
    }

    @Override
    public boolean defaultEnabled() {
        return true;
    }

    @Override
    public void onEnable() {
        // GUI открывается только по нажатию бинда
    }

    @Override
    public void onTick() {
        // Проверяем нажатие бинда через mixin
    }
}
