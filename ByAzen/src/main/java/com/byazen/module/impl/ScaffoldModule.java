package com.byazen.module.impl;

import com.byazen.module.Category;
import com.byazen.module.Module;
import com.byazen.module.settings.ModeSetting;
import java.util.List;

public class ScaffoldModule extends Module {
    private final ModeSetting mode;

    public ScaffoldModule() {
        super("Scaffold", "Автоматическая постройка под ногами.", Category.PLAYER);
        this.mode = register(new ModeSetting("Mode", "Режим Scaffold", "Normal", List.of("Normal", "Expand", "Tower")));
    }
}
