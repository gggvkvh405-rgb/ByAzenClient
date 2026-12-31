package com.byazen.module.impl;

import com.byazen.module.Category;
import com.byazen.module.Module;
import com.byazen.module.settings.NumberSetting;

public class StepModule extends Module {
    private final NumberSetting height;

    public StepModule() {
        super("Step", "Автоматический подъём на блоки.", Category.MOVEMENT);
        this.height = register(new NumberSetting("Height", "Высота шага", 1.0, 0.5, 5.0, 0.5));
    }
}
