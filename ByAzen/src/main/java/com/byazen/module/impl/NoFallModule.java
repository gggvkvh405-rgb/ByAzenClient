package com.byazen.module.impl;

import com.byazen.module.Category;
import com.byazen.module.Module;

public class NoFallModule extends Module {
    public NoFallModule() {
        super("NoFall", "Отключает урон от падения.", Category.MOVEMENT);
    }
}
