package com.byazen.module.impl;

import com.byazen.module.Category;
import com.byazen.module.Module;

/**
 * TargetHud - отображает информацию о цели.
 * Вдохновлено TargetHud от Kimiko.
 */
public class TargetHudModule extends Module {
    public TargetHudModule() {
        super("Target HUD", "Показывает HP и информацию о цели.", Category.DISPLAY);
    }
}
