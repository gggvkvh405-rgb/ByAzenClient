package com.byazen.module.impl;

import com.byazen.module.Category;
import com.byazen.module.Module;
import com.byazen.module.settings.BooleanSetting;
import com.byazen.module.settings.NumberSetting;

public class CrosshairModule extends Module {
    private final NumberSetting size;
    private final NumberSetting gap;
    private final BooleanSetting dot;

    public CrosshairModule() {
        super("Crosshair", "Кастомный прицел.", Category.VISUALS);
        this.size = register(new NumberSetting("Size", "Размер прицела", 5.0, 1.0, 20.0, 1.0));
        this.gap = register(new NumberSetting("Gap", "Отступ от центра", 2.0, 0.0, 10.0, 0.5));
        this.dot = register(new BooleanSetting("Dot", "Точка в центре", true));
    }
}
