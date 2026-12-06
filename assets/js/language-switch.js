const languageLinks = document.querySelectorAll('.language-switch a');

function updateLanguageLinks() {
  for (const link of languageLinks) {
    const destination = new URL(link.href);
    destination.hash = window.location.hash;
    link.href = destination.href;
  }
}

updateLanguageLinks();
window.addEventListener('hashchange', updateLanguageLinks);
