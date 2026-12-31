package com.byazen.mixin;

import com.byazen.client.ByAzenClient;
import com.byazen.manager.ByAzenManager;
import net.minecraft.client.render.GameRenderer;
import net.minecraft.client.gui.DrawContext;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;

/**
 * Миксин в GameRenderer - для рендеринга HUD.
 */
@Mixin(GameRenderer.class)
public class GameRendererMixin {

    @Inject(method = "render", at = @At("TAIL"))
    private void onRender(float tickDelta, long nanoTime, boolean renderLevel, CallbackInfo ci) {
        ByAzenManager manager = ByAzenClient.getManager();
        if (manager != null) {
            // HUD рендерится через InGameHudMixin
        }
    }
}
