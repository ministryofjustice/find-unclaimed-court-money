import './cookie_banner'
import { initAll } from 'govuk-frontend'q

document.addEventListener("turbo:load", () => {
  initAll()
})

document.addEventListener("turbo:render", () => {
  initAll()
})
document.querySelectorAll("[data-print]").forEach((el) => {
  el.addEventListener("click", (e) => {
    e.preventDefault();
    window.print();
  });
});
