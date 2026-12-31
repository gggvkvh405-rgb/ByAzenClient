package com.byazen.module.impl;

import com.byazen.module.Category;
import com.byazen.module.Module;

/**
 * Watermark - отображает название клиента на экране.
 */
public class WatermarkModule extends Module {

    public WatermarkModule() {
        super("Watermark", "Показывает название ByAzen на экране.", Category.DISPLAY);
    }

    @Override
    public boolean defaultEnabled() {
        return true;
    }
}
