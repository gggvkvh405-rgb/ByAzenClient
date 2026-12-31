package com.byazen.gui.panel;

import com.byazen.gui.ClickGuiScreen;
import com.byazen.gui.component.RenderHelper;
import com.byazen.module.Category;
import com.byazen.module.Module;
import net.minecraft.client.gui.DrawContext;
import java.util.List;

/**
 * ModulePanel - панель модулей одной категории.
 * Показывает заголовок категории и список модулей.
 */
public class ModulePanel {

    private static final int HEADER_HEIGHT = 20;
    private static final int MODULE_HEIGHT = 18;
    private static final int PADDING = 2;
    private static final int MAX_VISIBLE = 20;

    private final Category category;
    private final List<Module> modules;
    private int x, y, width;
    private int scrollOffset = 0;
    private boolean expanded = true;
    private int hoveredModuleIndex = -1;

    public ModulePanel(Category category, List<Module> modules, int x, int y, int width) {
        this.category = category;
        this.modules = modules;
        this.x = x;
        this.y = y;
        this.width = width;
    }

    public void render(DrawContext context, int mouseX, int mouseY, float delta) {
        int visibleCount = Math.min(modules.size(), MAX_VISIBLE);
        int panelHeight = HEADER_HEIGHT + (expanded ? visibleCount * MODULE_HEIGHT + 4 : 0);

        // Фон панели
        RenderHelper.drawRoundedRect(context, x, y, width, panelHeight,
            ClickGuiScreen.COLOR_PANEL, 3);

        // Заголовок категории
        RenderHelper.drawRoundedRect(context, x, y, width, HEADER_HEIGHT,
            ClickGuiScreen.COLOR_PANEL_HEADER, 3);
        RenderHelper.drawText(context, category.getDisplayName().toUpperCase(),
            x + 6, y + 5, 10, ClickGuiScreen.COLOR_ACTIVE);

        // Счётчик модулей
        long enabledCount = modules.stream().filter(Module::isEnabled).count();
        String countStr = enabledCount + "/" + modules.size();
        RenderHelper.drawText(context, countStr, x + width - 30, y + 6, 8,
            ClickGuiScreen.COLOR_TEXT_DIM);

        if (!expanded) return;

        // Модули
        hoveredModuleIndex = -1;
        int moduleY = y + HEADER_HEIGHT + 2;
        int startIndex = Math.max(0, scrollOffset);
        int endIndex = Math.min(modules.size(), startIndex + MAX_VISIBLE);

        for (int i = startIndex; i < endIndex; i++) {
            Module module = modules.get(i);
            int mY = moduleY + (i - startIndex) * MODULE_HEIGHT;
            boolean isEnabled = module.isEnabled();
            boolean isHovered = mouseX >= x + PADDING && mouseX <= x + width - PADDING
                && mouseY >= mY && mouseY <= mY + MODULE_HEIGHT - 2;

            if (isHovered) {
                hoveredModuleIndex = i;
                RenderHelper.drawRoundedRect(context, x + PADDING, mY, width - PADDING * 2,
                    MODULE_HEIGHT - 2, ClickGuiScreen.COLOR_HOVER, 2);
            }

            // Индикатор вкл/выкл
            if (isEnabled) {
                RenderHelper.drawRoundedRect(context, x + 3, mY + 5, 2, MODULE_HEIGHT - 12,
                    ClickGuiScreen.COLOR_ACTIVE, 1);
            }

            // Имя модуля
            int textColor = isEnabled ? ClickGuiScreen.COLOR_MODULE_ON : ClickGuiScreen.COLOR_MODULE_OFF;
            if (isHovered && !isEnabled) {
                textColor = ClickGuiScreen.COLOR_TEXT;
            }
            String moduleName = module.getName();
            if (moduleName.length() > 14) moduleName = moduleName.substring(0, 12) + "..";
            RenderHelper.drawText(context, moduleName, x + 10, mY + 4, 10, textColor);

            // Кнопка бинда
            if (module.getBind() > 0) {
                String bindStr = getKeyName(module.getBind());
                RenderHelper.drawText(context, "[" + bindStr + "]", x + width - 30, mY + 5,
                    7, ClickGuiScreen.COLOR_TEXT_DIM);
            }
        }
    }

    public boolean mouseClicked(double mouseX, double mouseY, int button) {
        if (!isMouseOver(mouseX, mouseY)) return false;

        // Клик по заголовку - сворачиваем/разворачиваем
        if (mouseY >= y && mouseY <= y + HEADER_HEIGHT) {
            expanded = !expanded;
            return true;
        }

        if (button != 0) return false;

        // Клик по модулю
        int moduleY = y + HEADER_HEIGHT + 2;
        int startIndex = Math.max(0, scrollOffset);
        int endIndex = Math.min(modules.size(), startIndex + MAX_VISIBLE);

        for (int i = startIndex; i < endIndex; i++) {
            int mY = moduleY + (i - startIndex) * 18;
            if (mouseX >= x + PADDING && mouseX <= x + width - PADDING
                && mouseY >= mY && mouseY <= mY + 16) {
                modules.get(i).toggle();
                return true;
            }
        }

        return false;
    }

    public void scroll(int amount) {
        int maxScroll = Math.max(0, modules.size() - MAX_VISIBLE);
        scrollOffset = Math.max(0, Math.min(maxScroll, scrollOffset - amount));
    }

    public boolean isMouseOver(double mouseX, double mouseY) {
        int panelHeight = HEADER_HEIGHT + (expanded ? Math.min(modules.size(), MAX_VISIBLE) * 18 + 4 : 0);
        return mouseX >= x && mouseX <= x + width && mouseY >= y && mouseY <= y + panelHeight;
    }

    private String getKeyName(int keyCode) {
        // Простой маппинг для популярных клавиш
        return switch (keyCode) {
            case 344 -> "RShift";
            case 340 -> "LShift";
            case 341 -> "LCtrl";
            case 345 -> "RCtrl";
            case 342 -> "LAlt";
            case 346 -> "RAlt";
            case 65 -> "A";
            case 66 -> "B";
            case 67 -> "C";
            case 68 -> "D";
            case 69 -> "E";
            case 70 -> "F";
            case 71 -> "G";
            case 72 -> "H";
            case 73 -> "I";
            case 74 -> "J";
            case 75 -> "K";
            case 76 -> "L";
            case 77 -> "M";
            case 78 -> "N";
            case 79 -> "O";
            case 80 -> "P";
            case 81 -> "Q";
            case 82 -> "R";
            case 83 -> "S";
            case 84 -> "T";
            case 85 -> "U";
            case 86 -> "V";
            case 87 -> "W";
            case 88 -> "X";
            case 89 -> "Y";
            case 90 -> "Z";
            default -> "K" + keyCode;
        };
    }

    public int getX() { return x; }
    public int getY() { return y; }
    public int getWidth() { return width; }
}
