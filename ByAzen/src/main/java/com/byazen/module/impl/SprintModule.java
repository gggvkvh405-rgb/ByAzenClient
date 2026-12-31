package com.byazen.module.impl;

import com.byazen.module.Category;
import com.byazen.module.Module;

public class SprintModule extends Module {
    public SprintModule() {
        super("Sprint", "Автоматический спринт.", Category.MOVEMENT);
    }
    @Override
    public boolean defaultEnabled() { return true; }
}
