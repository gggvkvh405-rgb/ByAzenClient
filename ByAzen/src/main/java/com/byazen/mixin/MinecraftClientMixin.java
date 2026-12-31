package com.byazen.mixin;

import com.byazen.client.ByAzenClient;
import com.byazen.manager.ByAzenManager;
import net.minecraft.client.MinecraftClient;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;

/**
 * Миксин в MinecraftClient - перехватывает игровой тик.
 */
@Mixin(MinecraftClient.class)
public class MinecraftClientMixin {

    @Inject(method = "tick", at = @At("HEAD"))
    private void onTick(CallbackInfo ci) {
        ByAzenManager manager = ByAzenClient.getManager();
        if (manager != null) {
            for (var module : manager.getEnabledModules()) {
                module.onTick();
            }
        }
    }
}
