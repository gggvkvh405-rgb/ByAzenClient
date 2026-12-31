package com.byazen.gui.component;

import net.minecraft.client.MinecraftClient;
import net.minecraft.client.gui.DrawContext;

/**
 * RenderHelper - утилиты рендеринга для GUI ByAzen.
 * Вдохновлено рендер-системой Kimiko (чёрно-белая тема).
 */
public class RenderHelper {

    /**
     * Рисует текст указанного размера.
     */
    public static void drawText(DrawContext context, String text, int x, int y, float scale, int color) {
        var matrices = context.getMatrices();
        matrices.push();
        matrices.translate(x, y, 0);
        matrices.scale(scale / 9.0f, scale / 9.0f, 1.0f);
        context.drawText(MinecraftClient.getInstance().textRenderer,
            net.minecraft.text.Text.literal(text), 0, 0, color, false);
        matrices.pop();
    }

    /**
     * Рисует закруглённый прямоугольник (через серию прямоугольников).
     */
    public static void drawRoundedRect(DrawContext context, int x, int y, int width, int height, int color, int radius) {
        // Для простоты используем обычный прямоугольник - Minecraft не поддерживает
        // нативные скруглённые углы в DrawContext
        context.fill(x + radius, y, x + width - radius, y + height, color);
        context.fill(x, y + radius, x + width, y + height - radius, color);

        if (radius > 0) {
            // Углы
            context.fill(x, y + radius, x + radius, y + height - radius, color);
            context.fill(x + width - radius, y + radius, x + width, y + height - radius, color);
            context.fill(x + radius, y, x + width - radius, y + radius, color);
            context.fill(x + radius, y + height - radius, x + width - radius, y + height, color);
        }
    }

    /**
     * Рисует вертикальную линию.
     */
    public static void drawLine(DrawContext context, int x1, int y1, int x2, int y2, int color) {
        if (x1 == x2) {
            // Вертикальная
            context.fill(x1, Math.min(y1, y2), x1 + 1, Math.max(y1, y2), color);
        } else {
            // Горизонтальная
            context.fill(Math.min(x1, x2), y1, Math.max(x1, x2), y1 + 1, color);
        }
    }

    /**
     * Рисует градиентный фон для GUI.
     */
    public static void drawGradientBackground(DrawContext context, int width, int height) {
        // Тёмный полупрозрачный фон
        context.fill(0, 0, width, height, 0xAA000000);

        // Лёгкий градиент сверху (более светлый)
        for (int i = 0; i < 60; i++) {
            int alpha = (int) (0x15 * (1.0f - i / 60.0f));
            context.fill(0, i, width, i + 1, (alpha << 24) | 0x111111);
        }

        // Лёгкий градиент снизу
        for (int i = 0; i < 40; i++) {
            int alpha = (int) (0x0A * (1.0f - i / 40.0f));
            context.fill(0, height - 40 + i, width, height - 40 + i + 1, (alpha << 24) | 0x0A0A0A);
        }
    }

    /**
     * Рисует прямоугольник с обводкой.
     */
    public static void drawBorderedRect(DrawContext context, int x, int y, int width, int height,
                                         int fillColor, int borderColor) {
        // Обводка
        context.fill(x - 1, y - 1, x + width + 1, y + height + 1, borderColor);
        // Заполнение
        context.fill(x, y, x + width, y + height, fillColor);
    }

    /**
     * Рисует горизонтальный градиент.
     */
    public static void drawHorizontalGradient(DrawContext context, int x, int y, int width, int height,
                                               int leftColor, int rightColor) {
        for (int i = 0; i < width; i++) {
            float ratio = (float) i / width;
            int color = blendColor(leftColor, rightColor, ratio);
            context.fill(x + i, y, x + i + 1, y + height, color);
        }
    }

    /**
     * Смешивает два цвета.
     */
    public static int blendColor(int color1, int color2, float ratio) {
        int a1 = (color1 >> 24) & 0xFF;
        int r1 = (color1 >> 16) & 0xFF;
        int g1 = (color1 >> 8) & 0xFF;
        int b1 = color1 & 0xFF;

        int a2 = (color2 >> 24) & 0xFF;
        int r2 = (color2 >> 16) & 0xFF;
        int g2 = (color2 >> 8) & 0xFF;
        int b2 = color2 & 0xFF;

        int a = (int) (a1 + (a2 - a1) * ratio);
        int r = (int) (r1 + (r2 - r1) * ratio);
        int g = (int) (g1 + (g2 - g1) * ratio);
        int b = (int) (b1 + (b2 - b1) * ratio);

        return (a << 24) | (r << 16) | (g << 8) | b;
    }

    /**
     * Рисует полосу прогресса (для слайдеров).
     */
    public static void drawSlider(DrawContext context, int x, int y, int width, int height,
                                   float progress, int bgColor, int fillColor) {
        // Фон
        context.fill(x, y, x + width, y + height, bgColor);
        // Заполнение
        int fillWidth = (int) (width * progress);
        context.fill(x, y, x + fillWidth, y + height, fillColor);
    }
}
