package com.byazen.module.impl;

import com.byazen.module.Category;
import com.byazen.module.Module;
import com.byazen.module.settings.NumberSetting;
import com.byazen.module.settings.ModeSetting;
import java.util.List;

public class FlightModule extends Module {
    private final NumberSetting speed;
    private final ModeSetting mode;

    public FlightModule() {
        super("Flight", "Полёт.", Category.MOVEMENT);
        this.speed = register(new NumberSetting("Speed", "Скорость полёта", 1.5, 0.5, 10.0, 0.5));
        this.mode = register(new ModeSetting("Mode", "Режим полёта", "Vanilla", List.of("Vanilla", "Creative", "Glide")));
    }
}
