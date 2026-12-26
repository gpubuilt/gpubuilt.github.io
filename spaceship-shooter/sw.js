/* GPUBuilt Spaceship Shooter — offline service worker (cache-first + runtime cache) */
const CACHE = 'gp-spaceship-shooter-v1';
const SHELL = ['./', './index.html', './icon-192.png', './icon-512.png'];

self.addEventListener('install', (e) => {
  e.waitUntil(
    caches.open(CACHE).then((c) => c.addAll(SHELL)).then(() => self.skipWaiting())
  );
});

self.addEventListener('activate', (e) => {
  e.waitUntil(
    caches.keys()
      .then((keys) => Promise.all(keys.filter((k) => k !== CACHE).map((k) => caches.delete(k))))
      .then(() => self.clients.claim())
  );
});

self.addEventListener('fetch', (e) => {
  const req = e.request;
  if (req.method !== 'GET') return;
  e.respondWith(
    caches.match(req).then((cached) => {
      if (cached) return cached;
      return fetch(req)
        .then((response) => {
          try {
            if (response.ok && new URL(req.url).origin === self.location.origin) {
              const copy = response.clone();
              e.waitUntil(caches.open(CACHE).then((c) => c.put(req, copy)));
            }
          } catch (_) { /* ignore */ }
          return response;
        })
        .catch(() => {
          if (req.mode === 'navigate') return caches.match('./index.html');
        });
    })
  );
});