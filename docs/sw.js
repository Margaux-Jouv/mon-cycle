// Service worker : réseau d'abord, copie hors ligne en secours.
// Ne met en cache que les fichiers de l'application (jamais vos données).
const CACHE = 'mon-cycle-v1';
const HOSTS = [location.host, 'cdn.jsdelivr.net', 'fonts.googleapis.com', 'fonts.gstatic.com'];
self.addEventListener('install', e => { self.skipWaiting(); });
self.addEventListener('activate', e => {
  e.waitUntil(caches.keys().then(ks => Promise.all(ks.filter(k => k !== CACHE).map(k => caches.delete(k)))).then(() => self.clients.claim()));
});
self.addEventListener('fetch', e => {
  const r = e.request;
  if (r.method !== 'GET' || !HOSTS.includes(new URL(r.url).host)) return;
  e.respondWith(
    fetch(r, { cache: 'no-cache' })
      .then(res => { if (res.ok || res.type === 'opaque') { const c = res.clone(); caches.open(CACHE).then(k => k.put(r, c)); } return res; })
      .catch(() => caches.match(r).then(m => m || caches.match('./')))
  );
});
