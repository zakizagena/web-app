/* Service worker TEMAN IBADAH ANDA — ganti VERSI bila index.html berubah agar cache diperbarui */
var VERSI='tia-v3';
var INTI=['./','./index.html','./manifest.webmanifest','./icon-192.png','./icon-512.png','./icon-maskable-512.png'];
var FONT=/^https:\/\/fonts\.(googleapis|gstatic)\.com\//;

self.addEventListener('install',function(e){
  e.waitUntil(caches.open(VERSI).then(function(c){return c.addAll(INTI)}).then(function(){return self.skipWaiting()}));
});
self.addEventListener('activate',function(e){
  e.waitUntil(caches.keys().then(function(ks){
    return Promise.all(ks.filter(function(k){return k!==VERSI}).map(function(k){return caches.delete(k)}));
  }).then(function(){return self.clients.claim()}));
});
self.addEventListener('fetch',function(e){
  var r=e.request;
  if(r.method!=='GET')return;
  var u=new URL(r.url),same=u.origin===self.location.origin;
  if(!same&&!FONT.test(r.url))return; /* Supabase & lainnya: langsung ke jaringan */
  if(r.mode==='navigate'){ /* halaman: jaringan dulu, cadangan dari cache */
    e.respondWith(fetch(r).then(function(res){
      var cp=res.clone();caches.open(VERSI).then(function(c){c.put(r,cp)});return res;
    }).catch(function(){
      return caches.match(r).then(function(m){return m||caches.match('./index.html')});
    }));
    return;
  }
  e.respondWith(caches.match(r).then(function(m){ /* aset: cache dulu, perbarui di belakang */
    var net=fetch(r).then(function(res){
      if(res&&(res.ok||res.type==='opaque')){var cp=res.clone();caches.open(VERSI).then(function(c){c.put(r,cp)})}
      return res;
    }).catch(function(){return m});
    return m||net;
  }));
});
