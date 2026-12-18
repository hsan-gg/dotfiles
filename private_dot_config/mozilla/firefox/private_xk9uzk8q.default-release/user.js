// Memory savers. Firefox re-applies this file at every start, so change prefs here, not in about:config.
// Delete a line to go back to Firefox's default.

// Unload tabs idle for 10+ minutes when RAM runs low (off by default on Linux).
user_pref("browser.tabs.unloadOnLowMemory", true);
// "Low" means under 20% of RAM available.
user_pref("browser.low_commit_space_threshold_percent", 20);

// One content process per site instead of up to 4. Site isolation (Fission) stays on.
user_pref("dom.ipc.processCount.webIsolated", 1);
// No spare content process kept idle in the background.
user_pref("dom.ipc.processPrelaunch.enabled", false);
// No back/forward page cache in RAM: Back reloads the page instead.
user_pref("browser.sessionhistory.max_total_viewers", 0);

// Local AI features load models into their own inference process.
user_pref("browser.ml.enable", false);
user_pref("browser.ml.chat.enabled", false);
user_pref("browser.ml.linkPreview.enabled", false);
user_pref("browser.tabs.groups.smart.enabled", false);

// Load chrome/userChrome.css (UI tweaks).
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);
