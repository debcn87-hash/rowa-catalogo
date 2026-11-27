(() => {
  const answers = {
    installation: {
      title: "Instalación y garantías",
      text: "Para instalar tu equipo, consultá el manual del modelo y recurrí a personal idóneo. Las condiciones de garantía dependen del equipo y de su documentación. El Servicio Técnico Oficial puede orientarte.",
      link: {
        href: "https://service.bombasrowa.com/",
        label: "Contactar al Servicio Técnico Oficial"
      }
    },
    service: {
      title: "Servicio técnico",
      text: "Para asistencia técnica oficial, comunicate con ROWA al 0810-362-7692.",
      link: {
        href: "https://service.bombasrowa.com/",
        label: "Ir al Servicio Técnico Oficial"
      }
    },
    training: {
      title: "Capacitación",
      text: "Consultá disponibilidad, fechas y contenidos de capacitación para profesionales e instaladores.",
      link: {
        href: "mailto:atencionprofesionales@rowa.com.ar",
        label: "Consultar por correo"
      }
    },
    location: {
      title: "Ubicación y horario",
      text: "La dirección y los horarios de atención no están informados en este catálogo. Consultá antes de acercarte al (011) 4717-1405.",
      link: {
        href: "tel:+541147171405",
        label: "Llamar a ROWA"
      }
    },
    advice: {
      title: "Asesoramiento",
      text: "Contanos qué necesitás resolver y, si ya lo tenés, indicá el modelo del equipo para recibir orientación.",
      link: {
        href: "https://wa.me/5491149459471",
        label: "Escribir por WhatsApp"
      }
    }
  };

  const widget = document.createElement("div");
  widget.className = "rowa-chat";
  widget.innerHTML = `
    <section class="rowa-chat-panel" id="rowaChatPanel" role="dialog"
      aria-label="Consultas ROWA" aria-hidden="true" hidden>
      <header class="rowa-chat-header">
        <div>
          <strong>Consultas ROWA</strong>
          <span>Elegí un tema para ver información</span>
        </div>
        <button class="rowa-chat-close" type="button" aria-label="Cerrar chat">×</button>
      </header>
      <div class="rowa-chat-content">
        <p class="rowa-chat-welcome">¿En qué podemos ayudarte?</p>
        <div class="rowa-chat-options" aria-label="Temas de consulta">
          <button type="button" data-chat-topic="installation">Instalación y garantías</button>
          <button type="button" data-chat-topic="service">Servicio técnico</button>
          <button type="button" data-chat-topic="training">Capacitación</button>
          <button type="button" data-chat-topic="location">Ubicación y horario</button>
          <button type="button" data-chat-topic="advice">Asesoramiento</button>
        </div>
        <article class="rowa-chat-answer" aria-live="polite" hidden>
          <h2></h2>
          <p></p>
          <a></a>
        </article>
      </div>
    </section>
    <button class="rowa-chat-toggle" type="button" aria-label="Abrir chat de consultas"
      aria-controls="rowaChatPanel" aria-expanded="false" title="Consultas ROWA">
      <img class="rowa-chat-image" src="assets/Robot%20asistente%20en%20burbuja%20roja%20y%20negra.png" alt="">
      <span class="rowa-chat-prompt" aria-hidden="true">
        ¿En qué podemos ayudarte?
        <span class="rowa-chat-prompt-dots"><i></i><i></i><i></i></span>
      </span>
      <svg class="rowa-chat-fallback" viewBox="0 0 24 24" aria-hidden="true" hidden>
        <path d="M12 3C6.48 3 2 6.94 2 11.8c0 2.06.82 3.95 2.2 5.38L3.4 21l4.08-1.42c1.35.65 2.89 1.02 4.52 1.02 5.52 0 10-3.94 10-8.8S17.52 3 12 3Zm-4.5 9.8a1.2 1.2 0 1 1 0-2.4 1.2 1.2 0 0 1 0 2.4Zm4.5 0a1.2 1.2 0 1 1 0-2.4 1.2 1.2 0 0 1 0 2.4Zm4.5 0a1.2 1.2 0 1 1 0-2.4 1.2 1.2 0 0 1 0 2.4Z"/>
      </svg>
    </button>
  `;
  document.body.append(widget);

  const compareBar = document.getElementById("compareBar");

  if (compareBar) {
    const updateChatVisibility = () => {
      widget.classList.toggle(
        "comparebar-visible",
        compareBar.classList.contains("show")
      );
    };

    new MutationObserver(updateChatVisibility).observe(compareBar, {
      attributes: true,
      attributeFilter: ["class"]
    });
    updateChatVisibility();
  }

  const panel = widget.querySelector(".rowa-chat-panel");
  const toggle = widget.querySelector(".rowa-chat-toggle");
  const close = widget.querySelector(".rowa-chat-close");
  const answer = widget.querySelector(".rowa-chat-answer");
  const chatIcon = widget.querySelector(".rowa-chat-image");

  chatIcon.addEventListener("error", () => {
    chatIcon.hidden = true;
    toggle.classList.add("rowa-chat-fallback-active");
    widget.querySelector(".rowa-chat-fallback").hidden = false;
  }, { once: true });

  function setOpen(open) {
    panel.hidden = !open;
    panel.setAttribute("aria-hidden", String(!open));
    toggle.setAttribute("aria-expanded", String(open));
    toggle.setAttribute(
      "aria-label",
      open ? "Cerrar chat de consultas" : "Abrir chat de consultas"
    );

    if (open) {
      widget.querySelector("[data-chat-topic]").focus();
    } else {
      toggle.focus();
    }
  }

  toggle.addEventListener("click", () => {
    widget.classList.add("rowa-chat-prompt-dismissed");
    setOpen(panel.hidden);
  });
  close.addEventListener("click", () => setOpen(false));

  widget.querySelectorAll("[data-chat-topic]").forEach(button => {
    button.addEventListener("click", () => {
      const item = answers[button.dataset.chatTopic];
      answer.querySelector("h2").textContent = item.title;
      answer.querySelector("p").textContent = item.text;

      const link = answer.querySelector("a");
      link.href = item.link.href;
      link.textContent = item.link.label;
      link.target = item.link.href.startsWith("https://") ? "_blank" : "";
      link.rel = link.target ? "noopener noreferrer" : "";
      answer.hidden = false;
    });
  });

  document.addEventListener("keydown", event => {
    if (event.key === "Escape" && !panel.hidden) {
      setOpen(false);
    }
  });
})();
