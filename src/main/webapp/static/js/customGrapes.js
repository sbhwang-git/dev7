setTimeout(() => {
  const grapjsImages = document.querySelectorAll('[data-gjs-type="image"]');
  [...grapjsImages].map((image) => {
    if (image.getAttribute('href')) {
      image.style.cursor = 'pointer';
      image.addEventListener('click', () => {
        window.open(image.getAttribute('href'), image.getAttribute('target') || '_parent');
      });
    }
  })
}, 0);