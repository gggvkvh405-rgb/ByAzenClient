package com.byazen.hud;

import com.byazen.client.ByAzenClient;
import com.byazen.gui.component.RenderHelper;
import com.byazen.manager.ByAzenManager;
import com.byazen.module.Module;
import com.byazen.utils.ClientProfile;
import net.minecraft.client.MinecraftClient;
import net.minecraft.client.gui.DrawContext;

import java.util.Comparator;
import java.util.List;

/**
 * HudRenderer - рендеринг HUD элементов (вдохновлён HUD от Kimiko).
 * Показывает ArrayList модулей, Watermark, информацию о профиле.
 * Чёрно-белая стилистика.
 */
public class HudRenderer {

    private final MinecraftClient mc = MinecraftClient.getInstance();
    private int arrayListY = 2;
    private float animationTime = 0;

    public void render(DrawContext context, float tickDelta) {
        ByAzenManager manager = ByAzenClient.getManager();
        if (manager == null) return;
        if (mc.currentScreen != null) return; // Не рисуем HUD в меню

        animationTime += tickDelta;

        // Watermark (верхний правый угол)
        renderWatermark(context, manager);

        // ArrayList модулей (правый край)
        renderArrayList(context, manager);

        // Информация о профиле (нижний левый угол)
        renderProfileInfo(context, manager);
    }

    /**
     * Рендер водяного знака "ByAzen".
     */
    private void renderWatermark(DrawContext context, ByAzenManager manager) {
        int screenWidth = mc.getWindow().getScaledWidth();
        String watermark = "ByAzen";
        String version = ByAzenClient.CLIENT_VERSION;

        // Фон
        int bgWidth = 80;
        RenderHelper.drawRoundedRect(context, screenWidth - bgWidth - 4, 2, bgWidth, 22,
            0x880A0A0A, 3);

        // Текст
        RenderHelper.drawText(context, watermark, screenWidth - bgWidth, 5, 12, 0xFFFFFFFF);
        RenderHelper.drawText(context, version, screenWidth - 35, 8, 8, 0xFF888888);
    }

    /**
     * Рендер ArrayList - списка активных модулей.
     * Вдохновлено ArrayList от Kimiko.
     */
    private void renderArrayList(DrawContext context, ByAzenManager manager) {
        int screenWidth = mc.getWindow().getScaledWidth();
        List<Module> enabledModules = manager.getEnabledModules().stream()
            .filter(m -> !(m instanceof com.byazen.module.impl.WatermarkModule))
            .filter(m -> !(m instanceof com.byazen.module.impl.ArrayListModule))
            .sorted(Comparator.comparingInt(m -> -mc.textRenderer.getWidth(m.getDisplayName())))
            .toList();

        arrayListY = 2;
        for (int i = 0; i < enabledModules.size(); i++) {
            Module module = enabledModules.get(i);
            String name = module.getDisplayName();
            int textWidth = mc.textRenderer.getWidth(name);
            int x = screenWidth - textWidth - 8;
            int y = arrayListY + i * 12;

            // Фон
            int bgAlpha = 0xAA - (i * 3);
            if (bgAlpha < 0x33) bgAlpha = 0x33;
            int bgColor = (bgAlpha << 24) | 0x0A0A0A;

            // Анимация появления
            float animProgress = Math.min(1.0f, (animationTime - i * 0.5f) / 3.0f);
            if (animProgress < 0) animProgress = 0;

            RenderHelper.drawRoundedRect(context, x - 4, y, textWidth + 10, 11, bgColor, 2);

            // Акцентная полоса слева
            int accentAlpha = (int) (0xFF * animProgress);
            int accentColor = (accentAlpha << 24) | 0xFFFFFF;
            context.fill(x - 4, y + 1, x - 3, y + 10, accentColor);

            // Текст модуля
            int textColor = 0xFFCCCCCC + (int)(0x333333 * animProgress);
            RenderHelper.drawText(context, name, x, y + 1, 9, textColor);
        }
    }

    /**
     * Рендер информации о текущем профиле клиента.
     */
    private void renderProfileInfo(DrawContext context, ByAzenManager manager) {
        int screenHeight = mc.getWindow().getScaledHeight();
        ClientProfile profile = manager.getActiveProfile();

        int y = screenHeight - 24;

        // Фон
        RenderHelper.drawRoundedRect(context, 2, y, 140, 22, 0x880A0A0A, 3);

        // Название клиента
        RenderHelper.drawText(context, profile.getName(), 8, y + 3, 10, 0xFFFFFFFF);

        // Стиль
        String styleStr = profile.getStyle().getName();
        RenderHelper.drawText(context, styleStr, 8, y + 13, 8, 0xFF888888);

        // FPS (если доступно)
        if (mc.getCurrentFps() > 0) {
            String fps = mc.getCurrentFps() + " FPS";
            RenderHelper.drawText(context, fps, 100, y + 6, 9, 0xFFAAAAAA);
        }
    }
}
