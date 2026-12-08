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

// panel switches reachable without opening the popup
// shortcuts for keyboard people and right click entries for everyone else
const SWITCHES = [
  { key: "cleanMode", command: "toggle-clean-mode", contexts: ["action"] },
  { key: "pinTabs",   command: "toggle-pin-tabs",   contexts: ["action", "tab"] },
  { key: "pinTop",    command: "toggle-pin-top",    contexts: ["action"] },
];

const flip = async key => {
  const s = await browser.storage.local.get(key);
  browser.storage.local.set({ [key]: !s[key] });
};

browser.commands.onCommand.addListener(command => {
  const sw = SWITCHES.find(x => x.command === command);
  if (sw) flip(sw.key);
});

browser.menus.onClicked.addListener(info => {
  if (SWITCHES.some(x => x.key === info.menuItemId)) flip(info.menuItemId);
});

// menus get rebuilt on every start because remembering them is apparently too much to ask
async function buildMenus() {
  const s = await browser.storage.local.get();
  await browser.menus.removeAll();
  for (const sw of SWITCHES) {
    browser.menus.create({
      id: sw.key,
      type: "checkbox",
      title: browser.i18n.getMessage(sw.key),
      contexts: sw.contexts,
      checked: !!s[sw.key],
    });
  }
}

async function syncMenus() {
  const s = await browser.storage.local.get();
  for (const sw of SWITCHES) browser.menus.update(sw.key, { checked: !!s[sw.key] });
}

browser.runtime.onStartup.addListener(() => { apply(); buildMenus(); });
browser.runtime.onInstalled.addListener(() => { apply(); buildMenus(); });
browser.windows.onCreated.addListener(apply);
browser.storage.onChanged.addListener(() => { apply(); syncMenus(); });
