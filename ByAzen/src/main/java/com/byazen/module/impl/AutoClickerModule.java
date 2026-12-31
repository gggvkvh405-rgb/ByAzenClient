package com.byazen.module.impl;

import com.byazen.module.Category;
import com.byazen.module.Module;
import com.byazen.module.settings.NumberSetting;

public class AutoClickerModule extends Module {
    private final NumberSetting cps;

    public AutoClickerModule() {
        super("Auto Clicker", "Автоматический клик.", Category.COMBAT);
        this.cps = register(new NumberSetting("CPS", "Кликов в секунду", 10.0, 1.0, 20.0, 1.0));
    }
}
