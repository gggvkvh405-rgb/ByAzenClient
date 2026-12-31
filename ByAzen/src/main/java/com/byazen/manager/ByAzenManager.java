package com.byazen.manager;

import com.byazen.client.ByAzenClient;
import com.byazen.module.Module;
import com.byazen.module.Category;
import com.byazen.module.impl.*;
import com.byazen.gui.ClickGuiScreen;
import com.byazen.hud.HudRenderer;
import com.byazen.utils.ClientProfile;
import net.minecraft.client.MinecraftClient;
import java.util.*;
import java.util.concurrent.CopyOnWriteArrayList;

/**
 * ByAzenManager - центральный менеджер клиента.
 * Управляет модулями, HUD, GUI и профилем выбранного клиента.
 */
public class ByAzenManager {

    private final MinecraftClient mc = MinecraftClient.getInstance();
    private final List<Module> modules = new CopyOnWriteArrayList<>();
    private final List<ClientProfile> clientProfiles = new ArrayList<>();
    private ClientProfile activeProfile;
    private ClickGuiScreen clickGui;
    private HudRenderer hudRenderer;

    public void init() {
        ByAzenClient.LOGGER.info("[ByAzen] Регистрация профилей клиентов...");
        registerClientProfiles();

        ByAzenClient.LOGGER.info("[ByAzen] Регистрация модулей...");
        registerModules();

        hudRenderer = new HudRenderer();
        clickGui = new ClickGuiScreen();

        // Устанавливаем Kimiko как дефолтный профиль
        activeProfile = clientProfiles.stream()
            .filter(p -> p.getName().equals("Kimiko"))
            .findFirst()
            .orElse(clientProfiles.get(0));

        ByAzenClient.LOGGER.info("[ByAzen] Активный профиль: " + activeProfile.getName());
        ByAzenClient.LOGGER.info("[ByAzen] Загружено модулей: " + modules.size());
    }

    private void registerClientProfiles() {
        // Все 24 клиента из репозитория
        clientProfiles.add(new ClientProfile("Kimiko", "Визуальный клиент с продвинутым GUI", ClientProfile.Style.MODERN));
        clientProfiles.add(new ClientProfile("AstralisGuard", "Защитный клиент с анти-читом", ClientProfile.Style.SHIELD));
        clientProfiles.add(new ClientProfile("Cometa", "Оффлайн клиент с визуалами", ClientProfile.Style.MINIMAL));
        clientProfiles.add(new ClientProfile("Cortex", "Лёгкий клиент для PvP", ClientProfile.Style.AGGRESSIVE));
        clientProfiles.add(new ClientProfile("Energy", "Энергичный клиент с модулями", ClientProfile.Style.DYNAMIC));
        clientProfiles.add(new ClientProfile("Flower", "Визуальный клиент", ClientProfile.Style.NATURE));
        clientProfiles.add(new ClientProfile("LexoraVisuals", "Клиент визуальных эффектов", ClientProfile.Style.CRYSTAL));
        clientProfiles.add(new ClientProfile("Mio", "Минималистичный клиент", ClientProfile.Style.MINIMAL));
        clientProfiles.add(new ClientProfile("Nuclear", "Мощный PvP клиент", ClientProfile.Style.AGGRESSIVE));
        clientProfiles.add(new ClientProfile("Nursultan", "Стартовый клиент", ClientProfile.Style.CLASSIC));
        clientProfiles.add(new ClientProfile("PackStudio", "Клиент для работы с паками", ClientProfile.Style.TECHNICAL));
        clientProfiles.add(new ClientProfile("Pulse", "Пульсирующий клиент", ClientProfile.Style.DYNAMIC));
        clientProfiles.add(new ClientProfile("Really", "Реальный PvP клиент", ClientProfile.Style.AGGRESSIVE));
        clientProfiles.add(new ClientProfile("Rockstar", "Рок-звезда клиентов", ClientProfile.Style.STYLISH));
        clientProfiles.add(new ClientProfile("Ryzen", "Быстрый и мощный", ClientProfile.Style.TECHNICAL));
        clientProfiles.add(new ClientProfile("SpaceVisuals", "Космические визуалы", ClientProfile.Style.COSMIC));
        clientProfiles.add(new ClientProfile("SystemSRC", "Системный клиент 1.21.11", ClientProfile.Style.TECHNICAL));
        clientProfiles.add(new ClientProfile("Wexside", "Сторонний клиент", ClientProfile.Style.MODERN));
        clientProfiles.add(new ClientProfile("ZenitOpus", "Опус зенита", ClientProfile.Style.CLASSIC));
        clientProfiles.add(new ClientProfile("Dystopia", "Антиутопия клиентов", ClientProfile.Style.DARK));
        clientProfiles.add(new ClientProfile("Fading", "Клиент с фейдинг-эффектами", ClientProfile.Style.MINIMAL));
        clientProfiles.add(new ClientProfile("Quant", "Квантовый клиент", ClientProfile.Style.TECHNICAL));
        clientProfiles.add(new ClientProfile("Zenith", "Высшая точка", ClientProfile.Style.STYLISH));
        clientProfiles.add(new ClientProfile("ByAzen", "Родной клиент", ClientProfile.Style.MODERN));
    }

    private void registerModules() {
        // === DISPLAY модули ===
        modules.add(new ClickGuiModule());
        modules.add(new ArrayListModule());
        modules.add(new WatermarkModule());
        modules.add(new ArmorHudModule());
        modules.add(new KeyStrokesModule());
        modules.add(new TargetHudModule());
        modules.add(new CooldownsModule());
        modules.add(new NotificationsModule());
        modules.add(new ClientSwitcherModule());
        modules.add(new InfoModule());

        // === VISUALS модули ===
        modules.add(new CrosshairModule());
        modules.add(new NameTagsModule());
        modules.add(new GlowEspModule());
        modules.add(new BlockOverlayModule());
        modules.add(new NoRenderModule());
        modules.add(new ViewModelModule());
        modules.add(new HitColorModule());
        modules.add(new TrailsModule());
        modules.add(new ItemPhysicsModule());
        modules.add(new CustomHotbarModule());

        // === COMBAT модули ===
        modules.add(new KillAuraModule());
        modules.add(new AutoClickerModule());
        modules.add(new CriticalsModule());
        modules.add(new VelocityModule());

        // === MOVEMENT модули ===
        modules.add(new SprintModule());
        modules.add(new FlightModule());
        modules.add(new SpeedModule());
        modules.add(new NoFallModule());
        modules.add(new StepModule());

        // === PLAYER модули ===
        modules.add(new AutoRespawnModule());
        modules.add(new ChestStealerModule());
        modules.add(new AntiAFKModule());
        modules.add(new FreecamModule());
        modules.add(new ScaffoldModule());

        // Инициализация всех модулей
        for (Module module : modules) {
            module.onInit();
            if (module.defaultEnabled()) {
                module.setEnabled(true);
            }
        }
    }

    public void toggleGui() {
        if (clickGui == null) return;
        if (mc.currentScreen == clickGui) {
            mc.setScreen(null);
        } else {
            mc.setScreen(clickGui);
        }
    }

    public Module getModuleByName(String name) {
        return modules.stream()
            .filter(m -> m.getName().equalsIgnoreCase(name))
            .findFirst()
            .orElse(null);
    }

    public Module getModuleByClass(Class<? extends Module> clazz) {
        return modules.stream()
            .filter(clazz::isInstance)
            .findFirst()
            .orElse(null);
    }

    public List<Module> getModules() {
        return Collections.unmodifiableList(modules);
    }

    public List<Module> getModulesByCategory(Category category) {
        return modules.stream()
            .filter(m -> m.getCategory() == category)
            .toList();
    }

    public List<Module> getEnabledModules() {
        return modules.stream()
            .filter(Module::isEnabled)
            .toList();
    }

    public List<ClientProfile> getClientProfiles() {
        return Collections.unmodifiableList(clientProfiles);
    }

    public ClientProfile getActiveProfile() {
        return activeProfile;
    }

    public void setActiveProfile(ClientProfile profile) {
        this.activeProfile = profile;
        ByAzenClient.LOGGER.info("[ByAzen] Профиль изменён на: " + profile.getName());
        // Уведомляем все модули о смене профиля
        for (Module module : modules) {
            module.onProfileChange(profile);
        }
    }

    public void switchToProfile(String profileName) {
        clientProfiles.stream()
            .filter(p -> p.getName().equalsIgnoreCase(profileName))
            .findFirst()
            .ifPresent(this::setActiveProfile);
    }

    public ClickGuiScreen getClickGui() {
        return clickGui;
    }

    public HudRenderer getHudRenderer() {
        return hudRenderer;
    }
}
