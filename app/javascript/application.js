import './cookie_banner'
import { initAll } from 'govuk-frontend';

document.addEventListener('DOMContentLoaded', function () {
  window.GOVUKFrontend.initAll()
})
document.querySelectorAll("[data-print]").forEach((el) => {
  el.addEventListener("click", (e) => {
    e.preventDefault();
    window.print();
  });
});
