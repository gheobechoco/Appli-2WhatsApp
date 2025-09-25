'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"flutter.js": "888483df48293866f9f41d3d9274a779",
"icons/Icon-512.png": "96e752610906ba2a93c65f8abe1645f1",
"icons/Icon-maskable-512.png": "301a7604d45b3e739efc881eb04896ea",
"icons/Icon-192.png": "ac9a721a12bbc803b44f645561ecb1e1",
"icons/Icon-maskable-192.png": "c457ef57daa1d16f64b27b786ec2ea3c",
"manifest.json": "9d6dbe6751d918299e40ef2a17209e9f",
"index.html": "0eb022f052db9885b660bb35794f3b9c",
"/": "0eb022f052db9885b660bb35794f3b9c",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"assets/AssetManifest.bin.json": "fc9143039f713fe9a28b01682ebe6707",
"assets/assets/images/bebou_gheo.webp": "0898095529d55658ee43de79e3cf2816",
"assets/assets/images/ESN.webp": "94f1508460bc697c6b8e0d644e7ebfae",
"assets/assets/images/kryshnna.webp": "a57db69fe6e8ae8aa48934c45ee2fd90",
"assets/assets/images/dorisca.webp": "6defcf3e3c318c2c45338f34ac4a76c0",
"assets/assets/images/jeremie.webp": "9d9c582d1a6ec10c8c6618c3176bc536",
"assets/assets/images/meme.webp": "01bd5aeea06cc8c989c8c89ace5e0de5",
"assets/assets/images/innivha.webp": "114ab8587326063f1887b444c398908c",
"assets/assets/images/linked_devices_illustration.webp": "1db5d46236516bdc67afbca0539ddcee",
"assets/assets/images/christa.webp": "b6d764b468d182643a866e0d8b42c1ea",
"assets/assets/images/gheo-raps2.webp": "b02f3db55b006c041def3c9817777ac8",
"assets/assets/images/gheodalia5.webp": "10f1bd2a57c978afa09576c379885de7",
"assets/assets/images/leonce.webp": "f5751594b670d5b8ca20918359ffc65a",
"assets/assets/images/berlycia.webp": "609fb003e44095f2c45119db8b214989",
"assets/assets/images/smeb.webp": "ebfbfb84ee9e146c866f445359f703f0",
"assets/assets/images/michel.webp": "395b0cf22fc7b06a03194874ecbb924c",
"assets/assets/images/gheo-leo.webp": "e300be43db7ad39f0fa7b111a5d13c0c",
"assets/assets/images/maman.webp": "91240f541817c9fd0597a85af558f158",
"assets/assets/images/raps.webp": "15197e75e0201148fe936b345758fc42",
"assets/assets/images/Tle-b1%2520girls.webp": "ed9065c44fbe7e2a0f12305ce58d6ac1",
"assets/assets/images/gheo-raps.webp": "5cf37bccd724f930a3a318ea1b3ee710",
"assets/assets/images/Sarha.webp": "7cb655deff99f10fe3b4d4715593569f",
"assets/assets/images/tatia.webp": "60484d8e734c1ec087c753c1842e58e5",
"assets/assets/images/tonton-dominique.webp": "1a6dff649113e5b504ad7786e8dc2269",
"assets/assets/images/Rosie.webp": "43b4e48b40d1f1f699a56ce2e7c89606",
"assets/assets/images/Souvi.webp": "b94aa3881258393614bcac88fbc39eed",
"assets/assets/images/Eddy.webp": "847131d0871b224b3db4ed9f09bb4c64",
"assets/assets/images/Tedd.webp": "b669d676f2f1da390ee3a2e9a0ee7a9f",
"assets/assets/images/gheo-girl.webp": "36c5fc4e9731ec9e0b98605fba87435a",
"assets/assets/images/papa_jules.webp": "66da3c655b31fa2874498337b9c9bd76",
"assets/assets/images/fond_ecran.webp": "076eff4514783481e0e25021851de90f",
"assets/assets/images/be-miel.webp": "27520105c80f52839f8af6d14eb65668",
"assets/fonts/MaterialIcons-Regular.otf": "023632bf10721f379bd45ceafc461a03",
"assets/NOTICES": "523e94c79de928e7a8a34d088f69a76f",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "33b7d9392238c04c131b6ce224e13711",
"assets/FontManifest.json": "dc3d03800ccca4601324923c0b1d6d57",
"assets/AssetManifest.bin": "832d291fa1245f611417ba6659122eb9",
"assets/AssetManifest.json": "f5916e088904ce96174bcf3c3f95dd8e",
"canvaskit/chromium/canvaskit.wasm": "24c77e750a7fa6d474198905249ff506",
"canvaskit/chromium/canvaskit.js": "5e27aae346eee469027c80af0751d53d",
"canvaskit/chromium/canvaskit.js.symbols": "193deaca1a1424049326d4a91ad1d88d",
"canvaskit/skwasm_heavy.wasm": "8034ad26ba2485dab2fd49bdd786837b",
"canvaskit/skwasm_heavy.js.symbols": "3c01ec03b5de6d62c34e17014d1decd3",
"canvaskit/skwasm.js": "1ef3ea3a0fec4569e5d531da25f34095",
"canvaskit/canvaskit.wasm": "07b9f5853202304d3b0749d9306573cc",
"canvaskit/skwasm_heavy.js": "413f5b2b2d9345f37de148e2544f584f",
"canvaskit/canvaskit.js": "140ccb7d34d0a55065fbd422b843add6",
"canvaskit/skwasm.wasm": "264db41426307cfc7fa44b95a7772109",
"canvaskit/canvaskit.js.symbols": "58832fbed59e00d2190aa295c4d70360",
"canvaskit/skwasm.js.symbols": "0088242d10d7e7d6d2649d1fe1bda7c1",
"favicon.png": "5dcef449791fa27946b3d35ad8803796",
"flutter_bootstrap.js": "3c02ede94c77a097ebcfec9feef18c84",
"version.json": "c24487a6dfb21790c30830df3e388dc5",
"main.dart.js": "90c9c5ba338c6c54d227d93db00fb07b"};
// The application shell files that are downloaded before a service worker can
// start.
const CORE = ["main.dart.js",
"index.html",
"flutter_bootstrap.js",
"assets/AssetManifest.bin.json",
"assets/FontManifest.json"];

// During install, the TEMP cache is populated with the application shell files.
self.addEventListener("install", (event) => {
  self.skipWaiting();
  return event.waitUntil(
    caches.open(TEMP).then((cache) => {
      return cache.addAll(
        CORE.map((value) => new Request(value, {'cache': 'reload'})));
    })
  );
});
// During activate, the cache is populated with the temp files downloaded in
// install. If this service worker is upgrading from one with a saved
// MANIFEST, then use this to retain unchanged resource files.
self.addEventListener("activate", function(event) {
  return event.waitUntil(async function() {
    try {
      var contentCache = await caches.open(CACHE_NAME);
      var tempCache = await caches.open(TEMP);
      var manifestCache = await caches.open(MANIFEST);
      var manifest = await manifestCache.match('manifest');
      // When there is no prior manifest, clear the entire cache.
      if (!manifest) {
        await caches.delete(CACHE_NAME);
        contentCache = await caches.open(CACHE_NAME);
        for (var request of await tempCache.keys()) {
          var response = await tempCache.match(request);
          await contentCache.put(request, response);
        }
        await caches.delete(TEMP);
        // Save the manifest to make future upgrades efficient.
        await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
        // Claim client to enable caching on first launch
        self.clients.claim();
        return;
      }
      var oldManifest = await manifest.json();
      var origin = self.location.origin;
      for (var request of await contentCache.keys()) {
        var key = request.url.substring(origin.length + 1);
        if (key == "") {
          key = "/";
        }
        // If a resource from the old manifest is not in the new cache, or if
        // the MD5 sum has changed, delete it. Otherwise the resource is left
        // in the cache and can be reused by the new service worker.
        if (!RESOURCES[key] || RESOURCES[key] != oldManifest[key]) {
          await contentCache.delete(request);
        }
      }
      // Populate the cache with the app shell TEMP files, potentially overwriting
      // cache files preserved above.
      for (var request of await tempCache.keys()) {
        var response = await tempCache.match(request);
        await contentCache.put(request, response);
      }
      await caches.delete(TEMP);
      // Save the manifest to make future upgrades efficient.
      await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
      // Claim client to enable caching on first launch
      self.clients.claim();
      return;
    } catch (err) {
      // On an unhandled exception the state of the cache cannot be guaranteed.
      console.error('Failed to upgrade service worker: ' + err);
      await caches.delete(CACHE_NAME);
      await caches.delete(TEMP);
      await caches.delete(MANIFEST);
    }
  }());
});
// The fetch handler redirects requests for RESOURCE files to the service
// worker cache.
self.addEventListener("fetch", (event) => {
  if (event.request.method !== 'GET') {
    return;
  }
  var origin = self.location.origin;
  var key = event.request.url.substring(origin.length + 1);
  // Redirect URLs to the index.html
  if (key.indexOf('?v=') != -1) {
    key = key.split('?v=')[0];
  }
  if (event.request.url == origin || event.request.url.startsWith(origin + '/#') || key == '') {
    key = '/';
  }
  // If the URL is not the RESOURCE list then return to signal that the
  // browser should take over.
  if (!RESOURCES[key]) {
    return;
  }
  // If the URL is the index.html, perform an online-first request.
  if (key == '/') {
    return onlineFirst(event);
  }
  event.respondWith(caches.open(CACHE_NAME)
    .then((cache) =>  {
      return cache.match(event.request).then((response) => {
        // Either respond with the cached resource, or perform a fetch and
        // lazily populate the cache only if the resource was successfully fetched.
        return response || fetch(event.request).then((response) => {
          if (response && Boolean(response.ok)) {
            cache.put(event.request, response.clone());
          }
          return response;
        });
      })
    })
  );
});
self.addEventListener('message', (event) => {
  // SkipWaiting can be used to immediately activate a waiting service worker.
  // This will also require a page refresh triggered by the main worker.
  if (event.data === 'skipWaiting') {
    self.skipWaiting();
    return;
  }
  if (event.data === 'downloadOffline') {
    downloadOffline();
    return;
  }
});
// Download offline will check the RESOURCES for all files not in the cache
// and populate them.
async function downloadOffline() {
  var resources = [];
  var contentCache = await caches.open(CACHE_NAME);
  var currentContent = {};
  for (var request of await contentCache.keys()) {
    var key = request.url.substring(origin.length + 1);
    if (key == "") {
      key = "/";
    }
    currentContent[key] = true;
  }
  for (var resourceKey of Object.keys(RESOURCES)) {
    if (!currentContent[resourceKey]) {
      resources.push(resourceKey);
    }
  }
  return contentCache.addAll(resources);
}
// Attempt to download the resource online before falling back to
// the offline cache.
function onlineFirst(event) {
  return event.respondWith(
    fetch(event.request).then((response) => {
      return caches.open(CACHE_NAME).then((cache) => {
        cache.put(event.request, response.clone());
        return response;
      });
    }).catch((error) => {
      return caches.open(CACHE_NAME).then((cache) => {
        return cache.match(event.request).then((response) => {
          if (response != null) {
            return response;
          }
          throw error;
        });
      });
    })
  );
}
