package com.byazen.module.impl;

import com.byazen.module.Category;
import com.byazen.module.Module;

public class NoRenderModule extends Module {
    public NoRenderModule() {
        super("NoRender", "Отключает нежелательные визуальные эффекты.", Category.VISUALS);
    }
}
