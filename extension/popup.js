// builds the little settings panel from the lists in settings js so nobody has to keep two copies in sync

const msg = key => browser.i18n.getMessage(key);

(async () => {
  const s = await browser.storage.local.get();

  for (const el of document.querySelectorAll("[data-i18n]")) el.textContent = msg(el.dataset.i18n);
  document.title = msg("name");

  // the checkboxes wear the chosen accent too because consistency is the last thing we have
  const paint = key => document.documentElement.style.setProperty("--accent", ACCENTS.find(a => a.key === key).color);
  paint(s.accent ?? "blue");

  // accent swatches
  const accents = document.getElementById("accents");
  for (const a of ACCENTS) {
    const b = document.createElement("button");
    b.className = "swatch";
    b.style.background = a.color;
    b.title = msg("accent_" + a.key);
    b.setAttribute("role", "radio");
    b.setAttribute("aria-label", b.title);
    b.setAttribute("aria-checked", (s.accent ?? "blue") === a.key);
    b.onclick = () => {
      browser.storage.local.set({ accent: a.key });
      paint(a.key);
      for (const x of accents.children) x.setAttribute("aria-checked", x === b);
    };
    accents.append(b);
  }

  // checkboxes
  for (const group of document.querySelectorAll(".group")) {
    for (const key of group.dataset.keys.split(" ")) {
      const t = TOGGLES.find(x => x.key === key);
      const label = document.createElement("label");
      const box = document.createElement("input");
      box.type = "checkbox";
      box.checked = valueOf(s, t);
      box.onchange = () => browser.storage.local.set({ [key]: box.checked });
      label.append(box, msg(key));
      group.append(label);
    }
  }
})();
