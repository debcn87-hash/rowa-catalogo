(() => {
  const header = document.querySelector(".top");
  const logo = header && header.querySelector(".brand-logo img");

  if (!header || !logo) {
    return;
  }

  const topLogo = new URL("assets/logo_2.png", document.baseURI).href;
  const scrolledLogo = new URL("assets/logo_3.svg", document.baseURI).href;

  const updateHeader = () => {
    const isScrolled = window.scrollY > 24;
    const nextLogo = isScrolled ? scrolledLogo : topLogo;

    header.classList.toggle("is-scrolled", isScrolled);

    if (nextLogo && logo.getAttribute("src") !== nextLogo) {
      logo.setAttribute("src", nextLogo);
    }
  };

  window.addEventListener("scroll", updateHeader, { passive: true });
  window.addEventListener("pageshow", updateHeader);
  updateHeader();
})();
