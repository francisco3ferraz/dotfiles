// Noir — applied at every Firefox start (overrides about:config for these prefs).

// Load userChrome.css / userContent.css
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);

// Built-in dark theme as the base, so anything userChrome doesn't cover is still dark
user_pref("extensions.activeThemeID", "firefox-compact-dark@mozilla.org");
user_pref("browser.theme.toolbar-theme", 0);
user_pref("browser.theme.content-theme", 0);
user_pref("ui.systemUsesDarkTheme", 1);

// Ask websites for their dark version, and use black for pages with no background
user_pref("layout.css.prefers-color-scheme.content-override", 0);
user_pref("browser.display.background_color.dark", "#000000");

// Compact toolbars, to match the rest of the desktop
user_pref("browser.compactmode.show", true);
user_pref("browser.uidensity", 1);
