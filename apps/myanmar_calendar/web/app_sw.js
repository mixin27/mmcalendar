'use strict';

// Myanmar Calendar's service worker: the app keeps working offline after a
// first visit. Registered from index.html.
//
// - Pages: network first; offline, the cached app shell (the server sends
//   index.html for every route).
// - The app's code and manifests (not content-hashed): network first, the
//   cached copy offline, so a deploy shows up on the next load.
// - Other files from this site (fonts, images, CanvasKit) and Telegram's
//   script: from the cache, refreshed in the background.
// - Anything else (Firebase, other APIs): not touched.

const CACHE = 'mmcalendar-v1';
const SHELL = '/';
const PRECACHE = [
  SHELL,
  'flutter_bootstrap.js',
  'main.dart.js',
  'manifest.json',
  'icons/icon-192.png',
];
const NETWORK_FIRST = [
  /\/flutter_bootstrap\.js$/,
  /\/main\.dart\.(js|mjs|wasm)$/,
  /\/version\.json$/,
  /\/manifest\.json$/,
  /\/assets\/(AssetManifest|FontManifest|NOTICES)[^/]*$/,
];
const CACHED_HOSTS = ['telegram.org'];

self.addEventListener('install', (event) => {
  event.waitUntil(
    caches.open(CACHE).then((cache) =>
      // One missing file shouldn't stop the worker installing.
      Promise.all(PRECACHE.map((url) => cache.add(url).catch(() => {}))),
    ),
  );
  self.skipWaiting();
});

self.addEventListener('activate', (event) => {
  event.waitUntil(
    (async () => {
      for (const key of await caches.keys()) {
        if (key !== CACHE) await caches.delete(key);
      }
      await self.clients.claim();
    })(),
  );
});

async function networkFirst(request, fallbackKey) {
  const cache = await caches.open(CACHE);
  try {
    const response = await fetch(request);
    if (response.ok) await cache.put(fallbackKey || request, response.clone());
    return response;
  } catch (error) {
    const cached = await cache.match(fallbackKey || request);
    if (cached) return cached;
    throw error;
  }
}

async function cacheFirst(event) {
  const cache = await caches.open(CACHE);
  const cached = await cache.match(event.request);
  const refresh = fetch(event.request)
    .then((response) => {
      if (response.ok || response.type === 'opaque') {
        return cache.put(event.request, response.clone()).then(() => response);
      }
      return response;
    })
    .catch(() => cached);
  if (cached) {
    event.waitUntil(refresh);
    return cached;
  }
  return refresh;
}

self.addEventListener('fetch', (event) => {
  const request = event.request;
  if (request.method !== 'GET') return;
  const url = new URL(request.url);
  const sameSite = url.origin === self.location.origin;

  if (request.mode === 'navigate') {
    event.respondWith(networkFirst(request, SHELL));
  } else if (sameSite && NETWORK_FIRST.some((re) => re.test(url.pathname))) {
    // Kept under the path alone: package_info_plus adds a new
    // ?cachebuster= to version.json each time, which would never match.
    event.respondWith(networkFirst(request, url.pathname));
  } else if (sameSite || CACHED_HOSTS.includes(url.hostname)) {
    event.respondWith(cacheFirst(event));
  }
});

// From index.html: files the page loaded before this worker controlled
// it (a first visit), to cache them too.
self.addEventListener('message', (event) => {
  const data = event.data;
  if (!data || data.type !== 'cache' || !Array.isArray(data.urls)) return;
  event.waitUntil(
    (async () => {
      const cache = await caches.open(CACHE);
      for (const href of data.urls) {
        let url;
        try {
          url = new URL(href);
        } catch (e) {
          continue;
        }
        const sameSite = url.origin === self.location.origin;
        if (!sameSite && !CACHED_HOSTS.includes(url.hostname)) continue;
        // The same key the fetch handler uses.
        const key =
          sameSite && NETWORK_FIRST.some((re) => re.test(url.pathname))
            ? url.pathname
            : href;
        if (await cache.match(key)) continue;
        try {
          // Not cache.add: it refuses Telegram's opaque (no-cors) answer.
          const request = new Request(href, { mode: sameSite ? 'same-origin' : 'no-cors' });
          const response = await fetch(request);
          if (response.ok || response.type === 'opaque') {
            await cache.put(key, response);
          }
        } catch (e) {
          // Gone or refused: it'll be cached when next fetched.
        }
      }
    })(),
  );
});
