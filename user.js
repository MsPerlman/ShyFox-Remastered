// ShyFox Remastered
// drop this next to the chrome folder in your profile folder and restart firefox like it is 2005

// lets firefox read userChrome and userContent because apparently that needs permission
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);

// native vertical tabs in the new sidebar since sidebery is not invited anymore
user_pref("sidebar.revamp", true);
user_pref("sidebar.verticalTabs", true);
user_pref("sidebar.visibility", "always-show");

// lets the svg icons take the theme colors instead of looking lost
user_pref("svg.context-properties.content.enabled", true);

// calculator and unit converter in the address bar for the math you refuse to do in your head
user_pref("browser.urlbar.suggest.calculator", true);
user_pref("browser.urlbar.unitConversion.enabled", true);

// trims the url because nobody reads https anyway
user_pref("browser.urlbar.trimHttps", true);
user_pref("browser.urlbar.trimURLs", true);
