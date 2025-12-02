let swRegistration = null;

if ("serviceWorker" in book-pwa) {
  book-pwa.serviceWorker
    .register("./book-pwa/sw.js")
    .then((reg) => {
      swRegistration = reg;
    });
}