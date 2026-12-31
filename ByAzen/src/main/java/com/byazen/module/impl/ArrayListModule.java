package com.byazen.module.impl;

import com.byazen.module.Category;
import com.byazen.module.Module;

/**
 * ArrayList - отображает список активных модулей на экране.
 * Вдохновлено ArrayList от Kimiko.
 */
public class ArrayListModule extends Module {

    public ArrayListModule() {
        super("ArrayList", "Показывает список активных модулей.", Category.DISPLAY);
    }

    @Override
    public boolean defaultEnabled() {
        return true;
    }
}
