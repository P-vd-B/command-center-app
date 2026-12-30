const C='cc-775cf85fc3',FILES=['./','index.html','manifest.webmanifest','icon-192.png','icon-512.png'];
self.addEventListener('install',e=>e.waitUntil(caches.open(C).then(c=>c.addAll(FILES)).then(()=>self.skipWaiting())));
self.addEventListener('activate',e=>e.waitUntil(caches.keys().then(k=>Promise.all(k.filter(x=>x.startsWith('cc-')&&x!==C).map(x=>caches.delete(x)))).then(()=>self.clients.claim())));
// eerst internet (4 seconden), anders de bewaarde versie; GitHub- en andere API-verzoeken blijven ongemoeid
self.addEventListener('fetch',e=>{const u=new URL(e.request.url);if(e.request.method!=='GET')return;
  if(/^fonts\.(googleapis|gstatic)\.com$/.test(u.hostname)){e.respondWith(caches.match(e.request).then(m=>m||fetch(e.request).then(r=>{const k=r.clone();caches.open(C).then(c=>c.put(e.request,k));return r})));return}
  if(u.origin!==location.origin)return;
  const net=fetch(e.request).then(r=>{if(r.ok){const k=r.clone();caches.open(C).then(c=>c.put(e.request,k))}return r}),old=()=>caches.match(e.request,{ignoreSearch:true});
  e.respondWith(Promise.race([net,new Promise((_,n)=>setTimeout(n,4000))]).catch(()=>old().then(m=>m||net)))});
self.addEventListener('notificationclick',e=>{e.notification.close();e.waitUntil(self.clients.matchAll({type:'window',includeUncontrolled:true}).then(a=>a.length?a[0].focus():self.clients.openWindow('./')))});
