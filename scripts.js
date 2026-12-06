document.addEventListener("DOMContentLoaded", () => {
  const toggle = document.querySelector(".menu-toggle");
  const nav = document.querySelector("nav");

  if (toggle && nav) {
    const closeMenu = () => {
      nav.classList.remove("active");
      toggle.setAttribute("aria-expanded", "false");
      toggle.setAttribute("aria-label", "Open navigation menu");
      toggle.textContent = "☰";
    };

    toggle.addEventListener("click", () => {
      const isOpen = nav.classList.toggle("active");
      toggle.setAttribute("aria-expanded", String(isOpen));
      toggle.setAttribute("aria-label", isOpen ? "Close navigation menu" : "Open navigation menu");
      toggle.textContent = isOpen ? "×" : "☰";
    });

    nav.querySelectorAll("a").forEach(link => {
      if (link.pathname === window.location.pathname ||
          (link.pathname.endsWith("index.html") && window.location.pathname.endsWith("/"))) {
        link.setAttribute("aria-current", "page");
      }
      link.addEventListener("click", closeMenu);
    });

    document.addEventListener("keydown", event => {
      if (event.key === "Escape") closeMenu();
    });
  }

  document.querySelectorAll(".menu-item").forEach(item => {
    item.addEventListener("click", event => {
      const submenu = item.querySelector(".submenu");
      if (!submenu) return;
      event.preventDefault();
      const expanded = item.getAttribute("aria-expanded") === "true";
      item.setAttribute("aria-expanded", String(!expanded));
      submenu.style.display = expanded ? "none" : "block";
    });
  });
});