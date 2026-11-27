(() => {
  const contact = document.getElementById("contacto");

  if (!contact) {
    return;
  }

  const planCanjeNote = Array.from(contact.querySelectorAll("p")).find(
    paragraph => paragraph.textContent.trim().startsWith(
      "Plan Canje por Siempre ROWA:"
    )
  );

  if (planCanjeNote) {
    planCanjeNote.remove();
  }

  const socials = [
    {
      name: "Instagram",
      url: "https://www.instagram.com/bombasrowa/",
      icon: '<svg viewBox="0 0 24 24" aria-hidden="true" focusable="false"><rect x="3" y="3" width="18" height="18" rx="5"></rect><circle cx="12" cy="12" r="4"></circle><circle cx="17.5" cy="6.5" r="1" class="social-icon-fill"></circle></svg>'
    },
    {
      name: "Facebook",
      url: "https://www.facebook.com/BombasRowaArgentina",
      icon: '<svg viewBox="0 0 24 24" aria-hidden="true" focusable="false"><text x="12" y="21" text-anchor="middle">f</text></svg>'
    },
    {
      name: "YouTube",
      url: "https://www.youtube.com/user/RowaServicioTecnico",
      icon: '<svg viewBox="0 0 24 24" aria-hidden="true" focusable="false"><path d="M21.6 7.2a2.8 2.8 0 0 0-2-2C17.9 4.7 12 4.7 12 4.7s-5.9 0-7.6.5a2.8 2.8 0 0 0-2 2A29 29 0 0 0 2 12a29 29 0 0 0 .4 4.8 2.8 2.8 0 0 0 2 2c1.7.5 7.6.5 7.6.5s5.9 0 7.6-.5a2.8 2.8 0 0 0 2-2A29 29 0 0 0 22 12a29 29 0 0 0-.4-4.8ZM10 15.3V8.7l5.7 3.3-5.7 3.3Z"></path></svg>'
    }
  ];

  const nav = document.createElement("nav");
  nav.className = "footer-socials";
  nav.setAttribute("aria-label", "Redes sociales de ROWA");

  socials.forEach(({ name, url, icon }) => {
    const link = document.createElement("a");
    link.href = url;
    link.target = "_blank";
    link.rel = "noopener noreferrer";
    link.className = "footer-social-link";
    link.setAttribute("aria-label", `ROWA en ${name}`);
    link.title = name;
    link.innerHTML = icon;
    nav.append(link);
  });

  contact.append(nav);
})();
