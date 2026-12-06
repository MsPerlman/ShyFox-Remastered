// stamps the invisible markers on every window title since css cannot read anything else
// the title shows nothing because the characters are invisible and so is my enthusiasm

// set while a tab context menu is open so the tabs panel does not run away mid click
// firefox gives css no way to see an open menu so here we are babysitting it
let tabMenuOpen = false;

async function apply() {
  const titlePreface = preface(await browser.storage.local.get()) + (tabMenuOpen ? "\u180E" : "");
  for (const w of await browser.windows.getAll()) {
    browser.windows.update(w.id, { titlePreface });
  }
}

browser.menus.onShown.addListener(info => {
  if (!info.contexts.includes("tab")) return;
  tabMenuOpen = true;
  apply();
});

browser.menus.onHidden.addListener(() => {
  if (!tabMenuOpen) return;
  tabMenuOpen = false;
  apply();
});

// keyboard shortcut for clean mode because opening a popup to hide everything defeats the point
browser.commands.onCommand.addListener(async command => {
  if (command !== "toggle-clean-mode") return;
  const { cleanMode = false } = await browser.storage.local.get("cleanMode");
  browser.storage.local.set({ cleanMode: !cleanMode });
});

browser.runtime.onStartup.addListener(apply);
browser.runtime.onInstalled.addListener(apply);
browser.windows.onCreated.addListener(apply);
browser.storage.onChanged.addListener(apply);
