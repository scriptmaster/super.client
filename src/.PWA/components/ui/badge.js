export function uiBadge(label, { tone = "primary" } = {}) {
  const className = tone === "muted" ? "badge badge-secondary" : "badge badge-primary";
  return `<span class="${className}">${label}</span>`;
}
