package com.byazen.client;

import net.fabricmc.api.ClientModInitializer;
import net.fabricmc.api.ModInitializer;
import com.byazen.manager.ByAzenManager;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * ByAzen Client - главный класс мода.
 * Fabric-клиент для Minecraft 1.21.11 с GUI от Kimiko,
 * переключением между 24 клиентами и лаунчером.
 */
public class ByAzenClient implements ModInitializer, ClientModInitializer {

    public static final String CLIENT_NAME = "ByAzen";
    public static final String CLIENT_VERSION = "v1.0.0";
    public static final String MOD_ID = "byazen";
    public static final Logger LOGGER = LoggerFactory.getLogger(CLIENT_NAME);

    private static ByAzenManager manager;

    @Override
    public void onInitialize() {
        LOGGER.info("[ByAzen] Инициализация мода...");
    }

    @Override
    public void onInitializeClient() {
        LOGGER.info("[ByAzen] Инициализация клиента v" + CLIENT_VERSION);
        manager = new ByAzenManager();
        manager.init();
        LOGGER.info("[ByAzen] ByAzen Client загружен! Нажми Right Shift для открытия GUI.");
    }

    public static ByAzenManager getManager() {
        return manager;
    }

    public static String namespace() {
        return MOD_ID;
    }
}
