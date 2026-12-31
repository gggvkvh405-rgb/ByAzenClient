package com.byazen.gui.panel;

import com.byazen.client.ByAzenClient;
import com.byazen.gui.ClickGuiScreen;
import com.byazen.gui.component.RenderHelper;
import com.byazen.manager.ByAzenManager;
import com.byazen.utils.ClientProfile;

import net.minecraft.client.gui.DrawContext;
import java.util.List;

/**
 * ClientSelectorPanel - панель выбора клиента (слева в GUI).
 * Показывает текущий выбранный клиент и позволяет переключаться между 24 клиентами.
 */
public class ClientSelectorPanel {

    private static final int PANEL_X = 2;
    private static final int PANEL_Y = 28;
    private static final int PANEL_WIDTH = 128;
    private static final int ITEM_HEIGHT = 22;
    private static final int HEADER_HEIGHT = 28;
    private static final int MAX_VISIBLE_ITEMS = 18;

    private final ClickGuiScreen parent;
    private final ByAzenManager manager;
    private int scrollOffset = 0;
    private int hoveredIndex = -1;

    public ClientSelectorPanel(ClickGuiScreen parent) {
        this.parent = parent;
        this.manager = parent.getManager();
    }

    public void render(DrawContext context, int mouseX, int mouseY, float delta) {
        List<ClientProfile> profiles = manager.getClientProfiles();
        ClientProfile active = manager.getActiveProfile();

        // Фон панели
        RenderHelper.drawRoundedRect(context, PANEL_X, PANEL_Y, PANEL_WIDTH,
            HEADER_HEIGHT + Math.min(profiles.size(), MAX_VISIBLE_ITEMS) * ITEM_HEIGHT + 8,
            ClickGuiScreen.COLOR_PANEL, 4);

        // Заголовок
        RenderHelper.drawRoundedRect(context, PANEL_X, PANEL_Y, PANEL_WIDTH, HEADER_HEIGHT,
            ClickGuiScreen.COLOR_PANEL_HEADER, 4);

        RenderHelper.drawText(context, "CLIENT", PANEL_X + 8, PANEL_Y + 5, 11, ClickGuiScreen.COLOR_TEXT_DIM);
        RenderHelper.drawText(context, active.getName(), PANEL_X + 8, PANEL_Y + 15, 14, ClickGuiScreen.COLOR_ACTIVE);

        // Список клиентов
        int listY = PANEL_Y + HEADER_HEIGHT + 4;
        hoveredIndex = -1;

        int startIndex = Math.max(0, scrollOffset);
        int endIndex = Math.min(profiles.size(), startIndex + MAX_VISIBLE_ITEMS);

        for (int i = startIndex; i < endIndex; i++) {
            ClientProfile profile = profiles.get(i);
            int itemY = listY + (i - startIndex) * ITEM_HEIGHT;
            boolean isActive = profile.getName().equals(active.getName());
            boolean isHovered = mouseX >= PANEL_X + 2 && mouseX <= PANEL_X + PANEL_WIDTH - 2
                && mouseY >= itemY && mouseY <= itemY + ITEM_HEIGHT - 2;

            if (isHovered) {
                hoveredIndex = i;
            }

            // Фон элемента
            int bgColor;
            if (isActive) {
                bgColor = ClickGuiScreen.COLOR_SELECTED;
            } else if (isHovered) {
                bgColor = ClickGuiScreen.COLOR_HOVER;
            } else {
                bgColor = 0x00000000; // Прозрачный
            }

            if (bgColor != 0x00000000) {
                RenderHelper.drawRoundedRect(context, PANEL_X + 2, itemY, PANEL_WIDTH - 4,
                    ITEM_HEIGHT - 2, bgColor, 3);
            }

            // Индикатор активного
            if (isActive) {
                RenderHelper.drawRoundedRect(context, PANEL_X + 4, itemY + 4, 3,
                    ITEM_HEIGHT - 10, ClickGuiScreen.COLOR_ACTIVE, 1);
            }

            // Имя клиента
            int textColor = isActive ? ClickGuiScreen.COLOR_ACTIVE :
                (isHovered ? ClickGuiScreen.COLOR_TEXT : ClickGuiScreen.COLOR_TEXT_DIM);
            RenderHelper.drawText(context, profile.getName(), PANEL_X + 14, itemY + 3,
                isActive ? 12 : 11, textColor);

            // Описание (мелким шрифтом)
            String desc = profile.getDescription();
            if (desc.length() > 24) desc = desc.substring(0, 21) + "...";
            RenderHelper.drawText(context, desc, PANEL_X + 14, itemY + 13,
                8, isActive ? ClickGuiScreen.COLOR_TEXT_DIM : ClickGuiScreen.COLOR_TEXT_DIM);
        }

        // Скролл-индикатор (если нужно)
        if (profiles.size() > MAX_VISIBLE_ITEMS) {
            int totalHeight = Math.min(profiles.size(), MAX_VISIBLE_ITEMS) * ITEM_HEIGHT;
            int scrollBarHeight = Math.max(10, totalHeight * MAX_VISIBLE_ITEMS / profiles.size());
            int scrollBarY = listY + (totalHeight - scrollBarHeight) * scrollOffset
                / Math.max(1, profiles.size() - MAX_VISIBLE_ITEMS);
            RenderHelper.drawRoundedRect(context, PANEL_X + PANEL_WIDTH - 4, scrollBarY,
                2, scrollBarHeight, ClickGuiScreen.COLOR_BORDER, 1);
        }
    }

    public boolean mouseClicked(double mouseX, double mouseY, int button) {
        if (!isMouseOver(mouseX, mouseY)) return false;
        if (button != 0) return false;

        List<ClientProfile> profiles = manager.getClientProfiles();
        int listY = PANEL_Y + HEADER_HEIGHT + 4;
        int startIndex = Math.max(0, scrollOffset);
        int endIndex = Math.min(profiles.size(), startIndex + MAX_VISIBLE_ITEMS);

        for (int i = startIndex; i < endIndex; i++) {
            int itemY = listY + (i - startIndex) * ITEM_HEIGHT;
            if (mouseX >= PANEL_X + 2 && mouseX <= PANEL_X + PANEL_WIDTH - 2
                && mouseY >= itemY && mouseY <= itemY + ITEM_HEIGHT - 2) {
                // Переключаем на выбранный профиль
                manager.setActiveProfile(profiles.get(i));
                return true;
            }
        }

        return false;
    }

    public void scroll(int amount) {
        List<ClientProfile> profiles = manager.getClientProfiles();
        int maxScroll = Math.max(0, profiles.size() - MAX_VISIBLE_ITEMS);
        scrollOffset = Math.max(0, Math.min(maxScroll, scrollOffset - amount));
    }

    public boolean isMouseOver(double mouseX, double mouseY) {
        return mouseX >= PANEL_X && mouseX <= PANEL_X + PANEL_WIDTH
            && mouseY >= PANEL_Y && mouseY <= PANEL_Y + HEADER_HEIGHT
            + Math.min(manager.getClientProfiles().size(), MAX_VISIBLE_ITEMS) * ITEM_HEIGHT + 8;
    }
}
