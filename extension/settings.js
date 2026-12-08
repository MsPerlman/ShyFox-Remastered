// every knob the theme understands and the invisible character the css sniffs for in the window title
// def is what you get without the extension so the theme still works for the people who skip it

const TOGGLES = [
  { key: "pinTabs",           mark: "\u2064", def: false },
  { key: "pinTop",            mark: "\u206A", def: false },
  { key: "cleanMode",         mark: "\u180B", def: false },
  { key: "floatingSearch",    mark: "\u200B", def: true },
  { key: "compactExtensions", mark: "\u200C", def: true },
  { key: "largerContextMenu", mark: "\u200D", def: false },
  { key: "contextMenuIcons",  mark: "\u2060", def: false },
  { key: "monoToolbarIcons",  mark: "\u2061", def: false },
  { key: "monoContextIcons",  mark: "\u2062", def: false },
  { key: "accentFromIcons",   mark: "\u2063", def: false },
];

// colors must match the presets in shy variables css or someone gets a very confusing evening
const ACCENTS = [
  { key: "blue",   color: "#3584E4", mark: "\uFE08" },
  { key: "red",    color: "#FA1E4E", mark: "\u206B" },
  { key: "purple", color: "#9141AC", mark: "\u206C" },
  { key: "green",  color: "#2EC27E", mark: "\u206D" },
  { key: "orange", color: "#FF7800", mark: "\u206E" },
  { key: "pink",   color: "#E66197", mark: "\u206F" },
];

// three step sizes because the title can only carry yes or no so every step needs its own character
// the middle one is the default and costs nothing
const CHOICES = [
  { key: "tabsWidth",   options: [["narrow", "\uFE00"], ["normal", ""], ["wide", "\uFE01"]] },
  { key: "margin",      options: [["thin",   "\uFE02"], ["normal", ""], ["wide", "\uFE03"]] },
  { key: "speed",       options: [["fast",   "\uFE04"], ["normal", ""], ["slow", "\uFE05"]] },
  { key: "revealDelay", options: [["none",   "\uFE06"], ["short",  ""], ["long", "\uFE07"]] },
];

const valueOf = (s, t) => s[t.key] ?? t.def;
const choiceOf = (s, c) => s[c.key] ?? c.options.find(o => o[1] === "")[0];

// a mark only shows up when a setting moves away from its default
const preface = s =>
  TOGGLES.filter(t => valueOf(s, t) !== t.def).map(t => t.mark).join("") +
  CHOICES.map(c => c.options.find(o => o[0] === choiceOf(s, c))?.[1] ?? "").join("") +
  (ACCENTS.find(a => a.key === s.accent)?.mark ?? "");
