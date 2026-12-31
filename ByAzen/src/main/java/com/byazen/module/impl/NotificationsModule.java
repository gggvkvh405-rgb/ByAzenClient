package com.byazen.module.impl;

import com.byazen.module.Category;
import com.byazen.module.Module;

public class NotificationsModule extends Module {
    public NotificationsModule() {
        super("Notifications", "Показывает уведомления клиента.", Category.DISPLAY);
    }
    @Override
    public boolean defaultEnabled() { return true; }
}
