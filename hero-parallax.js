(() => {
  const hero = document.querySelector(".hero-video-banner");
  const video = hero && hero.querySelector(".hero-video");
  const reduceMotion = window.matchMedia &&
    window.matchMedia("(prefers-reduced-motion: reduce)").matches;

  if (!hero || !video || reduceMotion) {
    return;
  }

  let frameRequested = false;

  const updateParallax = () => {
    const distance = Math.max(0, window.scrollY - hero.offsetTop);
    const offset = Math.min(distance * 0.14, 24);

    video.style.transform = `translate3d(0, ${offset}px, 0) scale(1.12)`;
    frameRequested = false;
  };

  const requestParallaxUpdate = () => {
    if (frameRequested) {
      return;
    }

    frameRequested = true;
    window.requestAnimationFrame(updateParallax);
  };

  window.addEventListener("scroll", requestParallaxUpdate, { passive: true });
  window.addEventListener("resize", requestParallaxUpdate);
  window.addEventListener("pageshow", requestParallaxUpdate);
  requestParallaxUpdate();
})();
