

self.addEventListener('install', function(event) {
  console.log('[Service Worker] Installing Service Worker ...', event);
});
self.addEventListener('activate', function(event) {
  console.log('[Service Worker] Activating Service Worker ...', event);
});
self.addEventListener('fetch', function(event) {
  console.log('[Service Worker] Fetching something ...', event);
});

self.addEventListener("install", (e) => {
  console.log("[Service Worker] Install");
});

const cacheName = "book-pwa";
const appShellFiles = [
  "book-pwa/static/main.js",
  "book-pwa/static/sw.js",
  "book-pwa/static/app.js",
  "book-pwa/static/az.css",
  "book-pwa/static/styles.css",
  "book-pwa/static/top5.css",
  "book-pwa/static/selectedpicks.css",
  "book-pwa/static/favicon.png",
  "book-pwa/static/images/ZORRO.jpg",
  "book-pwa/static/images/YIFY.jpg",
  "book-pwa/static/images/X.jpg",
  "book-pwa/static/images/WTWTA.jpg",
  "book-pwa/static/images/wood.svg",
  "book-pwa/static/images/VFV.jpg",
  "book-pwa/static/images/UGLIES.jpg",
  "book-pwa/static/images/TLOTR.jpg",
  "book-pwa/static/images/odyssey.jpg",
  "book-pwa/static/images/logo.png",
  "book-pwa/static/images/HPATSS.jpg",
  "book-pwa/static/images/grad.svg",
  "book-pwa/static/images/DQ.jpg",
  "book-pwa/static/images/bosas.jpg",
  "book-pwa/static/images/ATOTC.jpg",
  "book-pwa/static/images/AIW.jpg",
  "book-pwa/templates/index.html",
  "book-pwa/templates/genre.html",
  "book-pwa/templates/az.html",
  "book-pwa/templates/top5.html",
  "book-pwa/templates/blurb.html",
  "book-pwa/templates/genreblurb.html",
  "book-pwa/server.py",
  "book-pwa/templates/selectedpicks.html",
  "book-pwa/templates/blurbs/AIW.html",
  "book-pwa/templates/blurbs/ATOTCC.html",
  "book-pwa/templates/blurbs/DQ.html",
  "book-pwa/templates/blurbs/HPATSS.html",
  "book-pwa/templates/blurbs/TLOTR.html",
  "book-pwa/templates/blurbs/Selectedpicksblurb/IT.html",
  "book-pwa/templates/blurbs/Selectedpicksblurb/iliad.html",
  "book-pwa/templates/blurbs/Selectedpicksblurb/odyssey.html",

]

self.addEventListener("install", event => {
    event.waitUntil(
      caches.open(pwa).then(cache => {
        return cache.addAll(urlsToCache);
      })
    )
})

self.addEventListener("fetch", event => {
  event.respondWith(
    caches.match(event.request).then(response => {
      return response || fetch(event.request);
    })
  );
});

