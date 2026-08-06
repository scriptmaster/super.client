export function uiCard(title, body, { footer = "" } = {}) {
  return `
    <article class="card">
      <div class="card-body">
        <h3 class="card-title">${title}</h3>
        <p class="sc-muted">${body}</p>
        ${footer}
      </div>
    </article>
  `;
}
