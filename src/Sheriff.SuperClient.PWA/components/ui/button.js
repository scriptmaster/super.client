export function uiButton(label, { variant = "primary", attrs = "" } = {}) {
  const className = variant === "secondary" ? "btn btn-secondary" : "btn btn-primary";
  return `<button type="button" class="${className}" ${attrs}>${label}</button>`;
}
