package com.byazen.module.impl;

import com.byazen.module.Category;
import com.byazen.module.Module;

/**
 * ClientSwitcher - модуль переключения между 24 клиентами.
 * Отображается в GUI и позволяет быстро менять активный клиент.
 */
public class ClientSwitcherModule extends Module {

    public ClientSwitcherModule() {
        super("Client Switcher", "Переключатель между 24 клиентами.", Category.CLIENT);
    }

    @Override
    public boolean defaultEnabled() {
        return true;
    }
}
