package com.byazen.mixin;

import com.byazen.client.ByAzenClient;
import com.byazen.manager.ByAzenManager;
import com.byazen.module.Module;
import net.minecraft.client.Keyboard;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;

/**
 * Миксин в Keyboard - перехватывает нажатия клавиш.
 * Right Shift (key 344) открывает ClickGUI.
 */
@Mixin(Keyboard.class)
public class KeyboardMixin {

    @Inject(method = "onKey", at = @At("HEAD"))
    private void onKeyPress(long window, int key, int scancode, int action, int modifiers, CallbackInfo ci) {
        if (action != 1) return; // Только на нажатие (не удержание)

        ByAzenManager manager = ByAzenClient.getManager();
        if (manager == null) return;

        // Right Shift (344) - открыть/закрыть GUI
        if (key == 344) {
            manager.toggleGui();
            return;
        }

        // Проверка биндов модулей
        for (Module module : manager.getModules()) {
            if (module.getBind() == key) {
                module.toggle();
            }
        }
    }
}
