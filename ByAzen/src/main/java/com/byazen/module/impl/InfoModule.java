package com.byazen.module.impl;

import com.byazen.module.Category;
import com.byazen.module.Module;

public class InfoModule extends Module {
    public InfoModule() {
        super("Info", "Показывает координаты, FPS, TPS.", Category.DISPLAY);
    }
}
