import { uiBadge } from "../components/ui/badge.js";
import { uiButton } from "../components/ui/button.js";
import { uiCard } from "../components/ui/card.js";

const screens = {
  splash: document.getElementById("screen-splash"),
  menu: document.getElementById("screen-menu"),
};

const progressBar = document.getElementById("splash-progress");
const menuMount = document.getElementById("menu-mount");
const installButton = document.getElementById("install-button");

let deferredPrompt = null;

function showScreen(name) {
  Object.entries(screens).forEach(([key, element]) => {
    element.classList.toggle("active", key === name);
  });
}

function renderMenu() {
  menuMount.innerHTML = uiCard(
    "Sheriff.SuperClient",
    "EmeraldCSS + Sheriff HTTP PWA shell. Menus, splash, and video surfaces mirror the native SDL client.",
    {
      footer: `
        <div class="row" style="margin-top:1rem;gap:.5rem;align-items:center;">
          ${uiBadge("PWA", { tone: "primary" })}
          ${uiBadge("Installable", { tone: "muted" })}
          ${uiButton("Open API", { variant: "secondary", attrs: 'id="open-api"' })}
        </div>
      `,
    }
  );

  Sheriff.one("#open-api", menuMount).onclick = () => {
    window.open("https://github.com/scriptmaster/super.client", "_blank", "noopener");
  };
}

function runSplash() {
  let elapsed = 0;
  const timer = setInterval(() => {
    elapsed += 100;
    const pct = Math.min(100, (elapsed / 2500) * 100);
    progressBar.style.width = `${pct}%`;
    if (elapsed >= 2500) {
      clearInterval(timer);
      showScreen("menu");
    }
  }, 100);
}

window.addEventListener("beforeinstallprompt", (event) => {
  event.preventDefault();
  deferredPrompt = event;
  installButton.hidden = false;
});

installButton.addEventListener("click", async () => {
  if (!deferredPrompt) return;
  deferredPrompt.prompt();
  await deferredPrompt.userChoice;
  deferredPrompt = null;
  installButton.hidden = true;
});

if ("serviceWorker" in navigator) {
  navigator.serviceWorker.register("./sw.js");
}

renderMenu();
runSplash();

document.addEventListener("keydown", (event) => {
  if (event.key === "Escape") showScreen("splash");
  if (event.key === "Enter" && screens.splash.classList.contains("active")) showScreen("menu");
});
