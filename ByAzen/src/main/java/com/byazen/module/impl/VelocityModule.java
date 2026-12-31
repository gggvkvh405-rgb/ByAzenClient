package com.byazen.module.impl;

import com.byazen.module.Category;
import com.byazen.module.Module;
import com.byazen.module.settings.NumberSetting;

public class VelocityModule extends Module {
    private final NumberSetting horizontal;
    private final NumberSetting vertical;

    public VelocityModule() {
        super("Velocity", "Уменьшает отбрасывание.", Category.COMBAT);
        this.horizontal = register(new NumberSetting("Horizontal", "Горизонтальная Velocity", 0.0, 0.0, 100.0, 5.0));
        this.vertical = register(new NumberSetting("Vertical", "Вертикальная Velocity", 0.0, 0.0, 100.0, 5.0));
    }
}
