package com.byazen.gui;

import com.byazen.client.ByAzenClient;
import com.byazen.manager.ByAzenManager;
import com.byazen.module.Category;
import com.byazen.module.Module;
import com.byazen.utils.ClientProfile;
import com.byazen.gui.panel.ClientSelectorPanel;
import com.byazen.gui.panel.ModulePanel;
import com.byazen.gui.component.RenderHelper;
import net.minecraft.client.gui.DrawContext;
import net.minecraft.client.gui.screen.Screen;
import net.minecraft.text.Text;

import java.util.ArrayList;
import java.util.List;

/**
 * ClickGuiScreen - главный экран GUI ByAzen.
 * Открывается по нажатию Right Shift (key 344).
 * Слева - панель выбора клиента, справа - панели модулей по категориям.
 */
public class ClickGuiScreen extends Screen {

    private final ByAzenManager manager;
    private final List<ModulePanel> modulePanels = new ArrayList<>();
    private final ClientSelectorPanel clientSelectorPanel;

    // Цветовая схема (чёрно-белая)
    public static final int COLOR_BG = 0xCC0A0A0A;        // Фон - почти чёрный
    public static final int COLOR_PANEL = 0xDD141414;     // Панели - тёмно-серый
    public static final int COLOR_PANEL_HEADER = 0xFF1A1A1A; // Заголовок панели
    public static final int COLOR_BORDER = 0xFF3A3A3A;    // Границы
    public static final int COLOR_TEXT = 0xFFE8E8E8;      // Текст
    public static final int COLOR_TEXT_DIM = 0xFF888888;   // Приглушённый текст
    public static final int COLOR_ACTIVE = 0xFFFFFFFF;    // Активный элемент
    public static final int COLOR_HOVER = 0xFF2A2A2A;     // Наведение
    public static final int COLOR_MODULE_ON = 0xFFFFFFFF; // Модуль включён
    public static final int COLOR_MODULE_OFF = 0xFF666666;// Модуль выключен
    public static final int COLOR_SELECTED = 0xFF333333;  // Выбранный клиент

    private int scrollOffset = 0;
    private int selectedCategoryIndex = 0;

    public ClickGuiScreen() {
        super(Text.literal("ByAzen Client"));
        this.manager = ByAzenClient.getManager();
        this.clientSelectorPanel = new ClientSelectorPanel(this);
        initModulePanels();
    }

    private void initModulePanels() {
        modulePanels.clear();
        int panelX = 140; // После панели выбора клиента
        int panelWidth = 120;
        int panelSpacing = 4;

        for (Category category : Category.values()) {
            List<Module> categoryModules = manager.getModulesByCategory(category);
            if (!categoryModules.isEmpty()) {
                ModulePanel panel = new ModulePanel(category, categoryModules, panelX, 10, panelWidth);
                modulePanels.add(panel);
                panelX += panelWidth + panelSpacing;
            }
        }
    }

    @Override
    public boolean shouldPause() {
        return false;
    }

    @Override
    public void render(DrawContext context, int mouseX, int mouseY, float delta) {
        // Затемнённый фон
        RenderHelper.drawGradientBackground(context, width, height);

        // Заголовок ByAzen
        RenderHelper.drawText(context, "ByAzen Client", 10, 4, 14, COLOR_ACTIVE);
        RenderHelper.drawText(context, manager.getActiveProfile().getName(), 10, 16, 10, COLOR_TEXT_DIM);

        // Панель выбора клиента (слева)
        clientSelectorPanel.render(context, mouseX, mouseY, delta);

        // Вертикальная линия-разделитель
        RenderHelper.drawLine(context, 132, 0, 132, height, COLOR_BORDER);

        // Панели модулей
        for (ModulePanel panel : modulePanels) {
            panel.render(context, mouseX, mouseY, delta);
        }

        super.render(context, mouseX, mouseY, delta);
    }

    @Override
    public boolean mouseClicked(double mouseX, double mouseY, int button) {
        // Проверка клика по панели выбора клиента
        if (clientSelectorPanel.mouseClicked(mouseX, mouseY, button)) {
            return true;
        }

        // Проверка клика по панелям модулей
        for (ModulePanel panel : modulePanels) {
            if (panel.mouseClicked(mouseX, mouseY, button)) {
                return true;
            }
        }

        return super.mouseClicked(mouseX, mouseY, button);
    }

    @Override
    public boolean mouseScrolled(double mouseX, double mouseY, double horizontalAmount, double verticalAmount) {
        // Прокрутка в панелях модулей
        for (ModulePanel panel : modulePanels) {
            if (panel.isMouseOver(mouseX, mouseY)) {
                panel.scroll((int) verticalAmount);
                return true;
            }
        }
        // Прокрутка в панели выбора клиента
        if (clientSelectorPanel.isMouseOver(mouseX, mouseY)) {
            clientSelectorPanel.scroll((int) verticalAmount);
            return true;
        }
        return super.mouseScrolled(mouseX, mouseY, horizontalAmount, verticalAmount);
    }

    @Override
    public boolean keyPressed(int keyCode, int scanCode, int modifiers) {
        if (keyCode == 344 || keyCode == 340) { // Right Shift or Left Shift
            // Закрыть GUI
            if (client != null) {
                client.setScreen(null);
            }
            return true;
        }
        return super.keyPressed(keyCode, scanCode, modifiers);
    }

    public ByAzenManager getManager() {
        return manager;
    }

    public int getScreenWidth() {
        return width;
    }

    public int getScreenHeight() {
        return height;
    }
}
