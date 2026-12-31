package com.byazen.mixin;

import com.byazen.client.ByAzenClient;
import com.byazen.manager.ByAzenManager;
import net.minecraft.client.gui.hud.InGameHud;
import net.minecraft.client.gui.DrawContext;
import net.minecraft.client.render.RenderTickCounter;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;

/**
 * Миксин в InGameHud - рендерит HUD ByAzen поверх стандартного HUD.
 */
@Mixin(InGameHud.class)
public class InGameHudMixin {

    @Inject(method = "render", at = @At("TAIL"))
    private void onRender(DrawContext context, RenderTickCounter tickCounter, CallbackInfo ci) {
        ByAzenManager manager = ByAzenClient.getManager();
        if (manager != null) {
            manager.getHudRenderer().render(context, tickCounter.getTickDelta(true));
        }
    }
}
