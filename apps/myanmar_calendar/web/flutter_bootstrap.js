{{flutter_js}}
{{flutter_build_config}}

// No serviceWorkerSettings: this Flutter version's service worker only
// unregisters itself, so the app registers its own (app_sw.js, from
// index.html). CanvasKit comes from the app's own server so the app also
// starts offline.
_flutter.loader.load({
  config: {
    canvasKitBaseUrl: "canvaskit/",
  },
});
