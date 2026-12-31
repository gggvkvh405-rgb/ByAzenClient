package com.byazen.module.impl;

import com.byazen.module.Category;
import com.byazen.module.Module;
import com.byazen.module.settings.NumberSetting;
import com.byazen.module.settings.ModeSetting;
import java.util.List;

public class KillAuraModule extends Module {
    private final NumberSetting range;
    private final NumberSetting cps;
    private final ModeSetting mode;

    public KillAuraModule() {
        super("Kill Aura", "Автоматическая атака ближайших сущностей.", Category.COMBAT);
        this.range = register(new NumberSetting("Range", "Дистанция атаки", 4.0, 1.0, 6.0, 0.5));
        this.cps = register(new NumberSetting("CPS", "Кликов в секунду", 12.0, 1.0, 20.0, 1.0));
        this.mode = register(new ModeSetting("Mode", "Режим атаки", "Single", List.of("Single", "Switch", "Multi")));
    }
}
