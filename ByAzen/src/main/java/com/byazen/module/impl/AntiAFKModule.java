package com.byazen.module.impl;

import com.byazen.module.Category;
import com.byazen.module.Module;

public class AntiAFKModule extends Module {
    public AntiAFKModule() {
        super("Anti AFK", "Предотвращает кик за AFK.", Category.PLAYER);
    }
}
