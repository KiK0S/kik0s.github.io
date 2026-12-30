document.addEventListener("DOMContentLoaded", function() {
  const buttons = document.querySelectorAll('.lang-picker button');
  buttons.forEach(function(button) {
    const content = document.querySelector('.content-' + button.dataset.lang);
    if (!content) {
      button.remove();
      return;
    }
    button.addEventListener('click', function() {
      buttons.forEach(b => b.classList.toggle('active', b === button));
      document.querySelectorAll('.content-ru, .content-en, .content-fr')
        .forEach(c => c.classList.toggle('active', c.classList.contains('content-' + button.dataset.lang)));
      if (window.instgrm && window.instgrm.Embeds) {
        window.instgrm.Embeds.process();
      }
    });
  });
});
