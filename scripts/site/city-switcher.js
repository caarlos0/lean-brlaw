(() => {
  if (
    typeof document === "undefined" ||
    typeof document.querySelector !== "function"
  ) {
    return;
  }
  const switcher = document.querySelector(".city-switcher");
  const nav = document.querySelector(".nav-pill");
  const navToggle =
    nav && typeof nav.querySelector === "function"
      ? nav.querySelector(".nav-toggle")
      : document.querySelector(".nav-toggle");
  const navLinks =
    nav && typeof nav.querySelector === "function"
      ? nav.querySelector(".nav-links")
      : document.querySelector(".nav-links");
  const hasNavMenu = !!(nav && navToggle && navLinks);
  if (!switcher && !hasNavMenu) return;

  const summary =
    switcher && typeof switcher.querySelector === "function"
      ? switcher.querySelector("summary")
      : null;

  function containsNode(container, node) {
    return !!(
      container &&
      node &&
      typeof container.contains === "function" &&
      container.contains(node)
    );
  }

  function isInsideSwitcher(node) {
    return containsNode(switcher, node);
  }

  function isInsideNavMenu(node) {
    return containsNode(navToggle, node) || containsNode(navLinks, node);
  }

  function findNavLink(node) {
    if (!node || !containsNode(navLinks, node)) return null;
    if (typeof node.closest === "function") {
      const link = node.closest("a[href]");
      return link && containsNode(navLinks, link) ? link : null;
    }
    let cur = node;
    while (cur && cur !== navLinks) {
      if (String(cur.tagName || "").toUpperCase() === "A") return cur;
      cur = cur.parentNode || cur.parent || null;
    }
    return null;
  }

  function isDialogOpen() {
    if (typeof document.querySelector === "function") {
      const openDialog = document.querySelector("dialog[open]");
      if (openDialog && openDialog.open !== false) return true;
    }
    if (typeof document.getElementById === "function") {
      const modal = document.getElementById("law-modal");
      if (modal && modal.open) return true;
    }
    return false;
  }

  let navOpen = false;
  function setNavOpen(open) {
    if (!hasNavMenu) return;
    navOpen = !!open;
    if (nav.classList) {
      if (navOpen && typeof nav.classList.add === "function") {
        nav.classList.add("nav-open");
      } else if (!navOpen && typeof nav.classList.remove === "function") {
        nav.classList.remove("nav-open");
      }
    }
    if (typeof navToggle.setAttribute === "function") {
      navToggle.setAttribute("aria-expanded", navOpen ? "true" : "false");
    }
  }

  if (hasNavMenu) {
    if (nav.classList && typeof nav.classList.add === "function") {
      nav.classList.add("nav-ready");
    }
    setNavOpen(false);

    if (typeof navToggle.addEventListener === "function") {
      navToggle.addEventListener("click", () => {
        const next = !navOpen;
        if (next && switcher && switcher.open) {
          switcher.open = false;
        }
        setNavOpen(next);
      });
    }

    if (typeof navLinks.addEventListener === "function") {
      navLinks.addEventListener("click", (e) => {
        if (!navOpen) return;
        if (findNavLink(e && e.target)) {
          setNavOpen(false);
        }
      });
    }

    if (typeof nav.addEventListener === "function") {
      nav.addEventListener("focusout", (e) => {
        if (!navOpen) return;
        const nextTarget = e ? e.relatedTarget : null;
        if (nextTarget && !isInsideNavMenu(nextTarget)) {
          setNavOpen(false);
        }
      });
    }

    if (
      typeof window !== "undefined" &&
      typeof window.matchMedia === "function"
    ) {
      const desktopMq = window.matchMedia("(min-width: 641px)");
      if (desktopMq && typeof desktopMq.addEventListener === "function") {
        desktopMq.addEventListener("change", (e) => {
          if (e && e.matches && navOpen) {
            setNavOpen(false);
          }
        });
      }
    }
  }

  if (switcher && typeof switcher.addEventListener === "function") {
    switcher.addEventListener("toggle", () => {
      if (switcher.open && navOpen) {
        setNavOpen(false);
      }
    });

    switcher.addEventListener("focusout", (e) => {
      if (!switcher.open) return;
      const nextTarget = e ? e.relatedTarget : null;
      if (nextTarget && !isInsideSwitcher(nextTarget)) {
        switcher.open = false;
      }
    });
  }

  if (typeof document.addEventListener === "function") {
    document.addEventListener("click", (e) => {
      const target = e ? e.target : null;
      if (switcher && switcher.open && !isInsideSwitcher(target)) {
        switcher.open = false;
      }
      if (navOpen && !isInsideNavMenu(target)) {
        setNavOpen(false);
      }
    });

    document.addEventListener("keydown", (e) => {
      if (!e || e.key !== "Escape" || e.defaultPrevented) return;
      if (isDialogOpen()) return;
      if (switcher && switcher.open) {
        switcher.open = false;
        if (typeof e.preventDefault === "function") e.preventDefault();
        if (summary && typeof summary.focus === "function") {
          summary.focus();
        }
        return;
      }
      if (navOpen) {
        setNavOpen(false);
        if (typeof e.preventDefault === "function") e.preventDefault();
        if (typeof navToggle.focus === "function") {
          navToggle.focus();
        }
      }
    });
  }
})();
