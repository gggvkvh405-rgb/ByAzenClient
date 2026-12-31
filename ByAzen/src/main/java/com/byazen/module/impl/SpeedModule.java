package com.byazen.module.impl;

import com.byazen.module.Category;
import com.byazen.module.Module;
import com.byazen.module.settings.NumberSetting;

public class SpeedModule extends Module {
    private final NumberSetting multiplier;

    public SpeedModule() {
        super("Speed", "Увеличение скорости.", Category.MOVEMENT);
        this.multiplier = register(new NumberSetting("Multiplier", "Множитель скорости", 1.5, 1.0, 5.0, 0.1));
    }
}
