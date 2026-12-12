(() => {
  if (
    typeof document === "undefined" ||
    typeof document.querySelector !== "function"
  ) {
    return;
  }
  const switcher = document.querySelector(".city-switcher");
  if (!switcher) return;
  const summary =
    typeof switcher.querySelector === "function"
      ? switcher.querySelector("summary")
      : null;

  function isInside(node) {
    return !!(
      node &&
      typeof switcher.contains === "function" &&
      switcher.contains(node)
    );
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

  if (typeof switcher.addEventListener === "function") {
    switcher.addEventListener("focusout", (e) => {
      if (!switcher.open) return;
      const nextTarget = e ? e.relatedTarget : null;
      if (nextTarget && !isInside(nextTarget)) {
        switcher.open = false;
      }
    });
  }

  if (typeof document.addEventListener === "function") {
    document.addEventListener("click", (e) => {
      if (switcher.open && !isInside(e && e.target)) {
        switcher.open = false;
      }
    });

    document.addEventListener("keydown", (e) => {
      if (!e || e.key !== "Escape" || e.defaultPrevented) return;
      if (!switcher.open || isDialogOpen()) return;
      switcher.open = false;
      if (typeof e.preventDefault === "function") e.preventDefault();
      if (summary && typeof summary.focus === "function") {
        summary.focus();
      }
    });
  }
})();
