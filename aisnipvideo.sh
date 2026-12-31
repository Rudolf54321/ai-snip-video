#!/bin/bash
# AI Snip Video 1.28 – erzeugt das komplette Android-Projekt im Ordner "aisnipvideo".
# Freie Software unter GPL-3. Entwickelt von Mishka Rockheart.
set -e
rm -rf aisnipvideo
mkdir -p aisnipvideo
cd aisnipvideo

mkdir -p "$(dirname "NEUES.md")"
cat > 'NEUES.md' <<'AISNIP_EOF'
## Neu in Modul 1.28 – 1440p, 4K und mehr

- 📺 Der Player bekommt jetzt auch alle Auflösungen über 1080p, soweit das Video sie hat und dein Handy sie abspielen kann.
- Welche Auflösung läuft, stellst du in AI Snip ein: Einstellungen → Videos → Qualität & Daten, oder im Player unter „HD ▾“.
- Gehört zu AI Snip 4.81. Mit älteren Versionen bleibt es bei 1080p.

## Neu in Modul 1.27 – Shorts in voller Schärfe

- 📱 Shorts und andere Hochkant-Videos laufen im Player jetzt bis 1080p (1080×1920). Vorher war bei 480×854 Schluss, weil die lange Seite als Höhe zählte.
- Im Player stehen unter „HD ▾“ bei Shorts jetzt auch 720p und 1080p. Mit mobilen Daten gilt weiter deine Grenze aus den Einstellungen.
- Gehört zu AI Snip 4.74, läuft auch mit 4.73.

## Neu in Modul 1.26 – Ländersperren

- 🌍 Erkennt, wenn ein Video nur in deinem Land gesperrt ist, und meldet AI Snip, wo es frei ist. Vorher hieß es nur „nicht verfügbar“, und das erst nach 13 Sekunden.
- Gehört zu AI Snip 4.67.

## Neu in Modul 1.25 – Proxy

- 🛡 Videosuche und einzelne Videos können über den Proxy laufen, den du in AI Snip einrichtest. Standard aus.
- Deine Anmeldung bei YouTube wird dabei nie mitgeschickt.
- Gehört zu AI Snip 4.66.

## Neu in Modul 1.24 – Reiter eines Kanals

- 📺 Liest alle Reiter eines Kanals: Videos, Lives, Shorts, Playlists und Podcasts. Vorher kam nur „Videos“, Lives fehlten.
- Angekündigte Lives mit Beginn, Sortieren nach Neueste, Beliebt und Älteste, Suche nur in diesem Kanal.
- Gehört zu AI Snip 4.60.

## Neu in Modul 1.23 – Echte Titel statt Übersetzungen

- 🌍 **Kanäle und ähnliche Videos** fragt das Modul jetzt selbst in deiner Sprache ab. Vorher ging das nur auf Englisch, und YouTube schickte automatisch übersetzte Titel.
- Auch beim Abspielen kommt der Titel, den der Kanal geschrieben hat.
- Weniger Anfragen: eine statt zwei je Kanal. Klappt der neue Weg nicht, geht es wie bisher weiter.
- Gehört zu AI Snip 4.57.

## Neu in Modul 1.22 – Vorschaubilder auch bei einer Sperre

- 🖼 **Vorschaubilder beim Spulen** gibt es jetzt auch, wenn YouTube sperrt und die Videoadresse über die unsichtbare Seite kommt.
- Gehört zu AI Snip 4.56.

## Neu in Modul 1.21 – Videos trotz YouTube-Sperre

- ▶ **Neuer Ersatzweg:** Bei einer Sperre läuft die normale YouTube-Seite unsichtbar im Hintergrund, mit deiner Anmeldung. Sie liefert die Videoadresse, abgespielt wird in AI Snip.
- 🐞 **Anmeldung kam nicht an:** Beim Abruf der Videoadressen wurde das Konto nie mitgeschickt. „Auch mit Konto gesperrt“ stimmte deshalb nicht.
- **Ruhe während der Sperre:** Der normale Weg wird nur nach 2, 5, 10 und 15 Minuten neu versucht, danach alle 15 Minuten.
- **Fenster:** sagt, was wirklich hilft, prüft den Weg, der danach auch spielt, und geht nach dem Anmelden zurück zum Video.
- 🧪 **„Ersatzweg testen“** im Modul: probiert den neuen Weg sofort aus, auch ohne Sperre.

## Neu in Modul 1.20 – YouTube-Sperre wirklich lösen

- 🐞 **Captcha-Fenster:** Es zeigt jetzt genau das gesperrte Video und schließt sich erst, wenn es wirklich geht. Vorher war es sofort wieder zu.
- **Andere Wege im selben Fenster:** 🔑 Anmelden, 📶 Mobilfunk, ▶ Hier ansehen.
- **Der Weg, der zuletzt ging, wird gemerkt:** Nach einer Sperre im WLAN fragt das Modul 15 Minuten lang gleich über Mobilfunk, ohne Wartezeit.
- Gelöste Captchas laufen ohne Konto weiter. Das Konto wird nur benutzt, wenn es nötig ist.
- AI Snip bekommt für das Protokoll genaue Angaben, was versucht wurde.

## Neu in Modul 1.19 – Titel in deiner Sprache, auch mit Konto

- 🌍 **Keine englischen Titel mehr bei deutschen Kanälen:** Mit angemeldetem Google-Konto gewann bisher die Kontosprache (z. B. Englisch) – YouTube zeigte dann automatisch übersetzte Titel (z. B. bei NIUS). Jetzt legt das Modul die Sprache **nach** den Konto-Cookies fest.
- 🌍 Die Sprache kommt jetzt von AI Snip (App-Sprache aus der Einrichtung) – Grundlage für spätere Sprachpakete. Standard: Deutsch.

## Neu in Modul 1.18 – Beschreibung im Original

- 🇩🇪 Die Videobeschreibung kommt jetzt in der **Originalfassung** – YouTube hatte sie teils automatisch übersetzt (z. B. ins Englische).

## Neu in Modul 1.17 – Download in allen Qualitäten

- ⬇ Das Modul meldet jetzt **alle Bildspuren** (144p bis 4K/8K, 60 fps, HDR) samt Dateigröße – AI Snip 3.78 bietet sie im Download-Menü an. Der Player bleibt wie bisher bei höchstens 1080p.

## Neu in Modul 1.16 – Kanalkarten auf Deutsch

- 🇩🇪 **Auch in Kanalkarten Originaltitel:** Jede Anfrage an YouTube sagt jetzt „Deutsch, Deutschland“ (Sprachkopf + YouTube-Einstellung) – vorher wurden Kanalvideos teils automatisch ins Englische übersetzt.

## Neu in Modul 1.15 – Warten statt Aufgeben

- ⏳ **„Dieses Video ist nicht verfügbar“** ist bei YouTube oft nur vorläufig: YouTube lässt Apps ohne Anmeldung kurz warten. Das Modul wartet jetzt 5 s (dann 8 s) und fragt neu – statt sofort aufzugeben. Private, kostenpflichtige, alters- oder ländergesperrte Videos sind davon ausgenommen.

## Neu in Modul 1.14 – Deutsch überall

- 🇩🇪 **Auch Kanalvideos, Ähnliche, Zum Thema, Musik und Playlists** zeigen jetzt die Originaltitel. Ursache: YouTube kannte die Sprachangabe „de-DE“ nicht und antwortete englisch mit übersetzten Titeln – jetzt „de“.

## Neu in Modul 1.13 – Deutsche Titel

- 🇩🇪 **Originaltitel statt englischer Übersetzung:** Die Suche fragt YouTube jetzt auf Deutsch – YouTube übersetzt deutsche Titel nicht mehr ins Englische.
- Aufrufe, Abonnenten („1,6 Mio.“) und Zeitangaben („vor 6 Std.“) werden aus dem deutschen Text gelesen.

## Neu in Modul 1.12 – Suche mit allen Filtern

- 🔎 **Filter kombiniert:** Zeitraum, Länge (unter 3 · 3–20 · über 20 Min.), Live, Beliebtheit, HD, 4K und Untertitel gehen jetzt gleichzeitig – direkt bei YouTube.
- 👤 **Kanäle:** Passende Kanäle kommen mit (Bild, Abonnenten) – AI Snip zeigt sie oben in der Suche.
- 🎵 **Musik:** Songs und Alben aus YouTube Music; ein ganzes Album lässt sich auf einmal holen.

## Neu in Modul 1.11

- 👥 Liefert bei Livestreams die aktuelle Zuschauerzahl – AI Snip frischt sie alle 30 Sekunden auf.

## Neu in Modul 1.10

- 👥 Liefert die Abonnentenzahl des Kanals mit (steht in AI Snip neben dem Kanalnamen).

## Neu in Modul 1.9

- 👤 Liefert das Kanalbild mit, damit AI Snip es rund neben dem Kanalnamen zeigt.

## Neu in Modul 1.8 – Anmeldung repariert

- 🔑 **„Kurz anmelden“ überarbeitet:** Der eingebaute Browser verrät sich nicht mehr als App (Google hat die Anmeldung deshalb bisher abgelehnt).
- ✅ **Gleich getestet:** Nach der Anmeldung prüft das Modul mit einem Testvideo, ob das Konto wirklich hilft, und sagt es ehrlich.
- 🍪 Konto- und Captcha-Cookies ergänzen jetzt die eigenen Cookies, statt sie zu überschreiben.
- 🛡 Sperrt YouTube auch mit Konto, bleibt das Konto 30 Minuten in Ruhe – so fällt es nicht weiter auf.

## Neu in Modul 1.7 – Suche nach Datum

- 🗓 **Zeitfilter:** Die Suche kann nach Upload-Datum filtern (heute, Woche, Monat, Jahr). So kommen keine 12 Jahre alten Videos mehr.
- 🔁 Klappt der Filter einmal nicht, sucht das Modul normal weiter, AI Snip sortiert Altes dann selbst aus.

## Neu in Modul 1.6 – Chat-Abruf repariert

- 🔧 **Chat-Schlüssel:** Die Seitendaten werden jetzt als echtes JSON gelesen (wie bei PipePipe) statt per Textfenster. Das behebt „Schlüssel nicht gefunden“.
- 🔴 **Aufzeichnung erkannt:** Die Aufzeichnung wird am Chat-Eintrag selbst erkannt, nicht nur am Seitentext.
- 🏁 **Fertig-Signal:** Bei Aufzeichnungen meldet die App, wenn der Chat vollständig geladen ist.
- 📋 **Klarere Gründe:** Fehlt der Chat, steht der Grund in der Meldung (Seite nicht lesbar, kein Chat, Schlüssel fehlt).

## Neu in AI Snip Video 1.5 – Live-Chat ehrlicher

- 🔴 **Grund statt Raten:** Fehlt der Chat, meldet das Modul den konkreten Grund (z. B. fehlende Chat-Daten mit Antwortcode), statt „vom Kanal abgeschaltet“ zu raten.

## AI Snip Video 1.4

- 🖼 **Vorschaubilder für die Zeitleiste:** Beim Ziehen durch das Video zeigt AI Snip ein kleines Bild der Stelle – aus YouTubes eigenen Storyboards.

## AI Snip Video 1.3

- 💬 **Kommentare** mit Antworten, angepinnten Kommentaren und ❤ des Kanals – für Zusammenfassung und Fragen in AI Snip.
- 🔴 **Live-Chat mitlesen** (ohne Konto) – live und als Aufzeichnung vergangener Livestreams.
- 📖 Beschreibung und Likes eines Videos.

## AI Snip Video 1.2

- 🗣 Kostenlose Microsoft-Stimmen in AI Snip gehen wieder: Microsoft verlangt seit Oktober 2026 ein neues Zugangsmerkmal (Sec-MS-GEC v2). Das Modul berechnet es – portiert aus rany2/edge-tts (LGPL-3.0).

## AI Snip Video 1.1

- ⟳ **Weitere Videos laden:** Suche und Kanäle seitenweise.
- 🎞 **Ähnliche Videos** zu einem Video, **Kanal-Videos** (neueste zuerst) und **Suchvorschläge** beim Tippen – für das neue Video-Overlay und den kommenden Videos-Reiter in AI Snip.

## AI Snip Video 1.0 – Das Modul

- ▶ **Werbefreie YouTube-Videos für AI Snip:** Das Modul holt nur die Videoadressen – Werbung wird gar nicht erst geladen. Abgespielt wird in AI Snip (Playlist, Hintergrund, SponsorBlock).
- 🛡 **Bei YouTube-Sperren stufenweise:** erst über Mobilfunk (andere Internet-Adresse), dann – falls hinterlegt – mit Konto. Alle 2 Stunden prüft das Modul, ob es wieder ohne Konto geht.
- 🤖 **Captcha lösen** ganz ohne Konto, wenn YouTube danach fragt.
- 🔒 **Sicher:** Nur AI Snip (gleicher Signierschlüssel) darf das Modul benutzen. Anmeldedaten liegen verschlüsselt nur im Modul.
AISNIP_EOF

mkdir -p "$(dirname "README.md")"
cat > 'README.md' <<'AISNIP_EOF'
# ▶ AI Snip Video

Werbefreie YouTube-Videos für die App **AI Snip** – mit SponsorBlock, im Hintergrund und in der AI-Snip-Playlist.

Dieses Modul ist eine kleine Zusatz-App. Sie holt nur die Videoadressen (über die freie Bibliothek
[NewPipe Extractor](https://github.com/TeamNewPipe/NewPipeExtractor)); abgespielt wird in AI Snip.
Werbung wird dabei gar nicht erst geladen.

## Installieren
Am einfachsten aus AI Snip heraus (Einrichtungs-Assistent → „🎬 Videos ohne Werbung“).
Oder unter **Releases** die neueste `AI-Snip-Video-….apk` herunterladen.

## Datenschutz
- Kein Konto nötig, keine Werbung, keine Tracker.
- Nur AI Snip (gleicher Signierschlüssel) darf das Modul benutzen.
- Optional für YouTube-Sperren: Anmeldung (am besten ein Zweitkonto) – die Anmeldedaten liegen verschlüsselt nur im Modul.

## Lizenz
GNU General Public License v3.0 – siehe `LICENSE`. Der Quellcode steckt vollständig in `aisnipvideo.sh`
(erzeugt beim Ausführen das komplette Android-Projekt).

Entwickelt von Mishka Rockheart.
AISNIP_EOF

mkdir -p "$(dirname "VERSION")"
cat > 'VERSION' <<'AISNIP_EOF'
1.28
AISNIP_EOF

mkdir -p "$(dirname "app/build.gradle.kts")"
cat > 'app/build.gradle.kts' <<'AISNIP_EOF'
plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    id("org.jetbrains.kotlin.plugin.compose")
}

val runNr = (System.getenv("GITHUB_RUN_NUMBER") ?: "1").toInt()
val appVersion = rootProject.file("VERSION").readText().trim()
val repo = System.getenv("GITHUB_REPOSITORY") ?: ""
val ks = rootProject.file("release.jks")
// Passwort nur als GitHub-Secret (öffentliches Repo!)
val pw = System.getenv("SIGNING_PASSWORD") ?: ""

/** Version der NewPipe-Extractor-Bibliothek – bei YouTube-Störungen hier erhöhen */
val extractor = "v0.27.1"

android {
    namespace = "com.mishkarockheart.aisnip.video"
    compileSdk = 35
    defaultConfig {
        applicationId = "com.mishkarockheart.aisnip.video"
        minSdk = 31
        targetSdk = 35
        versionCode = runNr
        versionName = appVersion
        buildConfigField("String", "REPO", "\"$repo\"")
        buildConfigField("String", "EXTRACTOR", "\"$extractor\"")
    }
    signingConfigs {
        create("release") {
            if (ks.exists() && pw.isNotEmpty()) {
                storeFile = ks
                storePassword = pw
                keyAlias = "aisnip"
                keyPassword = pw
            }
        }
    }
    buildTypes {
        release {
            isMinifyEnabled = false
            signingConfig = if (ks.exists() && pw.isNotEmpty()) signingConfigs.getByName("release") else signingConfigs.getByName("debug")
        }
    }
    buildFeatures {
        compose = true
        buildConfig = true
    }
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
    kotlinOptions { jvmTarget = "17" }
    packaging {
        resources {
            excludes += setOf(
                "/META-INF/{AL2.0,LGPL2.1}", "META-INF/DEPENDENCIES", "META-INF/LICENSE*", "META-INF/NOTICE*",
                "META-INF/*.kotlin_module", "META-INF/versions/9/OSGI-INF/MANIFEST.MF"
            )
        }
    }
    lint {
        checkReleaseBuilds = false
        abortOnError = false
    }
}

dependencies {
    implementation("com.github.teamnewpipe:NewPipeExtractor:$extractor")
    implementation(platform("androidx.compose:compose-bom:2024.12.01"))
    implementation("androidx.compose.ui:ui")
    implementation("androidx.compose.foundation:foundation")
    implementation("androidx.compose.material3:material3")
    implementation("androidx.activity:activity-compose:1.9.3")
    implementation("androidx.core:core-ktx:1.15.0")
    // Anmelden: verräterische Kopfzeile „X-Requested-With“ abschalten (sonst lehnt Google die Anmeldung ab)
    implementation("androidx.webkit:webkit:1.12.1")
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/AndroidManifest.xml")"
cat > 'app/src/main/AndroidManifest.xml' <<'AISNIP_EOF'
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android">

    <uses-permission android:name="android.permission.INTERNET" />
    <uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />
    <!-- Stufe 1 bei einer YouTube-Sperre: dieses eine Video über Mobilfunk holen -->
    <uses-permission android:name="android.permission.CHANGE_NETWORK_STATE" />

    <!-- Nur Apps mit demselben Signierschlüssel (= AI Snip) dürfen das Modul benutzen.
         AI Snip legt dieselbe Erlaubnis an – so klappt es egal, welche App zuerst installiert wird. -->
    <permission
        android:name="com.mishkarockheart.aisnip.video.NUTZEN"
        android:label="AI Snip Video benutzen"
        android:protectionLevel="signature" />
    <uses-permission android:name="com.mishkarockheart.aisnip.video.NUTZEN" />

    <queries>
        <package android:name="com.mishkarockheart.aisnip" />
    </queries>

    <application
        android:allowBackup="false"
        android:icon="@mipmap/ic_launcher"
        android:roundIcon="@mipmap/ic_launcher"
        android:label="AI Snip Video"
        android:supportsRtl="true"
        android:theme="@style/Thema">

        <activity
            android:name=".Start"
            android:exported="true">
            <intent-filter>
                <action android:name="android.intent.action.MAIN" />
                <category android:name="android.intent.category.LAUNCHER" />
            </intent-filter>
        </activity>

        <!-- Anmelden bei YouTube / Captcha lösen – AI Snip darf das direkt öffnen -->
        <activity
            android:name=".Anmelden"
            android:exported="true"
            android:permission="com.mishkarockheart.aisnip.video.NUTZEN" />

        <provider
            android:name=".Schnittstelle"
            android:authorities="com.mishkarockheart.aisnip.video"
            android:exported="true"
            android:permission="com.mishkarockheart.aisnip.video.NUTZEN" />
    </application>
</manifest>
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/assets/seite.js")"
cat > 'app/src/main/assets/seite.js' <<'AISNIP_EOF'
/*
 * 1.21: laeuft in der unsichtbaren YouTube-Seite (SeitenWeg.kt), bevor deren eigene Skripte starten.
 * Die Seite rechnet alles selbst aus (Anmeldung, Nachweis, Entschluesselung) und gibt die fertige Adresse an das <video>.
 * Dort wird sie abgefangen und an AI Snip gemeldet - abgespielt wird hier nichts.
 */
(function () {
  if (window.__aisnip || window.top !== window) return;
  window.__aisnip = 1;
  var start = Date.now(), gemeldet = '', datenDa = false, fertig = false;
  function sende(o) { try { o.ms = Date.now() - start; AiSnip.melde(JSON.stringify(o)); } catch (e) { } }

  // Die Seite soll sich benehmen, als waere sie zu sehen
  try {
    Object.defineProperty(document, 'hidden', { configurable: true, get: function () { return false; } });
    Object.defineProperty(document, 'visibilityState', { configurable: true, get: function () { return 'visible'; } });
  } catch (e) { }

  // Ohne MediaSource nimmt der YouTube-Player eine ganze Adresse (HLS oder MP4) statt einzelner Stuecke
  ['MediaSource', 'ManagedMediaSource', 'WebKitMediaSource', 'SourceBuffer', 'ManagedSourceBuffer'].forEach(function (n) {
    try { delete window[n]; } catch (e) { }
    if (window[n]) try { Object.defineProperty(window, n, { configurable: true, writable: true, value: undefined }); } catch (e) { }
  });

  // Werbeblock-Angaben stoeren: sonst kommt zuerst die Adresse eines Werbevideos
  function sauber(o) {
    if (!o || typeof o !== 'object') return o;
    if (o.videoDetails || o.playabilityStatus) { delete o.adPlacements; delete o.playerAds; delete o.adSlots; delete o.adBreakHeartbeatParams; }
    if (o.playerResponse && typeof o.playerResponse === 'object') sauber(o.playerResponse);
    return o;
  }
  var parse = JSON.parse;
  JSON.parse = function () { return sauber(parse.apply(this, arguments)); };
  try { var rj = Response.prototype.json; Response.prototype.json = function () { return rj.apply(this, arguments).then(sauber); }; } catch (e) { }
  var erste;
  function lesen(v) { if (typeof v === 'string') { try { v = parse(v); } catch (e) { return null; } } return sauber(v); }
  try { Object.defineProperty(window, 'ytInitialPlayerResponse', { configurable: true, get: function () { return erste; }, set: function (v) { erste = typeof v === 'string' ? v : sauber(v); } }); } catch (e) { }

  // ---- die fertige Adresse abfangen ----
  function quelle(v) {
    if (fertig || !/^https?:/.test(v) || gemeldet.indexOf('|' + v + '|') >= 0) return;
    gemeldet += '|' + v + '|';
    daten();
    sende({ art: 'adresse', adresse: v });
  }
  var P = HTMLMediaElement.prototype, d = Object.getOwnPropertyDescriptor(P, 'src');
  Object.defineProperty(P, 'src', {
    configurable: true, enumerable: true,
    get: function () { return this.__adresse || d.get.call(this); },
    set: function (v) { v = String(v); if (/^https?:/.test(v)) { this.__adresse = v; quelle(v); } else { this.__adresse = ''; d.set.call(this, v); } }
  });
  var S = HTMLSourceElement.prototype, ds = Object.getOwnPropertyDescriptor(S, 'src');
  Object.defineProperty(S, 'src', { configurable: true, enumerable: true, get: function () { return this.__adresse || ds.get.call(this); }, set: function (v) { this.__adresse = String(v); quelle(String(v)); } });
  var sa = Element.prototype.setAttribute;
  Element.prototype.setAttribute = function (n, v) {
    if (String(n).toLowerCase() === 'src' && (this instanceof HTMLMediaElement || this instanceof HTMLSourceElement)) { this.src = v; return; }
    return sa.apply(this, arguments);
  };
  P.play = function () { return Promise.resolve(); };
  var kann = P.canPlayType;
  P.canPlayType = function (t) { return /mpegurl/i.test(t) ? 'maybe' : kann.call(this, t); };

  // ---- was die Seite ueber das Video weiss ----
  function spieler() { return document.getElementById('movie_player') || document.querySelector('.html5-video-player'); }
  function antwort() {
    var p = null, m = spieler();
    try { if (m && m.getPlayerResponse) p = lesen(m.getPlayerResponse()); } catch (e) { }
    return p && p.playabilityStatus ? p : lesen(erste);
  }
  function text(o) { return !o ? '' : o.simpleText || (o.runs || []).map(function (r) { return r.text; }).join(''); }
  function daten() {
    if (datenDa) return;
    var p = antwort();
    if (!p || !p.playabilityStatus) return;
    var s = p.playabilityStatus, v = p.videoDetails || {}, st = p.streamingData || {}, mf = (p.microformat || {}).playerMicroformatRenderer || {};
    datenDa = true;
    var alle = (st.formats || []).concat(st.adaptiveFormats || []);
    sende({
      art: 'daten', status: s.status || '', grund: s.reason || text((s.errorScreen || {}).playerErrorMessageRenderer && s.errorScreen.playerErrorMessageRenderer.reason),
      id: v.videoId || '', titel: v.title || '', kanal: v.author || '', kanalId: v.channelId || '', dauer: +v.lengthSeconds || 0,
      aufrufe: +v.viewCount || 0, live: !!v.isLive, text: v.shortDescription || '',
      bild: (((v.thumbnail || {}).thumbnails || []).slice(-1)[0] || {}).url || '',
      datum: Date.parse(mf.publishDate || mf.uploadDate || '') || 0,
      bilder: ((p.storyboards || {}).playerStoryboardSpecRenderer || {}).spec || '',
      hls: st.hlsManifestUrl || '', sabr: !!st.serverAbrStreamingUrl, formate: alle.length, offen: alle.filter(function (f) { return f.url; }).length,
      untertitel: (((p.captions || {}).playerCaptionsTracklistRenderer || {}).captionTracks || []).map(function (c) {
        return { url: c.baseUrl || '', sprache: c.languageCode || '', auto: c.kind === 'asr', name: text(c.name) };
      })
    });
  }

  var schritt = 0;
  var uhr = setInterval(function () {
    schritt++;
    if (/(^|\.)consent\./.test(location.hostname) || /^accounts\./.test(location.hostname) || /\/sorry\//.test(location.pathname)) {
      sende({ art: 'umleitung', wohin: location.hostname }); clearInterval(uhr); fertig = true; return;
    }
    daten();
    // anstossen, falls die Seite auf einen Tipp wartet
    var m = spieler();
    if (datenDa && schritt % 5 === 0) {
      try { if (m && m.playVideo) m.playVideo(); } catch (e) { }
      try { var k = document.querySelector('.ytp-large-play-button, .ytmCuedOverlayPlayButton, .player-controls-play-button'); if (k) k.click(); } catch (e) { }
    }
    if (schritt > 100) clearInterval(uhr);
  }, 250);
})();
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/video/Anmelden.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/video/Anmelden.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip.video

import android.annotation.SuppressLint
import android.graphics.Color
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.view.Gravity
import android.view.ViewGroup
import android.webkit.CookieManager
import android.webkit.WebView
import android.webkit.WebViewClient
import android.widget.Button
import android.widget.LinearLayout
import android.widget.TextView
import android.widget.Toast
import androidx.activity.ComponentActivity
import androidx.core.view.ViewCompat
import androidx.core.view.WindowInsetsCompat

/**
 * Echte Google-/YouTube-Seite in einem kleinen Browser:
 *  - art = "konto": bei YouTube anmelden (am besten mit einem Zweitkonto)
 *  - art = "captcha": die Sperre lösen. „url“ = das gesperrte Video. Das Fenster zeigt genau dieses Video und schließt sich erst, wenn AI Snip
 *    es wirklich spielen kann. 1.21: geprüft wird mit der unsichtbaren Seite – nur dort kommt die Anmeldung auch an (bis 1.20 konnte es nie „gelöst“ melden).
 * Die Cookies landen verschlüsselt nur im Modul. AI Snip sieht weder Passwort noch Cookies, nur [Konto.freigabeUm].
 */
class Anmelden : ComponentActivity() {
    private lateinit var web: WebView
    private lateinit var hinweis: TextView
    private var art = "konto"
    private var video = ""
    private var fertig = false

    // ---- Prüfen, ob die Sperre weg ist ----
    private val takt = Handler(Looper.getMainLooper())
    @Volatile
    private var prueft = false
    private var geprueftUm = 0L
    private var geprueftMit = ""
    private var vonSelbst = 0
    /** ▶ Hier ansehen: das Fenster bleibt offen, bis der Nutzer es schließt */
    private var bleiben = false

    @SuppressLint("SetJavaScriptEnabled")
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        Konto.init(this)
        art = intent.getStringExtra("art") ?: "konto"
        video = intent.getStringExtra("url").orEmpty()

        val dunkel = Color.parseColor("#FF15131C")
        val kopf = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setBackgroundColor(Color.parseColor("#FF2A2440"))
            setPadding(32, 24, 16, 24)
        }
        hinweis = TextView(this).apply {
            text = if (art == "captcha") hinweisText()
            else "🔑 Bei YouTube anmelden – am besten mit einem Zweitkonto"
            setTextColor(Color.WHITE)
            textSize = 15f
        }
        kopf.addView(hinweis, LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f))
        kopf.addView(knopf("Fertig") { if (art == "captcha") testen(true) else pruefen(true) })

        web = WebView(this)
        val cm = CookieManager.getInstance()
        cm.setAcceptCookie(true)
        cm.setAcceptThirdPartyCookies(web, true)
        web.settings.javaScriptEnabled = true
        web.settings.domStorageEnabled = true
        // Google lehnt eingebettete Browser ab, wenn sie sich verraten:
        // 1. Kopfzeile „X-Requested-With: <App>“ abschalten
        if (androidx.webkit.WebViewFeature.isFeatureSupported(androidx.webkit.WebViewFeature.REQUESTED_WITH_HEADER_ALLOW_LIST)) {
            androidx.webkit.WebSettingsCompat.setRequestedWithHeaderOriginAllowList(web.settings, emptySet())
        }
        // 2. Normaler Chrome-Name statt „wv“ (WebView) – passt zu den Chrome-Kennungen, die der Browser sowieso sendet
        web.settings.userAgentString = android.webkit.WebSettings.getDefaultUserAgent(this)
            .replace("; wv", "").replace(Regex("Version/\\d+(\\.\\d+)* "), "")
        web.webViewClient = object : WebViewClient() {
            override fun onPageFinished(view: WebView?, url: String?) {
                if (art == "captcha") testen(false) else pruefen(false)
            }
        }

        val wurzel = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setBackgroundColor(dunkel)
            addView(kopf)
        }
        if (art == "captcha") {
            // Hilft das Lösen nicht: andere Wege im selben Fenster
            val wege = LinearLayout(this).apply {
                orientation = LinearLayout.HORIZONTAL
                setBackgroundColor(Color.parseColor("#FF2A2440"))
                setPadding(16, 0, 16, 16)
            }
            fun dazu(b: Button) = wege.addView(b, LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f))
            dazu(knopf("🔑 Anmelden") { bleiben = false; web.loadUrl(anmeldeSeite(videoSeite())) })
            dazu(knopf("📶 Mobilfunk") { mobilfunk() })
            dazu(knopf("▶ Hier ansehen") {
                bleiben = true
                hinweis.text = "▶ Das Video läuft hier auf der YouTube-Seite. Mit „Zurück“ schließt du das Fenster."
                if (!istVideoSeite(web.url)) web.loadUrl(videoSeite())
            })
            wurzel.addView(wege)
        }
        wurzel.addView(web, LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f))
        ViewCompat.setOnApplyWindowInsetsListener(wurzel) { v, ins ->
            val r = ins.getInsets(WindowInsetsCompat.Type.systemBars() or WindowInsetsCompat.Type.ime())
            v.setPadding(r.left, r.top, r.right, r.bottom)
            ins
        }
        setContentView(wurzel)
        // schon beim Öffnen angemeldet → das allein ist kein Grund für eine Prüfung
        geprueftMit = "${"SAPISID=" in cookies()}|"

        web.loadUrl(
            if (art != "captcha") anmeldeSeite("https://m.youtube.com/")
            // hat Google auf seine Prüfseite umgeleitet, genau diese zeigen
            else Konto.pruefSeite.ifBlank { videoSeite() }
        )
        if (art == "captcha") takt.postDelayed(schauen, 3_000)
    }

    private fun knopf(t: String, tun: () -> Unit) = Button(this).apply {
        text = t
        isAllCaps = false
        textSize = 13f
        setOnClickListener { tun() }
    }

    /** 1.21: sagt, was wirklich hilft – ein Captcha gibt es nur, wenn Google auf seine Prüfseite umleitet */
    private fun hinweisText(): String = when {
        Konto.pruefSeite.isNotBlank() -> "🤖 YouTube möchte ein Captcha. Bitte lösen – das Fenster schließt sich von selbst, sobald das Video geht."
        "SAPISID=" in cookies() -> "Du bist schon angemeldet. „Fertig“ prüft, ob das Video in AI Snip geht."
        else -> "🔑 YouTube sperrt gerade. Mit „Anmelden“ geht es am ehesten (am besten ein Zweitkonto). Danach schließt sich das Fenster von selbst."
    }

    private fun videoSeite(): String {
        val id = Regex("(?:v=|youtu\\.be/|shorts/|embed/|live/)([\\w-]{11})").find(video)?.groupValues?.get(1)
        return if (id == null) "https://m.youtube.com/" else "https://m.youtube.com/watch?v=$id"
    }

    private fun istVideoSeite(u: String?) = u != null && "youtube.com/watch" in u

    private fun cookies() = CookieManager.getInstance().getCookie("https://www.youtube.com").orEmpty()

    /** YouTube wechselt Seiten oft ohne neues Laden – darum alle 3 s nachsehen, ob sich die Cookies geändert haben */
    private val schauen = object : Runnable {
        override fun run() {
            if (fertig || isFinishing) return
            testen(false)
            takt.postDelayed(this, 3_000)
        }
    }

    /**
     * Kann das Modul das Video jetzt laden? 1.21: geprüft wird genau der Weg, der danach auch spielt ([SeitenWeg], mit den Cookies dieses Fensters).
     * Von selbst nur, wenn du dich gerade angemeldet oder ein Captcha gelöst hast, höchstens 3-mal – jede Prüfung ist selbst eine Anfrage an YouTube.
     */
    private fun testen(vonHand: Boolean) {
        if (fertig || prueft || !vonHand && bleiben) return
        val c = cookies()
        val seite = web.url.orEmpty()
        val jetzt = System.currentTimeMillis()
        // Die Freigabe (GOOGLE_ABUSE_EXEMPTION) setzt Google auf google.com – mitnehmen
        val freigabe = CookieManager.getInstance().getCookie("https://www.google.com").orEmpty().split(';').map { it.trim() }.filter { it.startsWith("GOOGLE_ABUSE_EXEMPTION=") }
        val angemeldet = "SAPISID=" in c
        val stand = "$angemeldet|" + freigabe.joinToString()
        if (!vonHand) {
            if ("youtube.com" !in seite.substringBefore('?') || stand == geprueftMit || jetzt - geprueftUm < 8_000 || vonSelbst >= 3) return
            vonSelbst++
        }
        prueft = true
        geprueftUm = jetzt
        geprueftMit = stand
        hinweis.text = "⏳ Prüft, ob das Video jetzt in AI Snip geht … (bis zu 40 s)"
        CookieManager.getInstance().flush()
        Thread {
            var geht = false
            try {
                if (angemeldet) Konto.kontoSpeichern(c)
                val altCaptcha = Konto.captcha
                if (freigabe.isNotEmpty()) {
                    Konto.captchaSpeichern((listOf(Konto.ohneAnmeldung(c)) + freigabe).filter { it.isNotBlank() }.joinToString("; "))
                    geht = Werk.geht(this, video) == "ok"
                    if (geht) Werk.plan.frei() else Konto.captchaSpeichern(altCaptcha)
                }
                if (!geht) geht = Werk.gehtSeite(this, video)
            } catch (_: Throwable) {
            }
            runOnUiThread {
                prueft = false
                if (isFinishing) return@runOnUiThread
                if (geht) geloest("✅ Geht wieder – das Video startet")
                else hinweis.text = "⚠ Es geht noch nicht. " + (if (angemeldet) "Du musst nichts tun: AI Snip versucht es von selbst weiter." else "Mit „🔑 Anmelden“ klappt es am ehesten.")
            }
        }.start()
    }

    /** 📶 Klappt es über Mobilfunk? Dann fragt das Modul 15 Minuten lang gleich dort */
    private fun mobilfunk() {
        if (prueft || fertig) return
        prueft = true
        hinweis.text = "📶 Versucht es über Mobilfunk …"
        Netz.nochmalSuchen()
        Thread {
            val r = try { Werk.geht(this, video, mobil = true) } catch (_: Throwable) { "sonst" }
            if (r == "ok") Werk.mobilMerken()
            runOnUiThread {
                prueft = false
                if (isFinishing) return@runOnUiThread
                if (r == "ok") geloest("📶 Geht über Mobilfunk – das Video startet")
                else hinweis.text = if (r == "kein") "⚠ Kein Mobilfunk. Sind mobile Daten an und der Flugmodus aus?" else "⚠ Auch über Mobilfunk gesperrt. Mit „🔑 Anmelden“ klappt es am ehesten."
            }
        }.start()
    }

    private fun geloest(text: String) {
        fertig = true
        Konto.letzterFehler = ""
        Konto.pruefSeite = ""
        Konto.freigabeUm = System.currentTimeMillis()
        Toast.makeText(this, text, Toast.LENGTH_SHORT).show()
        setResult(RESULT_OK)
        finish()
    }

    /** art = "konto": angemeldet? Dann speichern und schließen. */
    private fun pruefen(vonHand: Boolean) {
        if (fertig) return
        val c = cookies()
        if ("SAPISID=" !in c) {
            if (vonHand) Toast.makeText(this, "Noch nicht angemeldet", Toast.LENGTH_SHORT).show()
            return
        }
        fertig = true
        Konto.kontoSpeichern(c)
        Konto.letzterFehler = ""
        Toast.makeText(this, "🔑 Angemeldet – teste das Konto …", Toast.LENGTH_SHORT).show()
        CookieManager.getInstance().flush()
        // Gleich ehrlich prüfen, ob es mit dem Konto klappt – auf dem Weg, der es auch benutzt
        Thread {
            val ok = try { Werk.gehtSeite(this, "") } catch (_: Throwable) { false }
            if (ok) {
                Konto.ruheBis = 0L
                Konto.freigabeUm = System.currentTimeMillis()
            }
            runOnUiThread {
                Toast.makeText(
                    this,
                    if (ok) "✅ Angemeldet und getestet – das Konto wird nur bei einer Sperre benutzt" else "Angemeldet. Der Test ging nicht – AI Snip versucht es bei der nächsten Sperre trotzdem.",
                    Toast.LENGTH_LONG
                ).show()
                setResult(RESULT_OK)
                finish()
            }
        }.start()
    }

    override fun onDestroy() {
        takt.removeCallbacks(schauen)
        CookieManager.getInstance().flush()
        web.destroy()
        super.onDestroy()
    }

    /** Google-Anmeldung, danach geht es auf [weiter] zurück (1.21: zum Video statt zur Startseite) */
    private fun anmeldeSeite(weiter: String): String {
        fun e(t: String) = java.net.URLEncoder.encode(t, "UTF-8")
        return "https://accounts.google.com/ServiceLogin?service=youtube&uilel=3&passive=true&hl=de&continue=" +
            e("https://www.youtube.com/signin?action_handle_signin=true&app=m&hl=de&next=" + e(weiter))
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/video/Chat.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/video/Chat.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip.video

import org.json.JSONArray
import org.json.JSONObject
import org.schabi.newpipe.extractor.NewPipe

/**
 * 💬 Live-Chat von YouTube mitlesen (ohne Konto) – auch die Chat-Aufzeichnung vergangener Livestreams.
 * Ablauf: Videoseite laden → Chat-Merkmal suchen → über YouTubes eigene Schnittstelle (youtubei) Nachrichten abholen.
 * Nur lesen, nichts senden.
 */
object Chat {
    private val KOPF = mapOf(
        "Accept-Language" to listOf("de-DE,de;q=0.9,en;q=0.7"),
        "Cookie" to listOf("SOCS=CAI; CONSENT=PENDING+999")
    )

    private fun videoId(url: String) = Regex("(?:v=|youtu\\.be/|shorts/|live/|embed/)([\\w-]{11})").find(url)?.groupValues?.get(1)

    /** arg (JSON): {url} = beginnen · {weiter, replay, ms, version, key} = nächste Nachrichten */
    fun rufe(arg: String): JSONObject {
        val a = JSONObject(arg)
        return if (a.optString("weiter").isBlank()) beginnen(a.optString("url")) else holen(a)
    }

    private fun beginnen(url: String): JSONObject {
        val id = videoId(url) ?: throw Werk.Fehler("unbekannt", "Keine Video-Adresse")
        val antwort = NewPipe.getDownloader().get("https://www.youtube.com/watch?v=$id&hl=${Sprache.hl}&gl=${Sprache.gl}", KOPF)
        val seite = antwort.responseBody() ?: ""
        // Seitendaten als echtes JSON lesen (wie PipePipe), nicht per Textfenster raten
        val daten = seitenDaten(seite)
        val renderer = daten?.let { finde(it, "liveChatRenderer") }
        if (renderer == null) {
            val grund = if (daten == null) "Seitendaten nicht lesbar (HTTP ${antwort.responseCode()}, ${seite.length} Zeichen)"
            else "Kein Live-Chat auf der Seite (Chat aus, Video ohne Chat oder Chat-Zeitraum vorbei)"
            return JSONObject().put("ok", true).put("verfuegbar", false).put("grund", grund)
        }
        val weiter = schluessel(renderer)
            ?: return JSONObject().put("ok", true).put("verfuegbar", false)
                .put("grund", "Chat-Schlüssel im Chat-Block nicht gefunden")
        val replay = renderer.optBoolean("isReplay") || seite.contains("\"isReplay\":true")
        val version = Regex("\"INNERTUBE_CLIENT_VERSION\":\"([^\"]+)\"").find(seite)?.groupValues?.get(1) ?: "2.20251201.00.00"
        val key = Regex("\"INNERTUBE_API_KEY\":\"([^\"]+)\"").find(seite)?.groupValues?.get(1).orEmpty()
        val erste = holen(JSONObject().put("weiter", weiter).put("replay", replay).put("ms", 0).put("version", version).put("key", key))
        return erste.put("verfuegbar", true).put("replay", replay).put("version", version).put("key", key)
    }

    private fun holen(a: JSONObject): JSONObject {
        val replay = a.optBoolean("replay")
        val version = a.optString("version").ifBlank { "2.20251201.00.00" }
        val key = a.optString("key")
        val koerper = JSONObject()
            .put("context", JSONObject().put("client", JSONObject().put("clientName", "WEB").put("clientVersion", version).put("hl", Sprache.hl).put("gl", Sprache.gl)))
            .put("continuation", a.optString("weiter"))
        if (replay) koerper.put("currentPlayerState", JSONObject().put("playerOffsetMs", a.optLong("ms").toString()))
        val ziel = "https://www.youtube.com/youtubei/v1/live_chat/get_live_chat" + (if (replay) "_replay" else "") +
            "?prettyPrint=false" + (if (key.isNotBlank()) "&key=$key" else "")
        val kopf = KOPF + mapOf(
            "Content-Type" to listOf("application/json"),
            "Origin" to listOf("https://www.youtube.com"),
            "X-YouTube-Client-Name" to listOf("1"),
            "X-YouTube-Client-Version" to listOf(version)
        )
        val antwort = NewPipe.getDownloader().post(ziel, kopf, koerper.toString().toByteArray())
        if (antwort.responseCode() >= 400) throw Werk.Fehler("netz", "Live-Chat nicht erreichbar (HTTP ${antwort.responseCode()})")
        val j = JSONObject(antwort.responseBody() ?: "{}")
        val chat = j.optJSONObject("continuationContents")?.optJSONObject("liveChatContinuation")
            ?: return JSONObject().put("ok", true).put("nachrichten", JSONArray()).put("weiter", "").put("ende", true)
        val liste = JSONArray()
        val aktionen = chat.optJSONArray("actions") ?: JSONArray()
        for (n in 0 until aktionen.length()) {
            val x = aktionen.getJSONObject(n)
            val wieder = x.optJSONObject("replayChatItemAction")
            if (wieder != null) {
                val versatz = wieder.optString("videoOffsetTimeMsec").toLongOrNull() ?: 0L
                val innen = wieder.optJSONArray("actions") ?: continue
                for (m in 0 until innen.length()) nachricht(innen.getJSONObject(m), versatz)?.let { liste.put(it) }
            } else nachricht(x, -1L)?.let { liste.put(it) }
        }
        var naechste = ""
        var warte = 5_000L
        val c = chat.optJSONArray("continuations")
        if (c != null && c.length() > 0) {
            val o = c.getJSONObject(0)
            for (k in listOf("invalidationContinuationData", "timedContinuationData", "liveChatReplayContinuationData", "reloadContinuationData")) {
                val d = o.optJSONObject(k) ?: continue
                naechste = d.optString("continuation")
                warte = d.optLong("timeoutMs", warte)
                break
            }
        }
        return JSONObject().put("ok", true).put("api", Werk.API).put("nachrichten", liste).put("weiter", naechste)
            .put("warte", warte.coerceIn(1_000L, 20_000L)).put("ende", naechste.isBlank())
    }

    /**
     * 👥 Aktuelle Zuschauerzahl eines Livestreams – so, wie YouTube sie im Browser alle paar Sekunden nachlädt
     * (youtubei „updated_metadata“). Ab Modul 1.11 (API 6). Antwort: {zuschauer (-1 = unbekannt), live}
     */
    fun zuschauer(url: String): JSONObject {
        val id = videoId(url) ?: throw Werk.Fehler("unbekannt", "Keine Video-Adresse")
        val version = "2.20251201.00.00"
        val koerper = JSONObject()
            .put("context", JSONObject().put("client", JSONObject().put("clientName", "WEB").put("clientVersion", version).put("hl", "en").put("gl", "DE")))
            .put("videoId", id)
        val kopf = KOPF + mapOf(
            "Content-Type" to listOf("application/json"),
            "Origin" to listOf("https://www.youtube.com"),
            "X-YouTube-Client-Name" to listOf("1"),
            "X-YouTube-Client-Version" to listOf(version)
        )
        val antwort = NewPipe.getDownloader().post(
            "https://www.youtube.com/youtubei/v1/updated_metadata?prettyPrint=false", kopf, koerper.toString().toByteArray()
        )
        if (antwort.responseCode() == 429) throw Werk.Fehler("bot", "YouTube bremst gerade (HTTP 429)")
        if (antwort.responseCode() >= 400) throw Werk.Fehler("netz", "Zuschauerzahl nicht erreichbar (HTTP ${antwort.responseCode()})")
        val j = JSONObject(antwort.responseBody() ?: "{}")
        val r = finde(j, "videoViewCountRenderer")
        var zahl = r?.optString("originalViewCount")?.filter { it.isDigit() }?.toLongOrNull() ?: -1L
        if (zahl < 0 && r != null) {
            // Ersatz: „1,234 watching now“ → 1234
            val vc = r.optJSONObject("viewCount")
            val text = vc?.optString("simpleText")?.ifBlank { null }
                ?: vc?.optJSONArray("runs")?.let { a -> (0 until a.length()).joinToString("") { a.optJSONObject(it)?.optString("text").orEmpty() } }
                ?: ""
            zahl = Regex("[\\d,.]+").find(text)?.value?.filter { it.isDigit() }?.toLongOrNull() ?: -1L
        }
        return JSONObject().put("ok", true).put("api", Werk.API).put("zuschauer", zahl).put("live", r?.optBoolean("isLive") ?: false)
    }

    /** Liest den JSON-Block nach einer Marke (z. B. ytInitialData), Klammern und Zeichenketten werden beachtet. */
    private fun block(seite: String, ab: Int): String? {
        val start = seite.indexOf('{', ab).takeIf { it >= 0 } ?: return null
        var tiefe = 0
        var inText = false
        var escape = false
        for (j in start until seite.length) {
            val c = seite[j]
            if (inText) {
                if (escape) escape = false else if (c == '\\') escape = true else if (c == '"') inText = false
                continue
            }
            when (c) {
                '"' -> inText = true
                '{' -> tiefe++
                '}' -> { tiefe--; if (tiefe == 0) return seite.substring(start, j + 1) }
            }
        }
        return null
    }

    /** Hauptdaten der Seite: die Marke kommt mehrfach vor, genommen wird der Block mit „contents“. */
    private fun seitenDaten(seite: String): JSONObject? {
        var von = 0
        while (true) {
            val i = seite.indexOf("ytInitialData", von)
            if (i < 0) return null
            block(seite, i)?.let { s -> runCatching { JSONObject(s) }.getOrNull()?.takeIf { it.has("contents") }?.let { return it } }
            von = i + 13
        }
    }

    /** Sucht iterativ (ohne Rekursionstiefe) den ersten Knoten mit diesem Schlüssel. */
    private fun finde(wurzel: JSONObject, name: String): JSONObject? {
        val stapel = ArrayDeque<Any>()
        stapel.add(wurzel)
        while (stapel.isNotEmpty()) {
            when (val x = stapel.removeLast()) {
                is JSONObject -> {
                    x.optJSONObject(name)?.let { return it }
                    x.keys().forEach { k -> stapel.add(x.get(k)) }
                }
                is JSONArray -> for (i in 0 until x.length()) stapel.add(x.get(i))
            }
        }
        return null
    }

    /** Fortsetzungs-Schlüssel des Chats; zuerst der Wiederhol-Schlüssel, sonst der erste verfügbare. */
    private fun schluessel(r: JSONObject): String? {
        val c = r.optJSONArray("continuations") ?: return null
        for (n in 0 until c.length()) {
            val o = c.optJSONObject(n) ?: continue
            for (k in listOf("reloadContinuationData", "invalidationContinuationData", "timedContinuationData", "liveChatReplayContinuationData")) {
                o.optJSONObject(k)?.optString("continuation")?.takeIf { it.isNotBlank() }?.let { return it }
            }
        }
        return null
    }

    private fun text(o: JSONObject?): String {
        if (o == null) return ""
        o.optString("simpleText").takeIf { it.isNotBlank() }?.let { return it }
        val runs = o.optJSONArray("runs") ?: return ""
        val b = StringBuilder()
        for (i in 0 until runs.length()) {
            val r = runs.getJSONObject(i)
            when {
                r.has("text") -> b.append(r.optString("text"))
                r.has("emoji") -> {
                    val e = r.getJSONObject("emoji")
                    val kurz = e.optJSONArray("shortcuts")?.optString(0).orEmpty()
                    b.append(if (e.optBoolean("isCustomEmoji")) kurz else e.optString("emojiId").ifBlank { kurz })
                }
            }
        }
        return b.toString()
    }

    private fun nachricht(aktion: JSONObject, versatz: Long): JSONObject? {
        val item = aktion.optJSONObject("addChatItemAction")?.optJSONObject("item") ?: return null
        val r = item.optJSONObject("liveChatTextMessageRenderer")
            ?: item.optJSONObject("liveChatPaidMessageRenderer")
            ?: return null
        val inhalt = text(r.optJSONObject("message"))
        val betrag = r.optJSONObject("purchaseAmountText")?.optString("simpleText").orEmpty()
        if (inhalt.isBlank() && betrag.isBlank()) return null
        var besitzer = false
        var mod = false
        var mitglied = false
        val abzeichen = r.optJSONArray("authorBadges") ?: JSONArray()
        for (i in 0 until abzeichen.length()) {
            val b = abzeichen.getJSONObject(i).optJSONObject("liveChatAuthorBadgeRenderer") ?: continue
            when (b.optJSONObject("icon")?.optString("iconType")) {
                "OWNER" -> besitzer = true
                "MODERATOR" -> mod = true
                else -> if (b.has("customThumbnail")) mitglied = true
            }
        }
        val bild = r.optJSONObject("authorPhoto")?.optJSONArray("thumbnails")?.let { t -> if (t.length() > 0) t.getJSONObject(t.length() - 1).optString("url") else "" }.orEmpty()
        return JSONObject()
            .put("id", r.optString("id"))
            .put("autor", text(r.optJSONObject("authorName")))
            .put("bild", bild)
            .put("text", inhalt)
            .put("betrag", betrag)
            .put("zeit", (r.optString("timestampUsec").toLongOrNull() ?: 0L) / 1000)
            .put("versatz", versatz)
            .put("besitzer", besitzer).put("mod", mod).put("mitglied", mitglied)
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/video/EdgeSchluessel.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/video/EdgeSchluessel.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip.video

import java.math.BigDecimal

/**
 * Sec-MS-GEC v2 – Zugangsmerkmal für die kostenlosen Microsoft-Stimmen (Edge „Laut vorlesen“).
 * Seit Oktober 2026 lehnt Microsoft das alte Merkmal (v1, einfaches SHA-256) mit HTTP 403 ab.
 *
 * Portiert aus rany2/edge-tts, src/edge_tts/drm.py (generate_sec_ms_gec_v2), LGPL-3.0 –
 * https://github.com/rany2/edge-tts – in diesem GPL-3.0-Modul weitergegeben.
 * Alle Rechnungen modulo 2^32 (Kotlin-Int läuft genauso über wie Pythons „& 0xFFFFFFFF“).
 */
object EdgeSchluessel {
    const val TOKEN = "6A5AA1D4EAFF4E9FB37E23D68491D6F4"
    const val VERSION = "2-143.0.3650.75"
    private const val WIN_EPOCH = 11644473600.0

    private val INITIAL = intArrayOf(
        0x6A09E667, 0xBB67AE85.toInt(), 0x3C6EF372, 0xA54FF53A.toInt(),
        0x510E527F, 0x9B05688C.toInt(), 0x1F83D9AB, 0x5BE0CD19
    )
    private val STATE = intArrayOf(
        0xFD9FBEA2.toInt(), 0x91243CE7.toInt(), 0xBE499094.toInt(), 0xCD2E1E0A.toInt(),
        0x6C006F49, 0x04BD35AB, 0xFEB0A7E4.toInt(), 0x03EFFBD2
    )
    private val SCHEDULE = intArrayOf(
        0xEB24BF9E.toInt(), 0x1558691F, 0xA0C09EE2.toInt(), 0x0CFA32BA, 0xA622EE8C.toInt(), 0xD1DD9491.toInt(),
        0xC0DD25A0.toInt(), 0xF9E70AB6.toInt(), 0xF0C31573.toInt(), 0x7058CE4E, 0x7188E606, 0x00E5AB33,
        0xD258B060.toInt(), 0x72766564
    )
    private val K = longArrayOf(
        0x428A2F98, 0x71374491, 0xB5C0FBCF, 0xE9B5DBA5, 0x3956C25B, 0x59F111F1, 0x923F82A4, 0xAB1C5ED5,
        0xD807AA98, 0x12835B01, 0x243185BE, 0x550C7DC3, 0x72BE5D74, 0x80DEB1FE, 0x9BDC06A7, 0xC19BF174,
        0xE49B69C1, 0xEFBE4786, 0x0FC19DC6, 0x240CA1CC, 0x2DE92C6F, 0x4A7484AA, 0x5CB0A9DC, 0x76F988DA,
        0x983E5152, 0xA831C66D, 0xB00327C8, 0xBF597FC7, 0xC6E00BF3, 0xD5A79147, 0x06CA6351, 0x14292967,
        0x27B70A85, 0x2E1B2138, 0x4D2C6DFC, 0x53380D13, 0x650A7354, 0x766A0ABB, 0x81C2C92E, 0x92722C85,
        0xA2BFE8A1, 0xA81A664B, 0xC24B8B70, 0xC76C51A3, 0xD192E819, 0xD6990624, 0xF40E3585, 0x106AA070,
        0x19A4C116, 0x1E376C08, 0x2748774C, 0x34B0BCB5, 0x391C0CB3, 0x4ED8AA4A, 0x5B9CCA4F, 0x682E6FF3,
        0x748F82EE, 0x78A5636F, 0x84C87814, 0x8CC70208, 0x90BEFFFA, 0xA4506CEB, 0xBEF9A3F7, 0xC67178F2
    ).map { it.toInt() }.toIntArray()
    private const val ADJ = 0xC9DC06A7.toInt()
    private val K_BLOCK = K.copyOf().also { it[14] = ADJ }
    private const val SIGMA0_ADJ = 0x059C0B80
    private const val SIGMA1_ADJ = 0x000B92C0

    private val CS64_KOEFF = intArrayOf(
        0xE82E91B1.toInt(), 0x44DE24C6, 0x3BEB65BC, 0xC89C5933.toInt(), 0x8D1EC211.toInt(), 0x314EF5D5, 0xE92491B1.toInt(),
        0xF0A5B9D5.toInt(), 0x06064CF3, 0xDA79FA60.toInt(), 0xBED20560.toInt(), 0x89F9C9F8.toInt(), 0x35FA38C6, 0xCB49E3C6.toInt()
    )
    private val CS64_VERSATZ = intArrayOf(
        0xB32700D0.toInt(), 0x88DFF51D.toInt(), 0x29514038, 0xB328CBDF.toInt(), 0xD405B4D5.toInt(), 0x26E55F3C, 0x607801C6,
        0x82B2C1FB.toInt(), 0xFA51A3DA.toInt(), 0x207CC464, 0x3C3C74F3, 0xD2D14B61.toInt(), 0xBB04A2C1.toInt(), 0xC5626167.toInt()
    )
    private const val CS64_FAKTOR = 0x82893933.toInt()
    private const val CS64_ADJ0 = 0xF2F90B1A.toInt()
    private const val CS64_ADJ1 = 0x0B1A0000

    private fun rol16(v: Int) = Integer.rotateLeft(v, 16)
    private fun s0(x: Int) = Integer.rotateRight(x, 7) xor Integer.rotateRight(x, 18) xor (x ushr 3)
    private fun s1(x: Int) = Integer.rotateRight(x, 17) xor Integer.rotateRight(x, 19) xor (x ushr 10)
    private fun bs0(a: Int) = Integer.rotateRight(a, 2) xor Integer.rotateRight(a, 13) xor Integer.rotateRight(a, 22)
    private fun bs1(e: Int) = Integer.rotateRight(e, 6) xor Integer.rotateRight(e, 11) xor Integer.rotateRight(e, 25)

    private fun runden(st: IntArray, w: IntArray, erste: Int = 0): IntArray {
        var a = st[0]; var b = st[1]; var c = st[2]; var d = st[3]
        var e = st[4]; var f = st[5]; var g = st[6]; var h = st[7]
        val k = if (erste == 14) K_BLOCK else K
        for (i in erste until 64) {
            val t1 = h + bs1(e) + (g xor (e and (f xor g))) + k[i] + w[i]
            val t2 = bs0(a) + ((a and b) or (c and (a or b)))
            h = g; g = f; f = e; e = d + t1; d = c; c = b; b = a; a = t1 + t2
        }
        return intArrayOf(a, b, c, d, e, f, g, h)
    }

    private fun erweitern(w: IntArray, ab: Int = 16) {
        for (i in ab until 64) w[i] = s1(w[i - 2]) + w[i - 7] + s0(w[i - 15]) + w[i - 16]
    }

    private fun be(b: ByteArray, von: Int, n: Int): Int {
        var v = 0
        for (i in von until von + n) v = (v shl 8) or (b[i].toInt() and 0xFF)
        return v
    }

    private fun init(salz: ByteArray): IntArray {
        val w = IntArray(64)
        w[14] = be(salz, 0, 3)
        w[15] = be(salz, 3, 4)
        for (i in 16 until 30) {
            var v = SCHEDULE[i - 16]
            if (i - 2 >= 14) v += if (i == 16) s1(w[i - 2]) xor SIGMA1_ADJ else s1(w[i - 2])
            if (i - 7 >= 14) v += w[i - 7]
            if (i - 15 >= 14) v += if (i == 29) s0(w[i - 15]) xor SIGMA0_ADJ else s0(w[i - 15])
            w[i] = v
        }
        w[30] = s1(w[28]) + w[23] + s0(w[15]) + w[14] + ADJ - K[14]
        erweitern(w, 31)
        val r = runden(STATE, w, 14)
        return IntArray(8) { INITIAL[it] + r[it] }
    }

    private fun sha(daten: ByteArray): ByteArray {
        val laenge = 57L + daten.size
        val rest = daten.copyOfRange(7, daten.size)
        val null0 = Math.floorMod(55 - laenge, 64L).toInt()
        val p = java.io.ByteArrayOutputStream()
        p.write(rest); p.write(0x80); p.write(ByteArray(null0))
        val bits = laenge * 8
        for (s in 56 downTo 0 step 8) p.write(((bits ushr s) and 0xFF).toInt())
        val pad = p.toByteArray()
        var st = init(daten.copyOfRange(0, 7))
        var o = 0
        while (o < pad.size) {
            val w = IntArray(64)
            for (i in 0 until 16) w[i] = be(pad, o + i * 4, 4)
            erweitern(w)
            val r = runden(st, w)
            st = IntArray(8) { st[it] + r[it] }
            o += 64
        }
        val aus = ByteArray(32)
        for (i in 0 until 8) for (j in 0 until 4) aus[i * 4 + j] = (st[i] ushr (24 - 8 * j)).toByte()
        return aus
    }

    private fun le(b: ByteArray, von: Int): Int {
        var v = 0
        for (i in 3 downTo 0) v = (v shl 8) or (b.getOrElse(von + i) { 0 }.toInt() and 0xFF)
        return v
    }

    private fun cs64(daten: ByteArray, digest: ByteArray): Pair<Int, Int> {
        val ka = le(digest, 0) or 1
        val kb = le(digest, 4) or 1
        val faktoren = intArrayOf(ka * CS64_FAKTOR, kb * CS64_FAKTOR)
        val terme = ArrayList<Int>()
        val versatz = ArrayList<Int>()
        for (i in CS64_KOEFF.indices) {
            terme += CS64_KOEFF[i] * faktoren[i % 2]
            versatz += CS64_VERSATZ[i]
        }
        // Wörter (little endian) aus 0x00 + Daten, aufgefüllt auf gerade Anzahl
        val roh = byteArrayOf(0) + daten
        var anzahl = (roh.size + 3) / 4
        if (anzahl % 2 == 1) anzahl++
        for (i in 0 until anzahl) {
            val wort = le(roh, i * 4)
            var term = wort * (if (i % 2 == 0) ka else kb)
            var off = rol16(wort) * (if (i % 2 == 0) 0xEF0569FB.toInt() else 0xC31713DB.toInt())
            if (i == 0) {
                term += CS64_ADJ0 * faktoren[0]
                off += CS64_ADJ1
            }
            terme += term
            versatz += off
        }
        var swapAcc = 0; var swapLast = 0; var state = 0; var acc = 0
        var i = 0
        while (i < terme.size) {
            val x = terme[i]; val y = terme[i + 1]
            var t = rol16(versatz[i] + x)
            var q = t * 0x76F50F34
            swapAcc += rol16(q) * 0xC3EFEA97.toInt() + q
            t = rol16(versatz[i + 1] + y)
            q = t * 0x1881CE3C
            swapLast = rol16(q) * 0x35BD1EC9 + q
            swapAcc += swapLast

            state = state * ka + x
            state = rol16(state) * 0xCF98B111.toInt()
            state = rol16(state) * 0x87085B9F.toInt()
            state = rol16(state) * 0x12CEB96D
            state = rol16(state) * 0x257E1D83
            acc += state
            t = state * kb + y
            t = rol16(t) * 0xA27416F5.toInt()
            t = rol16(t) * 0xD38396FF.toInt()
            state = rol16(rol16(t) * 0x7C932B89) * 0xBFA49F69.toInt()
            acc += state
            i += 2
        }
        return (swapLast xor state) to (swapAcc xor acc)
    }

    private fun hexLe(v: Int) = (0 until 4).joinToString("") { "%02X".format((v ushr (8 * it)) and 0xFF) }

    /** Merkmal für [unix] Sekunden (mit Uhr-Korrektur), Format „<16 hex>-<64 hex>“ */
    fun v2(unix: Double): String {
        var t = unix + WIN_EPOCH
        t -= t % 300
        t *= 1e9 / 100
        val eingabe = (BigDecimal(t).toBigInteger().toString() + TOKEN).toByteArray(Charsets.US_ASCII)
        val d = sha(eingabe)
        val (a, b) = cs64(eingabe, d)
        return hexLe(a) + hexLe(b) + "-" + d.joinToString("") { "%02X".format(it) }
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/video/Konto.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/video/Konto.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip.video

import android.content.Context
import android.content.SharedPreferences
import android.security.keystore.KeyGenParameterSpec
import android.security.keystore.KeyProperties
import android.util.Base64
import java.security.KeyStore
import java.security.MessageDigest
import javax.crypto.Cipher
import javax.crypto.KeyGenerator
import javax.crypto.SecretKey
import javax.crypto.spec.GCMParameterSpec

/**
 * Einstellungen und Anmeldung des Moduls.
 * Cookies (Konto und Captcha) liegen verschlüsselt nur hier – AI Snip sieht sie nie.
 * Standard: ohne Konto. Das Konto wird nur bei einer YouTube-Sperre benutzt und alle 2 Stunden
 * wieder abgeschaltet, sobald es ohne klappt.
 */
object Konto {
    private lateinit var sp: SharedPreferences
    @Volatile
    private var kontoCookies = ""
    @Volatile
    private var captchaCookies = ""

    fun init(ctx: Context) {
        if (::sp.isInitialized) return
        sp = ctx.applicationContext.getSharedPreferences("einst", Context.MODE_PRIVATE)
        kontoCookies = Tresor.auf(sp.getString("konto", "") ?: "")
        captchaCookies = Tresor.auf(sp.getString("captcha", "") ?: "")
    }

    /** Stufe 1: bei einer Sperre über Mobilfunk versuchen (Datenvolumen!) */
    var mobilVersuch: Boolean
        get() = sp.getBoolean("mobil", true)
        set(v) = sp.edit().putBoolean("mobil", v).apply()

    /** Konto hinterlegt? */
    val da: Boolean get() = kontoCookies.contains("SAPISID=")

    /** Wird das Konto gerade benutzt (wegen einer Sperre)? */
    var aktiv: Boolean
        get() = sp.getBoolean("aktiv", false) && da
        set(v) = sp.edit().putBoolean("aktiv", v).putLong("aktivSeit", if (v) System.currentTimeMillis() else 0L).apply()

    val aktivSeit: Long get() = sp.getLong("aktivSeit", 0L)

    /** Hat YouTube auch mit Konto gesperrt: 30 Minuten Ruhe, damit das Konto nicht auffällt */
    var ruheBis: Long
        get() = sp.getLong("ruheBis", 0L)
        set(v) = sp.edit().putLong("ruheBis", v).apply()

    var letzteProbe: Long
        get() = sp.getLong("probe", 0L)
        set(v) = sp.edit().putLong("probe", v).apply()

    /** 1.20: Bis dahin zuerst über Mobilfunk fragen – im WLAN hat YouTube gerade gesperrt, sonst kostet jedes Video erst einen Fehlversuch */
    var mobilZuerstBis: Long
        get() = sp.getLong("mobilZuerst", 0L)
        set(v) = sp.edit().putLong("mobilZuerst", v).apply()

    /** 1.20: Wann das Fenster zuletzt eine Sperre wirklich gelöst hat – AI Snip startet das Video danach von selbst */
    var freigabeUm: Long
        get() = sp.getLong("freigabe", 0L)
        set(v) = sp.edit().putLong("freigabe", v).commit().let { }

    /** 1.21: Womit die letzte Sperre umgangen wurde („mobil“ oder „seite“) – das kommt beim nächsten Mal zuerst */
    var letzterWeg: String
        get() = sp.getString("letzterWeg", "") ?: ""
        set(v) = sp.edit().putString("letzterWeg", v).apply()

    /** 1.20: Adresse der Google-Prüfung („…/sorry/…“), falls YouTube dorthin umgeleitet hat */
    @Volatile
    var pruefSeite = ""

    /** Letzter Fehler (für die Statusseite): bot · captcha · netz … */
    var letzterFehler: String
        get() = sp.getString("fehler", "") ?: ""
        set(v) = sp.edit().putString("fehler", v).apply()

    fun kontoSpeichern(cookies: String) {
        kontoCookies = cookies
        sp.edit().putString("konto", Tresor.zu(cookies)).apply()
    }

    fun captchaSpeichern(cookies: String) {
        captchaCookies = cookies
        sp.edit().putString("captcha", Tresor.zu(cookies)).apply()
    }

    val captcha: String get() = captchaCookies
    val konto: String get() = kontoCookies

    /** 1.20: nur die Freigabe, ohne Anmelde-Cookies – sonst liefe das Konto ständig mit statt nur bei einer Sperre */
    fun ohneAnmeldung(cookies: String): String = cookies.split(';').map { it.trim() }.filter { c ->
        val n = c.substringBefore('=')
        n.isNotEmpty() && n !in ANMELDUNG && !n.contains("PSID") && !n.contains("PAPISID")
    }.joinToString("; ")
    private val ANMELDUNG = setOf("SID", "HSID", "SSID", "APISID", "SAPISID", "SIDCC", "LOGIN_INFO")

    /** Abmelden & löschen */
    fun abmelden() {
        kontoCookies = ""
        sp.edit().remove("konto").putBoolean("aktiv", false).apply()
        try {
            android.webkit.CookieManager.getInstance().removeAllCookies(null)
        } catch (_: Exception) {
        }
    }

    private fun wert(cookies: String, name: String) =
        cookies.split(';').map { it.trim() }.firstOrNull { it.startsWith("$name=") }?.substringAfter('=') ?: ""

    /** Zusätzliche Kopfzeilen für YouTube-Anfragen (Captcha immer, Konto nur wenn aktiv) */
    fun kopf(url: String): Map<String, String> {
        if (!::sp.isInitialized) return emptyMap()
        val host = try {
            java.net.URI(url).host ?: ""
        } catch (_: Exception) {
            ""
        }
        if (!host.endsWith("youtube.com")) return emptyMap()
        val teile = mutableListOf<String>()
        if (captchaCookies.isNotBlank()) teile += captchaCookies
        val mitKonto = aktiv
        if (mitKonto) teile += kontoCookies
        if (teile.isEmpty()) return emptyMap()
        val kopf = mutableMapOf("Cookie" to teile.joinToString("; "))
        if (mitKonto) {
            val sapisid = wert(kontoCookies, "SAPISID").ifBlank { wert(kontoCookies, "__Secure-3PAPISID") }
            if (sapisid.isNotBlank()) {
                val zeit = System.currentTimeMillis() / 1000
                val hash = MessageDigest.getInstance("SHA-1").digest("$zeit $sapisid https://www.youtube.com".toByteArray())
                    .joinToString("") { "%02x".format(it) }
                kopf["Authorization"] = "SAPISIDHASH ${zeit}_$hash"
                kopf["X-Origin"] = "https://www.youtube.com"
                kopf["X-Goog-AuthUser"] = "0"
            }
        }
        return kopf
    }
}

/** Verschlüsselung mit einem Schlüssel aus dem Android-Keystore (verlässt das Gerät nie) */
object Tresor {
    private const val NAME = "aisnip_video_tresor"

    private fun schluessel(): SecretKey {
        val ks = KeyStore.getInstance("AndroidKeyStore").apply { load(null) }
        (ks.getEntry(NAME, null) as? KeyStore.SecretKeyEntry)?.let { return it.secretKey }
        val gen = KeyGenerator.getInstance(KeyProperties.KEY_ALGORITHM_AES, "AndroidKeyStore")
        gen.init(
            KeyGenParameterSpec.Builder(NAME, KeyProperties.PURPOSE_ENCRYPT or KeyProperties.PURPOSE_DECRYPT)
                .setBlockModes(KeyProperties.BLOCK_MODE_GCM)
                .setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE)
                .build()
        )
        return gen.generateKey()
    }

    fun zu(text: String): String = try {
        if (text.isEmpty()) "" else {
            val c = Cipher.getInstance("AES/GCM/NoPadding")
            c.init(Cipher.ENCRYPT_MODE, schluessel())
            Base64.encodeToString(c.iv, Base64.NO_WRAP) + ":" + Base64.encodeToString(c.doFinal(text.toByteArray()), Base64.NO_WRAP)
        }
    } catch (_: Exception) {
        ""
    }

    fun auf(text: String): String = try {
        if (!text.contains(':')) "" else {
            val (iv, daten) = text.split(':', limit = 2)
            val c = Cipher.getInstance("AES/GCM/NoPadding")
            c.init(Cipher.DECRYPT_MODE, schluessel(), GCMParameterSpec(128, Base64.decode(iv, Base64.NO_WRAP)))
            String(c.doFinal(Base64.decode(daten, Base64.NO_WRAP)))
        }
    } catch (_: Exception) {
        ""
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/video/Laden.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/video/Laden.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip.video

import android.content.Context
import android.net.ConnectivityManager
import android.net.Network
import android.net.NetworkCapabilities
import android.net.NetworkRequest
import org.schabi.newpipe.extractor.downloader.Downloader
import org.schabi.newpipe.extractor.downloader.Request
import org.schabi.newpipe.extractor.downloader.Response
import org.schabi.newpipe.extractor.exceptions.ReCaptchaException
import java.net.HttpURLConnection
import java.net.URL
import java.util.concurrent.CountDownLatch
import java.util.concurrent.TimeUnit

/** Browser-Kennung für Anfragen ohne eigene Kennung (die Bibliothek setzt für YouTube-Clients meist ihre eigene) */
const val UA = "Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:140.0) Gecko/20100101 Firefox/140.0"

/**
 * Lädt alles für die NewPipe-Bibliothek – ohne Werbung, ohne Tracker.
 * Bei einer Sperre: über Mobilfunk ([Netz.mobil]) und/oder mit Captcha-/Konto-Cookies ([Konto.kopf]).
 */
class Laden : Downloader() {
    override fun execute(request: Request): Response {
        val url = request.url()
        val ziel = URL(url)
        // 🛡 1.25: über die Weiterleitung von AI Snip (Proxy des Nutzers) – dann nie über Mobilfunk und nie mit dem Google-Konto
        val umleitung = Umleitung.port.get() ?: 0
        val con = (if (umleitung > 0) ziel.openConnection(java.net.Proxy(java.net.Proxy.Type.HTTP, java.net.InetSocketAddress("127.0.0.1", umleitung)))
        else Netz.mobil?.openConnection(ziel) ?: ziel.openConnection()) as HttpURLConnection
        con.requestMethod = request.httpMethod()
        con.connectTimeout = 15_000
        con.readTimeout = 30_000
        con.instanceFollowRedirects = true
        con.setRequestProperty("User-Agent", UA)
        // gzip macht Android selbst, wenn wir es nicht ausdrücklich anfordern
        request.headers().forEach { (k, werte) ->
            if (k.equals("Accept-Encoding", ignoreCase = true)) return@forEach
            con.setRequestProperty(k, werte.joinToString(", "))
        }
        // 🇩🇪 1.16: Sprache Deutsch bei JEDER Anfrage – sonst liefert YouTube Kanal-Titel teils automatisch übersetzt (englisch)
        // 🌍 1.19: Sprache aus AI Snip (App-Sprache) statt fest Deutsch
        if (con.getRequestProperty("Accept-Language").isNullOrBlank()) con.setRequestProperty("Accept-Language", Sprache.acceptLanguage())
        // Konto/Captcha-Cookies ERGÄNZEN – die eigenen Cookies der Bibliothek (z. B. Zustimmung) bleiben erhalten
        (if (umleitung > 0) emptyMap<String, String>() else Konto.kopf(url)).forEach { (k, v) ->
            val alt = if (k.equals("Cookie", ignoreCase = true)) con.getRequestProperty("Cookie") else null
            con.setRequestProperty(k, if (alt.isNullOrBlank()) v else "$alt; $v")
        }
        // 🌍 1.19: ERST NACH den Konto-Cookies die Sprache festlegen – sonst gewann das PREF des Google-Kontos (z. B. hl=en)
        // und YouTube zeigte automatisch übersetzte Titel (z. B. NIUS auf Englisch)
        if (url.contains("youtube.com") || url.contains("youtu.be")) {
            con.setRequestProperty("Cookie", Sprache.prefSetzen(con.getRequestProperty("Cookie").orEmpty()))
        }
        val daten = request.dataToSend()
        if (daten != null) {
            con.doOutput = true
            con.outputStream.use { it.write(daten) }
        }
        val code = con.responseCode
        if (code == 429) {
            con.disconnect()
            throw ReCaptchaException("reCaptcha Challenge requested", url)
        }
        val text = try {
            (if (code >= 400) con.errorStream else con.inputStream)?.use { it.readBytes().toString(Charsets.UTF_8) }
        } catch (_: Exception) {
            null
        }
        val kopf = con.headerFields.filterKeys { it != null }.mapKeys { it.key!! }
        val zuletzt = con.url.toString()
        // YouTube leitet bei Sperren auf google.com/sorry/ um → wie 429 behandeln
        if (zuletzt.contains("google.com/sorry") && umleitung == 0) Konto.pruefSeite = zuletzt
        if (zuletzt.contains("google.com/sorry")) throw ReCaptchaException("reCaptcha Challenge requested", zuletzt)
        return Response(code, con.responseMessage ?: "", kopf, text, zuletzt)
    }
}

/** 🛡 1.25: Port der Weiterleitung in AI Snip für die laufende Anfrage (0 = direkt) */
object Umleitung {
    val port = InheritableThreadLocal<Int?>()
    fun an() = (port.get() ?: 0) > 0
}

/** Mobilfunk statt WLAN für einzelne Anfragen (andere Internet-Adresse = YouTube-Sperre oft weg) */
object Netz {
    @Volatile
    var mobil: Network? = null
        private set

    fun imWlan(ctx: Context): Boolean {
        val cm = ctx.getSystemService(ConnectivityManager::class.java) ?: return false
        val c = cm.getNetworkCapabilities(cm.activeNetwork) ?: return false
        return c.hasTransport(NetworkCapabilities.TRANSPORT_WIFI) || c.hasTransport(NetworkCapabilities.TRANSPORT_ETHERNET)
    }

    /** 1.20: gerade kein Mobilfunk (Daten aus, Flugmodus) → eine Minute nicht wieder 8 s darauf warten */
    @Volatile
    private var keinNetzBis = 0L
    fun nochmalSuchen() { keinNetzBis = 0L }

    /** [block] über Mobilfunk ausführen – null, wenn kein Mobilfunk verfügbar ist */
    @Synchronized
    fun <T> mitMobil(ctx: Context, block: () -> T): T? {
        if (System.currentTimeMillis() < keinNetzBis) return null
        val cm = ctx.getSystemService(ConnectivityManager::class.java) ?: return null
        val anfrage = NetworkRequest.Builder()
            .addTransportType(NetworkCapabilities.TRANSPORT_CELLULAR)
            .addCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET)
            .build()
        val warten = CountDownLatch(1)
        var gefunden: Network? = null
        val rueckruf = object : ConnectivityManager.NetworkCallback() {
            override fun onAvailable(network: Network) {
                gefunden = network
                warten.countDown()
            }
        }
        return try {
            cm.requestNetwork(anfrage, rueckruf)
            if (!warten.await(8, TimeUnit.SECONDS)) {
                keinNetzBis = System.currentTimeMillis() + 60_000L
                return null
            }
            mobil = gefunden
            block()
        } finally {
            mobil = null
            try {
                cm.unregisterNetworkCallback(rueckruf)
            } catch (_: Exception) {
            }
        }
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/video/LandRegeln.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/video/LandRegeln.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip.video

/**
 * 🌍 1.26: Ländersperre erkennen – ohne Android (Test: tools/LandRegelnTest.kt in AI Snip).
 * Die Bibliothek erkennt sie nur an englischen Meldungen; auf Deutsch hieß es bloß „nicht verfügbar“. Darum die Videoseite auf Englisch lesen.
 */
object LandRegeln {
    /** [gesperrt] = YouTube nennt das Land als Grund · [frei] = Länder, in denen das Video läuft (leer = nicht angegeben) */
    data class Stand(val gesperrt: Boolean, val frei: List<String>)

    private val GRUND = Regex("(in|from) (your|this) (country|region|location)|on copyright grounds in your|blocked it (in|from) your|not available in your|in (deinem|ihrem|diesem) land|in (deiner|ihrer) region", RegexOption.IGNORE_CASE)

    fun lesen(html: String): Stand {
        val i = html.indexOf("\"playabilityStatus\"")
        if (i < 0) return Stand(false, emptyList())
        val teil = html.substring(i, minOf(html.length, i + 6_000))
        val status = Regex("\"status\"\\s*:\\s*\"([A-Z_]+)\"").find(teil)?.groupValues?.get(1).orEmpty()
        // nur bis zum Ende dieses Abschnitts, sonst zählen Texte aus der Beschreibung mit
        val ende = Regex("\"(streamingData|videoDetails|microformat|playbackTracking|captions)\"\\s*:").find(teil)?.range?.first ?: teil.length
        val frei = Regex("\"availableCountries\"\\s*:\\s*\\[([^\\]]*)]").find(html)?.groupValues?.get(1)?.let { l -> Regex("\"([A-Z]{2})\"").findAll(l).map { it.groupValues[1] }.toList() }.orEmpty()
        return Stand(status != "OK" && status.isNotEmpty() && GRUND.containsMatchIn(teil.substring(0, ende)), frei)
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/video/Schnittstelle.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/video/Schnittstelle.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip.video

import android.content.ContentProvider
import android.content.ContentValues
import android.database.Cursor
import android.net.Uri
import android.os.Bundle

/**
 * Die Tür für AI Snip (nur mit demselben Signierschlüssel, siehe Manifest).
 * Aufruf: contentResolver.call("content://com.mishkarockheart.aisnip.video", methode, arg, extras)
 *
 *  - "info"              → Stand (Version, Konto, letzter Fehler)
 *  - "suche"   arg=Text  → Treffer (extras: "max", ab 1.7 "zeit" = h/d/w/m/y für das Upload-Datum)
 *  - "streams" arg=URL   → Videoadressen, Ton, Untertitel, Kapitel
 *  - "test"              → Selbsttest mit einem Test-Video
 *  - "weiter"  arg=Merkmal → nächste Seite (Suche/Kanal) – ab API 2
 *  - "aehnlich" arg=URL   → ähnliche Videos – ab API 2
 *  - "kanal"   arg=URL    → neueste Videos eines Kanals – ab API 2
 *  - "vorschlaege" arg=Text → Suchvorschläge – ab API 2
 *  - "kommentare" arg=URL → erste Seite Kommentare (+ "weiter"; Antworten je Kommentar über "weiter") – ab 1.3
 *  - "chat"    arg=JSON   → Live-Chat mitlesen ({url} beginnen, dann {weiter, replay, ms, …}) – ab 1.3
 *  - "edge"    arg=Unix-Sekunden → Sec-MS-GEC v2 für die kostenlosen Microsoft-Stimmen – ab 1.2
 *  - "mobil"   arg=an/aus → Stufe 1 (Mobilfunk bei Sperre) schalten
 *  - "zuschauer" arg=URL  → aktuelle Zuschauerzahl eines Livestreams – ab 1.11 (API 6)
 *  - "suche" extras "filter" = JSON (zeit, laenge, art, sort, hd, k4, untertitel, kategorie) → kombinierte Filter,
 *    Kanal-Treffer „kanaele“, 🎵 Musik mit „alben“ – ab 1.12 (API 7)
 *  - "playlist" arg=URL   → alle Titel einer Playlist / eines Albums (+ "weiter") – ab 1.12 (API 7)
 *
 *  - ab 1.20 (API 8): „info“ meldet „freigabe“ (Zeit der letzten gelösten Sperre), Fehler tragen „wege“ (was versucht wurde);
 *    Fenster [Anmelden] mit art=captcha und url=<gesperrtes Video>
 *  - ab 1.21 (API 9): „streams“ kommt bei einer Sperre über die unsichtbare YouTube-Seite: netz=seite, weg=handy/rechner, nur „hls“ oder „kombi“;
 *    extras „ohne“ = weg, dessen Adresse nicht ging. „captcha“ = Google verlangt wirklich ein Captcha. „aehnlich“ meldet netz=suche während einer Sperre
 *
 *  - ab 1.24 (API 10): „kanal“ mit extras „reiter“ (videos, lives, shorts, playlists, podcasts, suche), „p“ und „text“; Antwort dazu „reiter“, „sortierung“, „listen“
 *
 *  - ab 1.25 (API 11): extras „proxy“ (Port auf 127.0.0.1) = diese Anfrage über den Proxy des Nutzers, ohne Konto und ohne Ausweichwege; „streams“ meldet dann netz=proxy
 *
 *  - ab 1.26 (API 12): Fehler „land“ = in diesem Land gesperrt (auch auf Deutsch erkannt), dazu „laender“ = Länder, in denen das Video frei ist
 *
 *  - ab 1.27: „hoehe“ ist überall die kurze Seite („1080p“ = 1920×1080 oder 1080×1920), „video“ enthält damit auch bei Shorts alle Größen bis 1080p
 *
 *  - ab 1.28: „streams“ nennt unter „videoHoch“ alles über 1080p (1440p, 4K, 8K; VP9 oder AV1) mit fertigem Manifest für den Player
 *
 * Antwort: Bundle mit "json" (siehe [Werk]). Läuft blockierend – AI Snip ruft im Hintergrund auf.
 */
class Schnittstelle : ContentProvider() {
    override fun onCreate(): Boolean = true

    override fun call(method: String, arg: String?, extras: Bundle?): Bundle {
        val json = try {
            Werk.init(context!!)
            // 🌍 1.19: App-Sprache von AI Snip (ältere AI-Snip-Versionen schicken nichts → Deutsch)
            Sprache.setzen(extras?.getString("hl"), extras?.getString("gl"))
            // 🛡 1.25: „proxy“ = Port der Weiterleitung auf diesem Handy (nur 127.0.0.1)
            Umleitung.port.set((extras?.getInt("proxy", 0) ?: 0).takeIf { it in 1024..65535 })
            when (method) {
                "info" -> Werk.info()
                "suche" -> Werk.suche(
                    arg.orEmpty(), (extras?.getInt("max", 20) ?: 20).coerceIn(1, 50),
                    extras?.getString("zeit").orEmpty(), extras?.getString("filter").orEmpty()
                )
                // 1.12: 💿 alle Titel einer Playlist / eines Albums
                "playlist" -> Werk.playlist(arg.orEmpty())
                // 1.21: „ohne“ = Fassungen der unsichtbaren Seite, deren Adresse der Player abgelehnt hat
                "streams" -> Werk.streams(arg.orEmpty(), extras?.getString("ohne").orEmpty().split(',').filter { it.isNotBlank() }.toSet())
                "test" -> Werk.test()
                "weiter" -> Werk.weiter(arg.orEmpty())
                "aehnlich" -> Werk.aehnlich(arg.orEmpty())
                "kanal" -> Werk.kanal(arg.orEmpty(), extras?.getString("reiter").orEmpty(), extras?.getString("p").orEmpty(), extras?.getString("text").orEmpty())
                "vorschlaege" -> Werk.vorschlaege(arg.orEmpty())
                // 1.3: Kommentare (weitere Seiten/Antworten über "weiter") und Live-Chat
                "kommentare" -> Werk.kommentare(arg.orEmpty())
                "chat" -> Chat.rufe(arg ?: "{}")
                // 1.11: 👥 aktuelle Zuschauerzahl eines Livestreams
                "zuschauer" -> Chat.zuschauer(arg.orEmpty())
                // 1.2: Zugangsmerkmal für die kostenlosen Microsoft-Stimmen (arg = Unix-Sekunden)
                "edge" -> org.json.JSONObject().put("ok", true)
                    .put("gec", EdgeSchluessel.v2(arg?.toDoubleOrNull() ?: (System.currentTimeMillis() / 1000.0)))
                    .put("version", EdgeSchluessel.VERSION)
                "mobil" -> {
                    Konto.mobilVersuch = arg == "an"
                    Werk.info()
                }
                else -> throw Werk.Fehler("unbekannt", "Unbekannte Anfrage: $method")
            }
        } catch (e: Throwable) {
            Werk.fehlerJson(e)
        } finally {
            Umleitung.port.remove()
        }
        return Bundle().apply { putString("json", json.toString()) }
    }

    override fun query(uri: Uri, p: Array<out String>?, s: String?, a: Array<out String>?, o: String?): Cursor? = null
    override fun getType(uri: Uri): String? = null
    override fun insert(uri: Uri, values: ContentValues?): Uri? = null
    override fun delete(uri: Uri, s: String?, a: Array<out String>?): Int = 0
    override fun update(uri: Uri, values: ContentValues?, s: String?, a: Array<out String>?): Int = 0
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/video/SeitenRegeln.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/video/SeitenRegeln.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip.video

/** 1.21: Regeln für die unsichtbare YouTube-Seite und die Ruhe während einer Sperre (reines Kotlin, Test: SeitenRegelnTest.kt im Ordner tools von AI Snip) */
object SeitenRegeln {
    enum class Adresse { HLS, DATEI, FALSCH }

    /**
     * Gehört die abgefangene Adresse wirklich zu diesem Video? [hls] = Adresse aus den Angaben der Seite, [dauer] = Länge in Sekunden (0 = unbekannt/live).
     * Werbevideos haben eine andere Kennung bzw. Länge.
     */
    fun adresse(a: String, hls: String, dauer: Long): Adresse {
        val host = a.substringAfter("://", "").substringBefore('/').substringBefore('?')
        if (!host.endsWith(".googlevideo.com") && !host.endsWith(".youtube.com")) return Adresse.FALSCH
        if (a.contains("/manifest/hls") || a.contains(".m3u8")) {
            val id = kennung(a)
            return if (hls.isBlank() || id.isBlank() || id == kennung(hls)) Adresse.HLS else Adresse.FALSCH
        }
        if (!a.contains("/videoplayback") || a.contains("sabr=1")) return Adresse.FALSCH
        val d = Regex("[?&/]dur[=/]([\\d.]+)").find(a)?.groupValues?.get(1)?.toDoubleOrNull()
        return if (d != null && dauer > 0 && kotlin.math.abs(d - dauer) > 5) Adresse.FALSCH else Adresse.DATEI
    }

    /** „…/id/4f3a….1/…“ → 4f3a… */
    private fun kennung(a: String) = Regex("/id/([^/]+)").find(a)?.groupValues?.get(1)?.substringBefore('.').orEmpty()

    /** 1.22: ein Raster kleiner Vorschaubilder für die Zeitleiste */
    data class Raster(val urls: List<String>, val w: Int, val h: Int, val x: Int, val y: Int, val anzahl: Int, val dauer: Long)

    /** „https://…$L/$N.jpg?…|breit#hoch#anzahl#spalten#zeilen#ms#name#sigh|…“ → Raster (gleiche Rechnung wie NewPipe) */
    fun raster(angabe: String): List<Raster> {
        val teile = angabe.split('|')
        return teile.drop(1).mapIndexedNotNull { i, t ->
            val p = t.split('#')
            if (p.size != 8) return@mapIndexedNotNull null
            val z = p.take(6).map { it.toIntOrNull() ?: 0 }
            if (z.any { it <= 0 }) return@mapIndexedNotNull null
            val u = teile[0].replace("\$L", i.toString()).replace("\$N", p[6]) + "&sigh=" + p[7]
            val je = z[3] * z[4]
            Raster(if ("\$M" in u) (0 until (z[2] + je - 1) / je).map { u.replace("\$M", it.toString()) } else listOf(u), z[0], z[1], z[3], z[4], z[2], z[5].toLong())
        }
    }

    /** Ein Satz fürs Protokoll */
    fun bericht(weg: String, status: String, grund: String, was: String, ms: Long): String =
        "$weg: " + listOf(status.ifBlank { "keine Antwort" }, grund.take(80), was, "%.1f s".format(java.util.Locale.GERMANY, ms / 1000.0)).filter { it.isNotBlank() }.joinToString(", ")
}

/**
 * Ruhe während einer Sperre: Der normale Weg wird nur nach 2, 5, 10 und 15 Minuten und danach alle 15 Minuten neu versucht – mit genau einer Anfrage.
 * Jede weitere Anfrage hält die Sperre nur am Leben.
 */
class SperrPlan(private val uhr: () -> Long) {
    var seit = 0L
        private set
    var probeUm = 0L
        private set

    @get:Synchronized
    val gesperrt: Boolean get() = seit > 0L

    /** Darf der normale Weg jetzt gefragt werden? Belegt den Termin gleich – zwei gleichzeitige Abrufe ergeben nur eine Anfrage */
    @Synchronized
    fun darf(): Boolean {
        if (seit == 0L) return true
        val jetzt = uhr()
        if (jetzt < probeUm) return false
        probeUm = naechste(jetzt)
        return true
    }

    @Synchronized
    fun zu() {
        val jetzt = uhr()
        if (seit == 0L) seit = jetzt
        probeUm = naechste(jetzt)
    }

    @Synchronized
    fun frei() { seit = 0L; probeUm = 0L }

    private fun naechste(jetzt: Long): Long = STUFEN.map { seit + it * MIN }.firstOrNull { it > jetzt + MIN / 2 } ?: (jetzt + 15 * MIN)

    private companion object {
        const val MIN = 60_000L
        val STUFEN = longArrayOf(2, 5, 10, 15)
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/video/SeitenWeg.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/video/SeitenWeg.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip.video

import android.annotation.SuppressLint
import android.content.Context
import android.os.Handler
import android.os.Looper
import android.view.View
import android.webkit.CookieManager
import android.webkit.JavascriptInterface
import android.webkit.RenderProcessGoneDetail
import android.webkit.WebResourceRequest
import android.webkit.WebResourceResponse
import android.webkit.WebView
import android.webkit.WebViewClient
import androidx.webkit.WebSettingsCompat
import androidx.webkit.WebViewCompat
import androidx.webkit.WebViewFeature
import org.json.JSONArray
import org.json.JSONObject
import java.io.ByteArrayInputStream
import java.util.concurrent.CountDownLatch
import java.util.concurrent.TimeUnit

/**
 * 1.21: Der Weg, der auch während einer Sperre geht: Die normale YouTube-Seite läuft unsichtbar (mit der Anmeldung aus dem Fenster) und rechnet die
 * Videoadresse selbst aus. „seite.js“ fängt sie ab, bevor etwas abgespielt wird – das Video läuft ganz normal in AI Snip.
 * Zwei Fassungen der Seite: „handy“ (iPhone-Seite, spielt HLS von Haus aus) und „rechner“ (Safari am Mac).
 */
object SeitenWeg {
    private enum class Art(val kurz: String, val adresse: String, val kennung: String, val breit: Int, val hoch: Int) {
        HANDY(
            "handy", "https://m.youtube.com/watch?v=",
            "Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.0 Mobile/15E148 Safari/604.1", 430, 932
        ),
        RECHNER(
            "rechner", "https://www.youtube.com/watch?v=",
            "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.0 Safari/605.1.15", 1366, 820
        )
    }

    class Ergebnis(val json: JSONObject?, val bericht: String)

    private val haupt = Handler(Looper.getMainLooper())
    private const val HOECHSTENS_MS = 20_000L
    /** so lange auf die fertige Adresse warten, wenn die Seite selbst schon eine HLS-Adresse nennt */
    private const val NACHFRIST_MS = 6_000L
    /** was zuletzt ging, zuerst */
    @Volatile
    private var zuletzt = Art.HANDY

    fun id(url: String): String? = Regex("(?:v=|youtu\\.be/|shorts/|embed/|live/)([\\w-]{11})").find(url)?.groupValues?.get(1)

    /** Läuft blockierend (nie auf dem Haupt-Thread). [ohne] = Fassungen, deren Adresse der Player gerade abgelehnt hat */
    @Synchronized
    fun holen(ctx: Context, url: String, ohne: Set<String> = emptySet()): Ergebnis {
        val id = id(url) ?: return Ergebnis(null, "Seite: keine Video-Kennung")
        if (Looper.myLooper() == Looper.getMainLooper()) return Ergebnis(null, "Seite: falscher Thread")
        val berichte = ArrayList<String>()
        for (art in Art.entries.sortedBy { it != zuletzt }) {
            if (art.kurz in ohne) { berichte += art.kurz + ": Adresse ging nicht"; continue }
            val v = Versuch(ctx.applicationContext, art, id)
            val o = try { v.los() } catch (e: Throwable) { v.fehler = e.javaClass.simpleName; null }
            berichte += v.bericht(o)
            if (o != null) { zuletzt = art; return Ergebnis(o, berichte.joinToString(" · ")) }
        }
        return Ergebnis(null, berichte.joinToString(" · "))
    }

    private class Versuch(val ctx: Context, val art: Art, val id: String) {
        private val fertig = CountDownLatch(1)
        private val start = System.currentTimeMillis()
        private var web: WebView? = null
        @Volatile private var daten: JSONObject? = null
        @Volatile private var hls = ""
        @Volatile private var datei = ""
        @Volatile private var umleitung = ""
        @Volatile var fehler = ""

        fun los(): JSONObject? {
            haupt.post { try { bauen() } catch (e: Throwable) { fehler = e.javaClass.simpleName; fertig.countDown() } }
            try {
                fertig.await(HOECHSTENS_MS, TimeUnit.MILLISECONDS)
            } finally {
                haupt.post { try { web?.stopLoading(); web?.loadUrl("about:blank"); web?.destroy() } catch (_: Throwable) { }; web = null }
            }
            val d = daten ?: return null
            // keine fertige Adresse abgefangen: die aus den Angaben der Seite versuchen
            val h = hls.ifBlank { if (datei.isBlank()) d.optString("hls") else "" }
            if (h.isBlank() && datei.isBlank()) return null
            return alsJson(d, h, datei)
        }

        fun bericht(o: JSONObject?): String {
            val d = daten
            val was = when {
                fehler.isNotBlank() -> fehler
                umleitung.isNotBlank() -> "umgeleitet nach $umleitung"
                hls.isNotBlank() -> "HLS vom Player"
                datei.isNotBlank() -> "MP4 vom Player"
                o != null -> "HLS aus der Seite"
                d != null && d.optString("status") == "OK" -> "keine Adresse (" + d.optInt("formate") + " Formate, " + d.optInt("offen") + " offen" + (if (d.optBoolean("sabr")) ", sabr" else "") + ")"
                else -> ""
            }
            return SeitenRegeln.bericht(art.kurz, d?.optString("status").orEmpty(), if (d?.optString("status") == "OK") "" else d?.optString("grund").orEmpty(), was, System.currentTimeMillis() - start)
        }

        /** Meldungen aus „seite.js“ */
        private inner class Bruecke {
            @JavascriptInterface
            fun melde(text: String) {
                val j = try { JSONObject(text) } catch (_: Exception) { return }
                when (j.optString("art")) {
                    "umleitung" -> { umleitung = j.optString("wohin"); fertig.countDown() }
                    "daten" -> {
                        if (j.optString("id").let { it.isNotBlank() && it != id }) return
                        daten = j
                        if (j.optString("status") != "OK") fertig.countDown()
                        else if (j.optString("hls").isNotBlank()) haupt.postDelayed({ fertig.countDown() }, NACHFRIST_MS)
                    }
                    "adresse" -> {
                        val a = j.optString("adresse")
                        val d = daten ?: return
                        when (SeitenRegeln.adresse(a, d.optString("hls"), if (d.optBoolean("live")) 0L else d.optLong("dauer"))) {
                            SeitenRegeln.Adresse.HLS -> { hls = a; fertig.countDown() }
                            SeitenRegeln.Adresse.DATEI -> { datei = a; fertig.countDown() }
                            SeitenRegeln.Adresse.FALSCH -> {}
                        }
                    }
                }
            }
        }

        @SuppressLint("SetJavaScriptEnabled")
        private fun bauen() {
            val w = WebView(ctx)
            web = w
            val cm = CookieManager.getInstance()
            cm.setAcceptCookie(true)
            cm.setAcceptThirdPartyCookies(w, true)
            // Ohne diese Angabe zeigt YouTube in der EU erst die Cookie-Frage
            if ("SOCS=" !in cm.getCookie("https://www.youtube.com").orEmpty()) cm.setCookie("https://www.youtube.com", "SOCS=CAI; Domain=.youtube.com; Path=/; Secure")
            w.settings.apply {
                javaScriptEnabled = true
                domStorageEnabled = true
                mediaPlaybackRequiresUserGesture = false
                blockNetworkImage = true
                userAgentString = art.kennung
            }
            if (WebViewFeature.isFeatureSupported(WebViewFeature.REQUESTED_WITH_HEADER_ALLOW_LIST)) WebSettingsCompat.setRequestedWithHeaderOriginAllowList(w.settings, emptySet())
            val skript = ctx.assets.open("seite.js").use { it.readBytes().toString(Charsets.UTF_8) }
            w.addJavascriptInterface(Bruecke(), "AiSnip")
            val frueh = WebViewFeature.isFeatureSupported(WebViewFeature.DOCUMENT_START_SCRIPT)
            if (frueh) WebViewCompat.addDocumentStartJavaScript(w, skript, setOf("*"))
            w.webViewClient = object : WebViewClient() {
                override fun onPageStarted(view: WebView, url: String?, favicon: android.graphics.Bitmap?) { if (!frueh) view.evaluateJavascript(skript, null) }

                // keine Sprünge in andere Apps (youtube://, itms-apps://)
                override fun shouldOverrideUrlLoading(view: WebView, request: WebResourceRequest): Boolean = request.url.scheme != "https"

                override fun shouldInterceptRequest(view: WebView, request: WebResourceRequest): WebResourceResponse? =
                    if (UNNOETIG.containsMatchIn(request.url.toString())) WebResourceResponse("text/plain", "utf-8", ByteArrayInputStream(ByteArray(0))) else null

                override fun onRenderProcessGone(view: WebView, detail: RenderProcessGoneDetail): Boolean {
                    fehler = "Browser abgestürzt"
                    fertig.countDown()
                    return true
                }
            }
            // unsichtbar, aber mit Größe – sonst startet der Player der Seite nicht
            val dichte = ctx.resources.displayMetrics.density
            val b = (art.breit * dichte).toInt()
            val h = (art.hoch * dichte).toInt()
            w.measure(View.MeasureSpec.makeMeasureSpec(b, View.MeasureSpec.EXACTLY), View.MeasureSpec.makeMeasureSpec(h, View.MeasureSpec.EXACTLY))
            w.layout(0, 0, b, h)
            w.onResume()
            w.loadUrl(art.adresse + id)
        }

        private fun alsJson(d: JSONObject, h: String, mp4: String): JSONObject {
            val ut = JSONArray()
            val roh = d.optJSONArray("untertitel") ?: JSONArray()
            for (i in 0 until roh.length()) {
                val u = roh.optJSONObject(i) ?: continue
                val a = u.optString("url")
                if (a.isNotBlank()) ut.put(u.put("url", if ("fmt=" in a) a else "$a&fmt=vtt").put("mime", "text/vtt"))
            }
            val kombi = JSONArray()
            if (mp4.isNotBlank()) kombi.put(JSONObject().put("url", mp4).put("mime", "video/mp4").put("hoehe", 360).put("fps", 30).put("codec", ""))
            val sb = JSONArray()
            SeitenRegeln.raster(d.optString("bilder")).forEach { r ->
                sb.put(JSONObject().put("urls", JSONArray(r.urls)).put("w", r.w).put("h", r.h).put("x", r.x).put("y", r.y).put("anzahl", r.anzahl).put("dauer", r.dauer))
            }
            val kanalId = d.optString("kanalId")
            return JSONObject().put("ok", true).put("api", Werk.API)
                .put("url", "https://www.youtube.com/watch?v=$id").put("titel", d.optString("titel")).put("kanal", d.optString("kanal"))
                .put("kanalUrl", if (kanalId.isBlank()) "" else "https://www.youtube.com/channel/$kanalId").put("dauer", d.optLong("dauer"))
                .put("bild", d.optString("bild").ifBlank { "https://i.ytimg.com/vi/$id/hqdefault.jpg" }).put("kanalBild", "").put("abos", -1L)
                .put("live", d.optBoolean("live")).put("aufrufe", d.optLong("aufrufe")).put("likes", -1L).put("beschreibung", d.optString("text"))
                .put("datum", d.optLong("datum")).put("hls", h).put("dash", "")
                .put("netz", "seite").put("weg", art.kurz).put("konto", Konto.da)
                .put("kopf", JSONObject().put("User-Agent", art.kennung).put("Origin", art.adresse.substringBefore("/watch")).put("Referer", art.adresse.substringBefore("watch")))
                .put("kombi", kombi).put("video", JSONArray()).put("videoAlle", JSONArray()).put("audio", JSONArray())
                .put("untertitel", ut).put("storyboards", sb).put("kapitel", JSONArray())
        }
    }

    /** Bilder, Werbung, Statistik: nicht laden (spart Daten und Zeit) */
    private val UNNOETIG = Regex("(?i)(i\\.ytimg\\.com|yt3\\.|googleads|doubleclick\\.net|/pagead/|google-analytics|googlesyndication|fonts\\.gstatic)")
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/video/Sprache.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/video/Sprache.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip.video

import org.schabi.newpipe.extractor.NewPipe
import org.schabi.newpipe.extractor.localization.ContentCountry
import org.schabi.newpipe.extractor.localization.Localization

/**
 * 🌍 1.19: EINE Spracheinstellung für alle YouTube-Anfragen – kommt von AI Snip (App-Sprache aus dem Einrichtungs-Wizard).
 * Standard Deutsch/Deutschland. Spätere Sprachpakete stellen nur diese Werte um.
 */
object Sprache {
    @Volatile
    var hl = "de"
        private set
    @Volatile
    var gl = "DE"
        private set

    /** Von AI Snip mitgeschickt (Extras „hl“/„gl“) – bei Änderung NewPipe neu einstellen */
    fun setzen(neuHl: String?, neuGl: String?) {
        val h = neuHl?.trim()?.takeIf { Regex("^[a-z]{2}(-[A-Z]{2})?$").matches(it) } ?: return
        val g = neuGl?.trim()?.uppercase()?.takeIf { Regex("^[A-Z]{2}$").matches(it) } ?: gl
        if (h == hl && g == gl) return
        hl = h
        gl = g
        try {
            NewPipe.setupLocalization(Localization(h.substringBefore('-')), ContentCountry(g))
        } catch (_: Exception) {
        }
    }

    fun acceptLanguage() = "${hl.substringBefore('-')}-$gl,${hl.substringBefore('-')};q=0.9"

    /**
     * Cookie-Kopf bereinigen: Konto- oder Captcha-Cookies bringen oft ein eigenes PREF mit (z. B. hl=en der Kontosprache) –
     * das hat bisher gewonnen und YouTube lieferte übersetzte Titel. Jetzt: genau EIN PREF, andere Felder bleiben, hl/gl erzwungen.
     */
    fun prefSetzen(cookie: String): String {
        val teile = cookie.split(';').map { it.trim() }.filter { it.isNotBlank() }
        val felder = linkedMapOf<String, String>()
        teile.filter { it.startsWith("PREF=") }.forEach { p ->
            p.removePrefix("PREF=").split('&').filter { it.contains('=') }.forEach { f ->
                val k = f.substringBefore('=')
                if (k != "hl" && k != "gl") felder[k] = f.substringAfter('=')
            }
        }
        felder["hl"] = hl
        felder["gl"] = gl
        val pref = "PREF=" + felder.entries.joinToString("&") { "${it.key}=${it.value}" }
        return (teile.filter { !it.startsWith("PREF=") } + pref).joinToString("; ")
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/video/Start.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/video/Start.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip.video

import android.content.Intent
import android.net.Uri
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.compose.foundation.background
import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.safeDrawingPadding
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.Button
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.FilledTonalButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedButton
import androidx.compose.material3.Switch
import androidx.compose.material3.Text
import androidx.compose.material3.dynamicDarkColorScheme
import androidx.compose.material3.dynamicLightColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

/** Statusseite: Verbindung zu AI Snip, YouTube-Test, Konto für Sperren, Mobilfunk-Stufe, Quellcode */
class Start : ComponentActivity() {
    private var stand by mutableIntStateOf(0)

    override fun onCreate(savedInstanceState: Bundle?) {
        enableEdgeToEdge()
        super.onCreate(savedInstanceState)
        Werk.init(this)
        setContent {
            val ctx = LocalContext.current
            val schema = if (isSystemInDarkTheme()) dynamicDarkColorScheme(ctx) else dynamicLightColorScheme(ctx)
            MaterialTheme(colorScheme = schema) { Seite(stand) }
        }
    }

    override fun onResume() {
        super.onResume()
        stand++
    }
}

@Composable
private fun Seite(stand: Int) {
    val ctx = LocalContext.current
    val scope = rememberCoroutineScope()
    var neu by remember { mutableIntStateOf(0) }
    val info = remember(stand, neu) { Werk.info() }
    val aiSnip = remember(stand) {
        try {
            ctx.packageManager.getPackageInfo("com.mishkarockheart.aisnip", 0).versionName
        } catch (_: Exception) {
            null
        }
    }
    var test by remember { mutableStateOf("") }
    var testet by remember { mutableStateOf(false) }
    val zeit = SimpleDateFormat("HH:mm", Locale.GERMANY)

    Column(
        Modifier
            .fillMaxSize()
            .background(MaterialTheme.colorScheme.background)
            .safeDrawingPadding()
            .verticalScroll(rememberScrollState())
            .padding(20.dp),
        verticalArrangement = Arrangement.spacedBy(14.dp)
    ) {
        Text("▶ AI Snip Video", style = MaterialTheme.typography.headlineMedium, fontWeight = FontWeight.Bold, color = MaterialTheme.colorScheme.onBackground)
        Text(
            "Werbefreie YouTube-Videos für AI Snip – mit SponsorBlock, im Hintergrund und in deiner Playlist. " +
                "Dieses Modul holt nur die Videoadressen; abgespielt wird in AI Snip.",
            style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.onSurfaceVariant
        )

        Karte {
            Text(
                if (aiSnip != null) "✅ AI Snip gefunden (Version $aiSnip)" else "⚠ AI Snip ist nicht installiert",
                style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold
            )
            Text(
                if (aiSnip != null) "Du musst hier nichts weiter tun – AI Snip benutzt das Modul automatisch."
                else "Das Modul funktioniert nur zusammen mit AI Snip.",
                style = MaterialTheme.typography.bodySmall
            )
            Spacer(Modifier.height(6.dp))
            Button(
                enabled = !testet,
                onClick = {
                    testet = true
                    test = "⏳ Teste YouTube …"
                    scope.launch {
                        val o = withContext(Dispatchers.IO) {
                            try {
                                Werk.test()
                            } catch (e: Throwable) {
                                Werk.fehlerJson(e)
                            }
                        }
                        test = if (o.optBoolean("ok")) {
                            "✅ YouTube läuft (" + "%.1f".format(Locale.GERMANY, o.optLong("ms") / 1000.0) + " s" +
                                (when (o.optString("netz")) { "mobil" -> " · über Mobilfunk"; "seite" -> " · über die YouTube-Seite"; else -> "" }) +
                                (if (o.optBoolean("konto")) " · mit Konto" else " · ohne Konto") + ")"
                        } else "❌ " + o.optString("text")
                        testet = false
                        neu++
                    }
                }
            ) { Text("▶ YouTube testen") }
            // 1.21: der Weg für die Sperre – auch ohne Sperre ausprobieren
            OutlinedButton(
                enabled = !testet,
                onClick = {
                    testet = true
                    test = "⏳ Probiert den Ersatzweg … (bis zu 40 s)"
                    scope.launch {
                        val r = withContext(Dispatchers.IO) { try { Werk.seiteTesten(ctx) } catch (e: Throwable) { SeitenWeg.Ergebnis(null, e.toString().take(200)) } }
                        test = (if (r.json != null) "✅ Ersatzweg geht\n" else "❌ Ersatzweg geht nicht\n") + r.bericht
                        testet = false
                    }
                }
            ) { Text("🧪 Ersatzweg testen (bei YouTube-Sperre)") }
            if (test.isNotBlank()) androidx.compose.foundation.text.selection.SelectionContainer { Text(test, style = MaterialTheme.typography.bodyMedium) }
        }

        Karte {
            Text("🔑 YouTube-Konto (nur bei Sperre)", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
            Text(
                "Standard ist ohne Konto. Sperrt YouTube („Bestätige, dass du kein Bot bist“), versucht das Modul es über Mobilfunk und über eine " +
                    "unsichtbare YouTube-Seite mit diesem Konto. Nach 2, 5, 10 und 15 Minuten prüft es, ob es wieder normal geht.\n\n" +
                    "⚠ Fremde Apps sind gegen YouTubes Regeln. Nimm am besten ein Zweitkonto nur für AI Snip, nicht dein Hauptkonto.",
                style = MaterialTheme.typography.bodySmall
            )
            Text(
                when {
                    info.optBoolean("kontoAktiv") -> "Status: 🔑 angemeldet (wegen Sperre) · nächster Test " +
                        zeit.format(Date(info.optLong("naechsteProbe")))
                    info.optBoolean("kontoDa") -> "Status: 🔓 hinterlegt, gerade ohne Konto"
                    else -> "Status: kein Konto hinterlegt"
                },
                style = MaterialTheme.typography.bodyMedium, fontWeight = FontWeight.Bold
            )
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                if (!info.optBoolean("kontoDa")) {
                    FilledTonalButton(onClick = { ctx.startActivity(Intent(ctx, Anmelden::class.java).putExtra("art", "konto")) }) {
                        Text("🔑 Anmelden")
                    }
                    OutlinedButton(onClick = {
                        ctx.startActivity(Intent(Intent.ACTION_VIEW, Uri.parse("https://accounts.google.com/signup")))
                    }) { Text("Zweitkonto anlegen") }
                } else {
                    OutlinedButton(onClick = {
                        Konto.abmelden()
                        neu++
                    }) { Text("Abmelden & löschen") }
                }
            }
            if (info.optString("letzterFehler") == "captcha") {
                FilledTonalButton(onClick = { ctx.startActivity(Intent(ctx, Anmelden::class.java).putExtra("art", "captcha")) }) {
                    Text("🤖 Captcha lösen (ohne Konto)")
                }
            }
        }

        Karte {
            Row(verticalAlignment = Alignment.CenterVertically) {
                Column(Modifier.weight(1f)) {
                    Text("📶 Bei Sperre über Mobilfunk", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                    Text(
                        "Andere Internet-Adresse – oft ist die Sperre dann weg. Kostet etwas Datenvolumen.",
                        style = MaterialTheme.typography.bodySmall
                    )
                }
                Switch(checked = info.optBoolean("mobilVersuch"), onCheckedChange = {
                    Konto.mobilVersuch = it
                    neu++
                })
            }
        }

        Karte {
            Text("ℹ Über das Modul", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
            Text(
                "Version ${info.optString("version")} (Build ${info.optInt("build")}) · NewPipe Extractor ${info.optString("extractor")}\n" +
                    "Freie Software unter GPL-3. Keine Werbung, keine Tracker, kein Konto nötig.\nEntwickelt von Mishka Rockheart.",
                style = MaterialTheme.typography.bodySmall
            )
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                val repo = BuildConfig.REPO.ifBlank { "Rudolf54321/ai-snip-video" }
                OutlinedButton(onClick = {
                    ctx.startActivity(Intent(Intent.ACTION_VIEW, Uri.parse("https://github.com/$repo")))
                }) { Text("Quellcode") }
                OutlinedButton(onClick = {
                    ctx.startActivity(Intent(Intent.ACTION_VIEW, Uri.parse("https://github.com/TeamNewPipe/NewPipeExtractor")))
                }) { Text("NewPipe Extractor") }
            }
        }
    }
}

@Composable
private fun Karte(inhalt: @Composable () -> Unit) {
    Card(
        shape = RoundedCornerShape(20.dp),
        colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.surfaceContainer),
        modifier = Modifier.fillMaxWidth()
    ) {
        Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) { inhalt() }
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/video/Suche.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/video/Suche.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip.video

import org.json.JSONArray
import org.json.JSONObject
import org.schabi.newpipe.extractor.NewPipe

/**
 * 🔎 YouTube-Suche mit Filtern – Zeitraum ab Modul 1.7, alle Filter kombiniert ab 1.12.
 * Nutzt YouTubes eigene Suchschnittstelle (youtubei) mit dem offiziellen Filter-Parameter „sp“
 * (ein kleines Protobuf), weil der Extractor keine kombinierten Filter kennt. Nur Videos und Kanäle, keine Shorts-Regale.
 */
object Suche {
    /** h = letzte Stunde · d = heute · w = diese Woche · m = dieser Monat · y = dieses Jahr */
    private val FILTER = mapOf(
        "h" to "EgQIARAB", "d" to "EgQIAhAB", "w" to "EgQIAxAB", "m" to "EgQIBBAB", "y" to "EgQIBRAB"
    )
    private const val VERSION = "2.20251201.00.00"

    fun gueltig(zeit: String) = zeit in FILTER

    private fun version(): String = VERSION

    /**
     * 1.18: Original-Beschreibung (videoDetails.shortDescription) – YouTube übersetzt die angezeigte Beschreibung
     * sonst teils automatisch (z. B. ins Englische). null = nicht ermittelbar.
     */
    fun originalBeschreibung(videoId: String): String? = original(videoId)?.second?.takeIf { it.isNotBlank() }

    /** 1.23: Titel und Beschreibung in einer Anfrage */
    fun original(videoId: String): Pair<String, String>? = try {
        val v = version()
        val koerper = JSONObject().put("videoId", videoId).put(
            "context", JSONObject().put("client", JSONObject().put("clientName", "WEB").put("clientVersion", v).put("hl", Sprache.hl).put("gl", Sprache.gl))
        )
        val kopf = mapOf(
            "Content-Type" to listOf("application/json"),
            "Origin" to listOf("https://www.youtube.com"),
            "X-YouTube-Client-Name" to listOf("1"),
            "X-YouTube-Client-Version" to listOf(v),
            "Cookie" to listOf("SOCS=CAI; CONSENT=PENDING+999")
        )
        val a = NewPipe.getDownloader().post("https://www.youtube.com/youtubei/v1/player?prettyPrint=false", kopf, koerper.toString().toByteArray())
        if (a.responseCode() >= 400) null
        else JSONObject(a.responseBody() ?: "{}").optJSONObject("videoDetails")?.let { it.optString("title") to it.optString("shortDescription") }
    } catch (_: Throwable) {
        null
    }

    /** Kennungen der Reiter, falls die Antwort sie nicht nennt */
    private val REITER = mapOf(
        "videos" to "EgZ2aWRlb3PyBgQKAjoA", "lives" to "EgdzdHJlYW1z8gYECgJ6AA==", "shorts" to "EgZzaG9ydHPyBgUKA5oBAA==",
        "playlists" to "EglwbGF5bGlzdHPyBgQKAkIA", "podcasts" to "Eghwb2RjYXN0c/IGBQoDugEA", "suche" to "EgZzZWFyY2jyBgQKAloA"
    )

    /**
     * 1.23: Kanal in EINER Anfrage und in der Sprache der App; null = Antwort nicht lesbar (dann NewPipe).
     * 1.24: [reiter] = videos, lives, shorts, playlists, podcasts oder suche (mit [text]); [p] = Kennung aus „reiter“ einer früheren Antwort.
     */
    fun kanalSeite(kanalUrl: String, reiter: String = "videos", p: String = "", text: String = ""): JSONObject? {
        val id = Regex("/channel/(UC[\\w-]{22})").find(kanalUrl)?.groupValues?.get(1)
            ?: anfrage(JSONObject().put("url", kanalUrl), "navigation/resolve_url").optJSONObject("endpoint")?.optJSONObject("browseEndpoint")?.optString("browseId")?.takeIf { it.startsWith("UC") }
            ?: return null
        val koerper = JSONObject().put("browseId", id).put("params", p.ifBlank { REITER[reiter] ?: return null })
        if (reiter == "suche") koerper.put("query", text)
        val j = anfrage(koerper, "browse")
        val k = YtListe.kopf(j) ?: return null
        val name = k.optString("name")
        val url = "https://www.youtube.com/channel/$id"
        val da = YtListe.reiter(j)
        val o = JSONObject().put("ok", true).put("api", Werk.API).put("name", name).put("bild", k.optString("bild")).put("abonnenten", k.optLong("abos", -1L))
            .put("id", id).put("url", url).put("reiter", da).put("titelSicher", true)
        // gibt es den Reiter nicht, schickt YouTube die Startseite – deren Videos gehören nicht hierher
        if (reiter != "videos" && reiter != "suche" && da.length() > 0 && (0 until da.length()).none { da.optJSONObject(it)?.optString("art") == reiter })
            return o.put("treffer", JSONArray()).put("listen", JSONArray()).put("weiter", "")
        if (reiter == "playlists" || reiter == "podcasts") {
            val (l, token) = YtListe.playlists(j)
            return o.put("treffer", JSONArray()).put("listen", l).put("weiter", kanalMerkmal(token, name, url, true))
        }
        val (l, token) = YtListe.lesen(j, name, url)
        // leere Liste kann auch „noch keine Videos“ heißen – das klärt der bisherige Weg
        val hat = (0 until da.length()).mapNotNull { da.optJSONObject(it)?.optString("art") }
        if (l.length() == 0 && reiter == "videos" && (hat.isEmpty() || "videos" in hat)) return null
        val sort = YtListe.sortierung(j)
        for (n in 0 until sort.length()) sort.optJSONObject(n)?.let { s -> s.put("weiter", kanalMerkmal(s.optString("c"), name, url)); s.remove("c") }
        return o.put("treffer", l).put("sortierung", if (reiter == "suche") JSONArray() else sort).put("weiter", kanalMerkmal(token, name, url))
    }

    private fun kanalMerkmal(token: String, name: String, url: String, listen: Boolean = false) = if (token.isBlank()) "" else android.util.Base64.encodeToString(
        JSONObject().put("art", "kanal2").put("wert", url).put("name", name).put("c", token).put("listen", listen).toString().toByteArray(), android.util.Base64.NO_WRAP
    )

    fun kanalWeiter(m: JSONObject): JSONObject {
        val j = anfrage(JSONObject().put("continuation", m.optString("c")), "browse")
        val name = m.optString("name")
        val url = m.optString("wert")
        val o = JSONObject().put("ok", true).put("api", Werk.API).put("titelSicher", true)
        if (m.optBoolean("listen")) {
            val (l, token) = YtListe.playlists(j)
            return o.put("treffer", JSONArray()).put("listen", l).put("weiter", kanalMerkmal(token, name, url, true))
        }
        val (l, token) = YtListe.lesen(j, name, url)
        return o.put("treffer", l).put("weiter", kanalMerkmal(token, name, url))
    }

    /** 1.23: „Ähnliche Videos“ ohne Videoauskunft (die sperrt YouTube zuerst); null = nichts Lesbares */
    fun aehnlich(videoId: String): JSONObject? {
        val (l, _) = YtListe.lesen(anfrage(JSONObject().put("videoId", videoId), "next"))
        if (l.length() < 3) return null
        return JSONObject().put("ok", true).put("api", Werk.API).put("treffer", l).put("titelSicher", true)
    }

    private fun anfrage(koerper: JSONObject, was: String = "search"): JSONObject {
        val v = version()
        koerper.put(
            "context", JSONObject().put(
                "client", JSONObject().put("clientName", "WEB").put("clientVersion", v).put("hl", Sprache.hl).put("gl", Sprache.gl)
            )
        )
        val kopf = mapOf(
            "Content-Type" to listOf("application/json"),
            "Origin" to listOf("https://www.youtube.com"),
            "X-YouTube-Client-Name" to listOf("1"),
            "X-YouTube-Client-Version" to listOf(v),
            "Cookie" to listOf("SOCS=CAI; CONSENT=PENDING+999")
        )
        val a = NewPipe.getDownloader().post(
            "https://www.youtube.com/youtubei/v1/$was?prettyPrint=false", kopf, koerper.toString().toByteArray()
        )
        if (a.responseCode() == 429) throw Werk.Fehler("bot", "YouTube bremst gerade (HTTP 429)")
        if (a.responseCode() >= 400) throw Werk.Fehler("netz", (if (was == "search") "YouTube-Suche" else "YouTube") + " nicht erreichbar (HTTP ${a.responseCode()})")
        return JSONObject(a.responseBody() ?: "{}")
    }

    fun suche(begriff: String, zeit: String, max: Int): JSONObject {
        val j = anfrage(JSONObject().put("query", begriff).put("params", FILTER[zeit] ?: FILTER.getValue("y")))
        return antwort(j, begriff, zeit, max)
    }

    // ---------- 1.12: alle Filter kombiniert ----------
    /** Protobuf-Feld als Varint */
    private fun varint(b: java.io.ByteArrayOutputStream, wert: Int) {
        var v = wert
        while (v >= 0x80) {
            b.write((v and 0x7F) or 0x80)
            v = v ushr 7
        }
        b.write(v)
    }

    private fun feld(b: java.io.ByteArrayOutputStream, nr: Int, wert: Int) {
        varint(b, nr shl 3)
        varint(b, wert)
    }

    /**
     * „sp“ aus den Filtern der App: zeit d/w/m/y · laenge kurz/mittel/lang · art kanal/live · sort beliebt ·
     * hd · k4 · untertitel. Leer = keine Einschränkung (dann auch Kanäle in den Treffern).
     */
    fun sp(f: JSONObject): String {
        val innen = java.io.ByteArrayOutputStream()
        when (f.optString("zeit")) {
            "h" -> feld(innen, 1, 1); "d" -> feld(innen, 1, 2); "w" -> feld(innen, 1, 3); "m" -> feld(innen, 1, 4); "y" -> feld(innen, 1, 5)
        }
        when (f.optString("art")) {
            "kanal" -> feld(innen, 2, 2)
            "" -> if (f.optString("zeit").isNotBlank() || f.optString("laenge").isNotBlank() || f.optBoolean("hd") ||
                f.optBoolean("k4") || f.optBoolean("untertitel")
            ) feld(innen, 2, 1)
            else -> feld(innen, 2, 1)
        }
        when (f.optString("laenge")) {
            "kurz" -> feld(innen, 3, 1); "lang" -> feld(innen, 3, 2); "mittel" -> feld(innen, 3, 3)
        }
        if (f.optBoolean("hd")) feld(innen, 4, 1)
        if (f.optBoolean("untertitel")) feld(innen, 5, 1)
        if (f.optString("art") == "live") feld(innen, 8, 1)
        if (f.optBoolean("k4")) feld(innen, 14, 1)
        val aussen = java.io.ByteArrayOutputStream()
        // Reihenfolge: 3 = Beliebtheit (früher „Aufrufe“); Relevanz ist Standard
        if (f.optString("sort") == "beliebt") feld(aussen, 1, 3)
        val i = innen.toByteArray()
        if (i.isNotEmpty()) {
            varint(aussen, (2 shl 3) or 2)
            varint(aussen, i.size)
            aussen.write(i)
        }
        val roh = aussen.toByteArray()
        if (roh.isEmpty()) return ""
        // Wie YouTube selbst: Base64, dann URL-kodiert
        return java.net.URLEncoder.encode(android.util.Base64.encodeToString(roh, android.util.Base64.NO_WRAP), "UTF-8")
    }

    fun sucheGefiltert(begriff: String, f: JSONObject, max: Int): JSONObject {
        val koerper = JSONObject().put("query", begriff)
        val p = sp(f)
        if (p.isNotBlank()) koerper.put("params", p)
        return antwort(anfrage(koerper), begriff, f.optString("zeit"), max)
    }

    fun weiter(j: JSONObject): JSONObject {
        val r = anfrage(JSONObject().put("continuation", j.optString("c")))
        return antwort(r, j.optString("wert"), j.optString("zeit"), 50)
    }

    private fun antwort(j: JSONObject, begriff: String, zeit: String, max: Int): JSONObject {
        val treffer = JSONArray()
        var token = ""
        val stapel = ArrayDeque<Any>()
        stapel.add(j)
        val reihe = mutableListOf<JSONObject>()
        val kanaele = JSONArray()
        while (stapel.isNotEmpty()) {
            when (val x = stapel.removeFirst()) {
                is JSONObject -> {
                    val v = x.optJSONObject("videoRenderer")
                    if (v != null) {
                        reihe += v
                        continue
                    }
                    val c = x.optJSONObject("channelRenderer")
                    if (c != null) {
                        if (kanaele.length() < 10) kanal(c)?.let { kanaele.put(it) }
                        continue
                    }
                    if (token.isBlank()) x.optJSONObject("continuationCommand")?.optString("token")?.let { if (it.isNotBlank()) token = it }
                    x.keys().forEach { k -> stapel.add(x.get(k)) }
                }
                is JSONArray -> for (i in 0 until x.length()) stapel.add(x.get(i))
            }
        }
        reihe.take(max).forEach { v -> YtListe.video(v)?.let { treffer.put(it) } }
        val weiter = if (token.isBlank()) "" else android.util.Base64.encodeToString(
            JSONObject().put("art", "zsuche").put("wert", begriff).put("zeit", zeit).put("c", token).toString().toByteArray(),
            android.util.Base64.NO_WRAP
        )
        return JSONObject().put("ok", true).put("api", Werk.API).put("treffer", treffer).put("weiter", weiter).put("zeit", zeit)
            .put("kanaele", kanaele).put("titelSicher", true)
    }

    /** 👤 Kanal-Treffer (oben in der Suche): id, Name, Bild, Abonnenten */
    private fun kanal(c: JSONObject): JSONObject? {
        val id = c.optString("channelId").takeIf { it.startsWith("UC") } ?: return null
        val bilder = c.optJSONObject("thumbnail")?.optJSONArray("thumbnails")
        var bild = if (bilder != null && bilder.length() > 0) bilder.getJSONObject(bilder.length() - 1).optString("url") else ""
        if (bild.startsWith("//")) bild = "https:$bild"
        // YouTube vertauscht je nach Kanal die Felder (@Name ↔ Abonnenten)
        val a = YtListe.text(c.optJSONObject("subscriberCountText"))
        val b = YtListe.text(c.optJSONObject("videoCountText"))
        val abos = listOf(a, b).firstOrNull { it.contains("subscriber", true) || it.contains("Abo", true) }?.let { YtListe.zahl(it) } ?: -1L
        val handle = listOf(a, b).firstOrNull { it.startsWith("@") }.orEmpty()
        return JSONObject().put("id", id).put("name", YtListe.text(c.optJSONObject("title"))).put("bild", bild)
            .put("abos", abos).put("handle", handle).put("url", "https://www.youtube.com/channel/$id")
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/video/Werk.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/video/Werk.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip.video

import android.content.Context
import org.json.JSONArray
import org.json.JSONObject
import org.schabi.newpipe.extractor.Image
import org.schabi.newpipe.extractor.NewPipe
import org.schabi.newpipe.extractor.ServiceList
import org.schabi.newpipe.extractor.localization.ContentCountry
import org.schabi.newpipe.extractor.localization.Localization
import org.schabi.newpipe.extractor.search.SearchInfo
import org.schabi.newpipe.extractor.services.youtube.dashmanifestcreators.YoutubeProgressiveDashManifestCreator
import org.schabi.newpipe.extractor.services.youtube.linkHandler.YoutubeSearchQueryHandlerFactory
import org.schabi.newpipe.extractor.stream.DeliveryMethod
import org.schabi.newpipe.extractor.stream.StreamInfo
import org.schabi.newpipe.extractor.stream.StreamInfoItem
import org.schabi.newpipe.extractor.stream.StreamType
import org.schabi.newpipe.extractor.stream.VideoStream

/**
 * Die eigentliche Arbeit: YouTube durchsuchen und die Videoadressen holen – ohne Werbung.
 * Suche, Kanäle, Kommentare bei einer Sperre: 1. Mobilfunk · 2. Konto (falls hinterlegt).
 * Videoadressen (1.21): 1. normal · 2. Mobilfunk · 3. die unsichtbare YouTube-Seite ([SeitenWeg]) – sonst Fehler „bot“/„captcha“ an AI Snip.
 * Das Konto hilft bei Videoadressen nur über die Seite: Der normale Abruf geht an youtubei.googleapis.com und nimmt keine Anmeldung an.
 * Antworten sind JSON (Version [API]) – AI Snip kennt nur dieses Format, keinen Code des Moduls.
 */
object Werk {
    /** Version der Schnittstelle zu AI Snip – bei Änderungen am Format erhöhen */
    const val API = 12

    /** Ein sehr altes, stabiles Video für den Selbsttest */
    private const val TESTVIDEO = "https://www.youtube.com/watch?v=jNQXAC9IVRw"

    @Volatile
    private var bereit = false
    private lateinit var app: Context

    fun init(ctx: Context) {
        if (bereit) return
        synchronized(this) {
            if (bereit) return
            app = ctx.applicationContext
            Konto.init(app)
            // 1.14: nur „de“ – YouTube kennt „de-DE“ nicht und antwortete englisch (übersetzte Titel)
            NewPipe.init(Laden(), Localization(Sprache.hl.substringBefore('-')), ContentCountry(Sprache.gl))
            bereit = true
        }
    }

    // ---------- Fehler ----------
    /** [wege] (1.20) = was versucht wurde: „WLAN: bot · Mobilfunk: kein Netz · Konto: ruht bis 15:20“ – fürs Protokoll */
    class Fehler(val art: String, val text: String, val wege: String = "", /** 1.26: hier ist das Video frei */ val laender: List<String> = emptyList()) : Exception(text)

    /** Fehlerart aus der Ausnahme (über Klassennamen – unabhängig von Bibliotheks-Versionen) */
    fun art(e: Throwable): String {
        var x: Throwable? = e
        while (x != null) {
            val n = x.javaClass.simpleName
            val m = x.message ?: ""
            when {
                n == "SignInConfirmNotBotException" || m.contains("confirm you", true) || m.contains("not a bot", true) -> return "bot"
                n == "ReCaptchaException" -> return "captcha"
                n == "AgeRestrictedContentException" -> return "alter"
                n == "GeographicRestrictionException" -> return "land"
                n == "PaidContentException" || n == "PrivateContentException" || n == "ContentNotAvailableException" ||
                    n == "AccountTerminatedException" || n == "YoutubeMusicPremiumContentException" -> return "nicht_verfuegbar"
                x is java.io.IOException -> return "netz"
            }
            x = x.cause
        }
        return "sonst"
    }

    private fun gesperrt(e: Throwable) = art(e).let { it == "bot" || it == "captcha" }

    /**
     * 1.15: „This video is not available“ (UNPLAYABLE) ist bei YouTube oft nur vorläufig – YouTube lässt
     * Apps ohne Anmeldung kurz warten (wie PipePipe: „YouTube zwingt uns 5 Sekunden zu warten“). Dann warten und neu fragen.
     * Nicht bei privat, kostenpflichtig, gesperrtem Konto, Alter oder Land.
     */
    private fun warteFall(e: Throwable): Boolean {
        var x: Throwable? = e
        while (x != null) {
            val n = x.javaClass.simpleName
            if (n == "PrivateContentException" || n == "PaidContentException" || n == "AccountTerminatedException" ||
                n == "AgeRestrictedContentException" || n == "GeographicRestrictionException" || n == "YoutubeMusicPremiumContentException"
            ) return false
            val m = x.message ?: ""
            if (m.contains("UNPLAYABLE", true) || m.contains("not available", true) || m.contains("nicht verfügbar", true)) return true
            x = x.cause
        }
        return false
    }

    /** 1.26: „nicht verfügbar“ – liegt es am Land? Dann gleich sagen (und nicht erst 13 Sekunden warten), dazu wo es frei ist */
    private fun landPruefen(url: String, e: Throwable) {
        val a = art(e)
        if (a != "land" && a != "nicht_verfuegbar" && a != "sonst") return
        // angekündigt oder privat: dafür nicht extra nachfragen
        if (a != "land" && Regex("premier|live event|begin|start|privat|member|mitglied", RegexOption.IGNORE_CASE).containsMatchIn(generateSequence(e) { it.cause }.take(4).joinToString(" ") { it.message.orEmpty() })) return
        val s = try {
            val id = SeitenWeg.id(url) ?: return
            val r = NewPipe.getDownloader().get(
                "https://www.youtube.com/watch?v=$id&hl=en&bpctr=9999999999&has_verified=1",
                mapOf("Accept-Language" to listOf("en-US,en;q=0.9"), "Cookie" to listOf("SOCS=CAE="))
            )
            LandRegeln.lesen(r.responseBody() ?: "")
        } catch (_: Exception) {
            null
        }
        if (a == "land" || s?.gesperrt == true) throw Fehler("land", "In diesem Land gesperrt", laender = s?.frei.orEmpty())
    }

    private fun <T> mitWarten(url: String = "", block: () -> T): T {
        var letzte: Exception? = null
        for (versuch in 0..2) {
            try {
                return block()
            } catch (e: Exception) {
                if (versuch == 0 && url.isNotEmpty()) landPruefen(url, e)
                if (!warteFall(e)) throw e
                letzte = e
                if (versuch < 2) Thread.sleep(if (versuch == 0) 5_000L else 8_000L)
            }
        }
        throw letzte ?: IllegalStateException("UNPLAYABLE")
    }

    /**
     * Mit Stufen gegen YouTube-Sperren. Liefert das Ergebnis und, über welches Netz/Konto es klappte.
     */
    private fun <T> mitStufen(block: () -> T): Triple<T, String, Boolean> {
        probe()
        val wege = ArrayList<String>()
        /** Stufe 1: anderes Netz (andere Internet-Adresse); null = ging nicht */
        fun ueberMobil(): T? {
            try {
                Netz.mitMobil(app) { block() }?.let { return it }
                wege += "Mobilfunk: kein Netz"
            } catch (e2: Exception) {
                if (!gesperrt(e2)) throw e2
                wege += "Mobilfunk: " + art(e2)
            }
            return null
        }
        // 1.20: war das WLAN gerade gesperrt, gleich den Weg nehmen, der zuletzt ging
        var mobilSchon = false
        if (Konto.mobilVersuch && System.currentTimeMillis() < Konto.mobilZuerstBis && Netz.imWlan(app)) {
            mobilSchon = true
            ueberMobil()?.let { return Triple(it, "mobil", Konto.aktiv) }
            Konto.mobilZuerstBis = 0L
        }
        try {
            return Triple(block(), "normal", Konto.aktiv)
        } catch (e: Exception) {
            if (!gesperrt(e)) throw e
            Konto.letzterFehler = art(e)
            wege += (if (Netz.imWlan(app)) "WLAN: " else "Netz: ") + art(e) + (if (Konto.aktiv) " (mit Konto)" else "")
            if (!mobilSchon && Konto.mobilVersuch && Netz.imWlan(app)) ueberMobil()?.let {
                Konto.mobilZuerstBis = System.currentTimeMillis() + MOBIL_ZUERST_MS
                return Triple(it, "mobil", Konto.aktiv)
            }
            // Stufe 2: Konto, falls hinterlegt und noch nicht aktiv
            if (Konto.da && !Konto.aktiv && System.currentTimeMillis() > Konto.ruheBis) {
                Konto.aktiv = true
                Konto.letzteProbe = System.currentTimeMillis()
                try {
                    return Triple(block(), "normal", true)
                } catch (e3: Exception) {
                    if (!gesperrt(e3)) throw e3
                    // Auch mit Konto gesperrt: Konto 30 Min. in Ruhe lassen (schützt es vor weiteren Sperren)
                    Konto.aktiv = false
                    Konto.ruheBis = System.currentTimeMillis() + 30 * 60_000L
                    wege += "Konto: " + art(e3)
                    throw Fehler(art(e3), "YouTube sperrt gerade – auch mit Konto. Captcha lösen oder in 30 Min. nochmal", wege.joinToString(" · "))
                }
            }
            if (!Konto.da) wege += "Konto: keins"
            else if (System.currentTimeMillis() < Konto.ruheBis) wege += "Konto: ruht bis " + java.text.SimpleDateFormat("HH:mm", java.util.Locale.GERMANY).format(java.util.Date(Konto.ruheBis))
            throw Fehler(
                art(e),
                if (art(e) == "captcha") "YouTube möchte ein Captcha – im Modul „🤖 Captcha lösen“"
                else if (Konto.da) "YouTube sperrt gerade – bitte später nochmal"
                else "YouTube sperrt gerade – „🔑 Anmelden“ hilft",
                wege.joinToString(" · ")
            )
        }
    }

    private const val MOBIL_ZUERST_MS = 15 * 60_000L

    // ---------- 1.21: Sperre bei Videoadressen ----------
    /** Ruhe während der Sperre: der normale Weg wird nur nach 2, 5, 10, 15 Min. neu versucht */
    val plan = SperrPlan { System.currentTimeMillis() }
    /** Auch der Mobilfunk war zu: solange nicht wieder fragen */
    @Volatile
    private var mobilRuheBis = 0L
    /** Titel zuletzt geholter Videos – für „ähnliche Videos“ über die Suche */
    private val titelVon = java.util.concurrent.ConcurrentHashMap<String, String>()

    private fun uhrzeit(t: Long) = java.text.SimpleDateFormat("HH:mm", java.util.Locale.GERMANY).format(java.util.Date(t))

    /**
     * Videoadressen holen, was auch immer YouTube sperrt. [ohne] = Fassungen der Seite, deren Adresse der Player abgelehnt hat (ab API 9).
     */
    fun streams(url: String, ohne: Set<String> = emptySet()): JSONObject {
        // 🛡 1.25: über den Proxy des Nutzers – nur dieser eine Weg, die Sperre des eigenen Netzes bleibt davon unberührt
        if (Umleitung.an()) return ausInfo(mitWarten(url) { StreamInfo.getInfo(ServiceList.YouTube, url) }, "proxy").also { merken(url, it) }
        val wege = ArrayList<String>()
        var sperrArt = "bot"
        if (plan.darf()) {
            try {
                val o = ausInfo(mitWarten(url) { StreamInfo.getInfo(ServiceList.YouTube, url) }, "normal")
                plan.frei()
                mobilRuheBis = 0L
                Konto.letzterFehler = ""
                Konto.pruefSeite = ""
                return o.also { merken(url, it) }
            } catch (e: Exception) {
                if (!gesperrt(e)) throw e
                sperrArt = art(e)
                Konto.letzterFehler = sperrArt
                plan.zu()
                wege += (if (Netz.imWlan(app)) "WLAN: " else "Netz: ") + sperrArt
            }
        } else wege += "normaler Weg: Pause bis " + uhrzeit(plan.probeUm)
        fun mobil(): JSONObject? {
            if (!Konto.mobilVersuch || !Netz.imWlan(app)) return null
            if (System.currentTimeMillis() < mobilRuheBis) { wege += "Mobilfunk: Pause bis " + uhrzeit(mobilRuheBis); return null }
            try {
                Netz.mitMobil(app) { StreamInfo.getInfo(ServiceList.YouTube, url) }?.let { return ausInfo(it, "mobil") }
                wege += "Mobilfunk: kein Netz"
            } catch (e: Exception) {
                // schlechtes Netz ist kein Grund, die Seite nicht mehr zu versuchen
                if (!gesperrt(e) && art(e) != "netz") throw e
                mobilRuheBis = System.currentTimeMillis() + 10 * 60_000L
                wege += "Mobilfunk: " + art(e)
            }
            return null
        }
        fun seite(): JSONObject? {
            val r = SeitenWeg.holen(app, url, ohne)
            wege += r.bericht
            return r.json
        }
        // zuerst, was in dieser Sperre schon einmal ging
        val o = if (Konto.letzterWeg == "seite") seite() ?: mobil() else mobil() ?: seite()
        if (o != null) {
            Konto.letzterWeg = o.optString("netz")
            return o.put("wege", wege.joinToString(" · ")).also { merken(url, it) }
        }
        throw Fehler(
            if (Konto.pruefSeite.isNotBlank()) "captcha" else sperrArt,
            when {
                Konto.pruefSeite.isNotBlank() -> "YouTube möchte ein Captcha"
                Konto.da -> "YouTube sperrt gerade – AI Snip versucht es von selbst weiter"
                else -> "YouTube sperrt gerade – mit „🔑 Anmelden“ geht es meist sofort"
            },
            wege.joinToString(" · ")
        )
    }

    private fun merken(url: String, o: JSONObject) {
        if (titelVon.size > 300) titelVon.clear()
        SeitenWeg.id(url)?.let { titelVon[it] = o.optString("titel") }
    }

    /** 🧪 Den Ersatzweg jetzt ausprobieren, auch ohne Sperre (Knopf im Modul) */
    fun seiteTesten(ctx: Context): SeitenWeg.Ergebnis { init(ctx); return SeitenWeg.holen(app, TESTVIDEO) }

    /** Geht das Video jetzt über die unsichtbare Seite (mit der Anmeldung aus dem Fenster)? */
    fun gehtSeite(ctx: Context, url: String): Boolean {
        init(ctx)
        val o = SeitenWeg.holen(app, url.ifBlank { TESTVIDEO }).json ?: return false
        Konto.letzterWeg = "seite"
        merken(url, o)
        return true
    }

    /** Während einer Sperre: ähnliche Videos über die Suche (die ist nicht gesperrt) statt über die Videoauskunft */
    private fun aehnlichSuche(url: String): JSONObject {
        val id = SeitenWeg.id(url).orEmpty()
        val titel = titelVon[id]?.ifBlank { null } ?: try {
            val a = NewPipe.getDownloader().get("https://www.youtube.com/oembed?format=json&url=https%3A%2F%2Fwww.youtube.com%2Fwatch%3Fv%3D$id")
            JSONObject(a.responseBody() ?: "{}").optString("title")
        } catch (_: Exception) {
            ""
        }
        val worte = titel.split(Regex("[^\\p{L}\\p{N}]+")).filter { it.length > 2 }.take(6).joinToString(" ")
        val o = JSONObject().put("ok", true).put("api", API).put("netz", "suche").put("konto", false)
        if (worte.isBlank()) return o.put("treffer", JSONArray())
        val alle = Suche.sucheGefiltert(worte, JSONObject(), 25).optJSONArray("treffer") ?: JSONArray()
        val l = JSONArray()
        for (i in 0 until alle.length()) alle.optJSONObject(i)?.takeIf { SeitenWeg.id(it.optString("url")) != id }?.let { l.put(it) }
        return o.put("treffer", l)
    }

    /**
     * 1.20: Lässt YouTube dieses Video jetzt durch? „ok“ oder „bot“/„captcha“/„netz“. Ist das Video selbst weg (privat, gelöscht …), ist die Sperre trotzdem gelöst.
     * [mobil] = über Mobilfunk („kein“ = nicht verfügbar)
     */
    fun geht(ctx: Context, url: String, mobil: Boolean = false): String {
        init(ctx)
        return try {
            val u = url.ifBlank { TESTVIDEO }
            if (mobil) Netz.mitMobil(app) { StreamInfo.getInfo(ServiceList.YouTube, u) } ?: return "kein"
            else StreamInfo.getInfo(ServiceList.YouTube, u)
            "ok"
        } catch (e: Exception) {
            art(e).let { if (it == "bot" || it == "captcha" || it == "netz") it else "ok" }
        }
    }

    fun mobilMerken() {
        Konto.mobilVersuch = true
        Konto.mobilZuerstBis = System.currentTimeMillis() + MOBIL_ZUERST_MS
        mobilRuheBis = 0L
        Konto.letzterWeg = "mobil"
    }

    /** Stufe 3: Ist das Konto wegen einer Sperre aktiv, alle 2 Stunden prüfen, ob es ohne wieder geht */
    private fun probe() {
        if (!Konto.aktiv) return
        val jetzt = System.currentTimeMillis()
        if (jetzt - Konto.letzteProbe < 2 * 3_600_000L) return
        Konto.letzteProbe = jetzt
        Konto.aktiv = false
        try {
            StreamInfo.getInfo(ServiceList.YouTube, TESTVIDEO)
            Konto.letzterFehler = ""
        } catch (e: Exception) {
            if (gesperrt(e)) Konto.aktiv = true
        }
    }

    // ---------- Hilfen ----------
    private fun bild(l: List<Image>?): String =
        l.orEmpty().filter { it.url.isNotBlank() }.sortedBy { kotlin.math.abs(it.height - 360) }.firstOrNull()?.url ?: ""

    private fun datum(i: StreamInfoItem): Long = try {
        i.uploadDate?.offsetDateTime()?.toInstant()?.toEpochMilli() ?: 0L
    } catch (_: Exception) {
        0L
    }

    // ---------- Suche ----------
    private fun trefferJson(l: List<StreamInfoItem>): JSONArray {
        val treffer = JSONArray()
        l.forEach { i ->
            treffer.put(
                JSONObject()
                    .put("url", i.url).put("titel", i.name ?: "").put("kanal", i.uploaderName ?: "")
                    .put("kanalUrl", i.uploaderUrl ?: "").put("dauer", i.duration).put("bild", bild(i.thumbnails))
                    .put("datum", datum(i)).put("datumText", i.textualUploadDate ?: "")
                    .put("live", i.streamType == StreamType.LIVE_STREAM).put("shorts", i.isShortFormContent)
                    .put("aufrufe", i.viewCount).put("geprueft", i.isUploaderVerified)
            )
        }
        return treffer
    }

    /** Fortsetzung (nächste Seite) als undurchsichtiges Merkmal für AI Snip */
    private fun merkmal(art: String, wert: String, page: org.schabi.newpipe.extractor.Page?): String {
        if (page == null) return ""
        val b = java.io.ByteArrayOutputStream()
        java.io.ObjectOutputStream(b).use { it.writeObject(page) }
        val j = JSONObject().put("art", art).put("wert", wert).put("page", android.util.Base64.encodeToString(b.toByteArray(), android.util.Base64.NO_WRAP))
        return android.util.Base64.encodeToString(j.toString().toByteArray(), android.util.Base64.NO_WRAP)
    }

    private fun suchHandler(anfrage: String) =
        ServiceList.YouTube.searchQHFactory.fromQuery(anfrage, listOf(YoutubeSearchQueryHandlerFactory.VIDEOS), "")

    /**
     * Suche mit Filtern (ab 1.12, [filter] = JSON der App: zeit, laenge, art, sort, hd, k4, untertitel, kategorie).
     * 🎵 kategorie „musik“ = YouTube Music (Songs + Alben). Bei Fehlern: normale Suche, die App sortiert dann selbst aus.
     */
    fun suche(anfrage: String, max: Int, zeit: String, filter: String): JSONObject {
        val f = try {
            if (filter.isBlank()) null else JSONObject(filter)
        } catch (_: Exception) {
            null
        }
        if (f != null) {
            if (f.optString("kategorie") == "musik") {
                try {
                    return musik(anfrage, max)
                } catch (e: Throwable) {
                    if (gesperrt(e)) throw e
                }
            }
            try {
                val (o, netz, konto) = mitStufen { Suche.sucheGefiltert(anfrage, f, max) }
                if ((o.optJSONArray("treffer")?.length() ?: 0) > 0 || (o.optJSONArray("kanaele")?.length() ?: 0) > 0) {
                    return o.put("netz", netz).put("konto", konto).put("gefiltert", true)
                }
            } catch (e: Throwable) {
                if (gesperrt(e)) throw e
            }
        }
        return suche(anfrage, max, zeit)
    }

    /** Suche mit Zeitfilter (ab 1.7): bei Fehler normale Suche ohne Filter, die App sortiert dann selbst aus */
    fun suche(anfrage: String, max: Int, zeit: String): JSONObject {
        if (Suche.gueltig(zeit)) {
            try {
                val o = Suche.suche(anfrage, zeit, max)
                if ((o.optJSONArray("treffer")?.length() ?: 0) > 0) return o
            } catch (e: Throwable) {
                if (gesperrt(e)) throw e
            }
        }
        return suche(anfrage, max).put("zeit", "")
    }

    fun suche(anfrage: String, max: Int): JSONObject {
        val (info, netz, konto) = mitStufen { SearchInfo.getInfo(ServiceList.YouTube, suchHandler(anfrage)) }
        return JSONObject().put("ok", true).put("api", API)
            .put("treffer", trefferJson(info.relatedItems.filterIsInstance<StreamInfoItem>().take(max)))
            .put("weiter", merkmal("suche", anfrage, info.nextPage))
            .put("netz", netz).put("konto", konto)
    }

    // ---------- 🎵 YouTube Music (ab 1.12) ----------
    private fun musikHandler(anfrage: String, art: String) =
        ServiceList.YouTube.searchQHFactory.fromQuery(anfrage, listOf(art), "")

    /** music.youtube.com → www.youtube.com (spielt genauso, AI Snip kennt die Adresse) */
    private fun normal(url: String) = url.replace("://music.youtube.com/", "://www.youtube.com/")

    private fun musikJson(l: List<StreamInfoItem>): JSONArray {
        val a = trefferJson(l)
        for (i in 0 until a.length()) {
            val o = a.getJSONObject(i)
            o.put("url", normal(o.optString("url"))).put("musik", true)
        }
        return a
    }

    /** Songs (mit Fortsetzung) und dazu bis zu 8 Alben */
    fun musik(anfrage: String, max: Int): JSONObject {
        val (info, netz, konto) = mitStufen { SearchInfo.getInfo(ServiceList.YouTube, musikHandler(anfrage, YoutubeSearchQueryHandlerFactory.MUSIC_SONGS)) }
        val alben = JSONArray()
        try {
            val a = SearchInfo.getInfo(ServiceList.YouTube, musikHandler(anfrage, YoutubeSearchQueryHandlerFactory.MUSIC_ALBUMS))
            a.relatedItems.filterIsInstance<org.schabi.newpipe.extractor.playlist.PlaylistInfoItem>().take(8).forEach { p ->
                val id = Regex("[?&]list=([\\w-]+)").find(p.url ?: "")?.groupValues?.get(1) ?: return@forEach
                alben.put(
                    JSONObject().put("url", "https://www.youtube.com/playlist?list=$id").put("titel", p.name ?: "")
                        .put("kanal", p.uploaderName ?: "").put("bild", bild(p.thumbnails)).put("anzahl", p.streamCount)
                )
            }
        } catch (e: Throwable) {
            if (gesperrt(e)) throw e
        }
        return JSONObject().put("ok", true).put("api", API)
            .put("treffer", musikJson(info.relatedItems.filterIsInstance<StreamInfoItem>().take(max)))
            .put("alben", alben).put("musik", true)
            .put("weiter", merkmal("musik", anfrage, info.nextPage))
            .put("netz", netz).put("konto", konto)
    }

    /** 💿 Playlist/Album: alle Titel (mit Fortsetzung) – für „ganzes Album in die Playlist“ */
    fun playlist(url: String): JSONObject {
        val u = normal(url)
        val (info, netz, konto) = mitStufen { org.schabi.newpipe.extractor.playlist.PlaylistInfo.getInfo(ServiceList.YouTube, u) }
        return JSONObject().put("ok", true).put("api", API)
            .put("titel", info.name ?: "").put("kanal", info.uploaderName ?: "")
            .put("treffer", musikJson(info.relatedItems.filterIsInstance<StreamInfoItem>()))
            .put("weiter", merkmal("playlist", u, info.nextPage))
            .put("netz", netz).put("konto", konto)
    }

    /** Nächste Seite einer Suche oder eines Kanals ([token] aus „weiter“) */
    fun weiter(token: String): JSONObject {
        val j = JSONObject(String(android.util.Base64.decode(token, android.util.Base64.NO_WRAP)))
        // Zeitgefilterte Suche (1.7) hat ein eigenes Merkmal
        if (j.optString("art") == "zsuche") return Suche.weiter(j)
        // 1.23: Kanal über die eigene Abfrage
        if (j.optString("art") == "kanal2") return mitStufen { Suche.kanalWeiter(j) }.let { (o, netz, konto) -> o.put("netz", netz).put("konto", konto) }
        val page = java.io.ObjectInputStream(java.io.ByteArrayInputStream(android.util.Base64.decode(j.getString("page"), android.util.Base64.NO_WRAP)))
            .use { it.readObject() } as org.schabi.newpipe.extractor.Page
        val art = j.optString("art")
        val wert = j.optString("wert")
        // 💬 Weitere Kommentare / Antworten auf einen Kommentar
        if (art == "kommentare" || art == "antworten") {
            val (s, netz, konto) = mitStufen {
                org.schabi.newpipe.extractor.comments.CommentsInfo.getMoreItems(ServiceList.YouTube, wert, page)
            }
            return JSONObject().put("ok", true).put("api", API)
                .put("kommentare", kommentarJson(wert, s.items))
                .put("weiter", merkmal(art, wert, s.nextPage))
                .put("netz", netz).put("konto", konto)
        }
        val (seite, netz, konto) = mitStufen {
            when (art) {
                "kanal" -> org.schabi.newpipe.extractor.channel.tabs.ChannelTabInfo.getMoreItems(ServiceList.YouTube, kanalTab(wert), page)
                "musik" -> SearchInfo.getMoreItems(ServiceList.YouTube, musikHandler(wert, YoutubeSearchQueryHandlerFactory.MUSIC_SONGS), page)
                "playlist" -> org.schabi.newpipe.extractor.playlist.PlaylistInfo.getMoreItems(ServiceList.YouTube, wert, page)
                else -> SearchInfo.getMoreItems(ServiceList.YouTube, suchHandler(wert), page)
            }
        }
        val l = seite.items.filterIsInstance<StreamInfoItem>()
        return JSONObject().put("ok", true).put("api", API)
            .put("treffer", if (art == "musik" || art == "playlist") musikJson(l) else trefferJson(l))
            .put("weiter", merkmal(art, wert, seite.nextPage))
            .put("netz", netz).put("konto", konto)
    }

    /** 💬 Kommentare (Top zuerst) – erste Seite mit Gesamtzahl */
    fun kommentare(url: String): JSONObject {
        val (info, netz, konto) = mitStufen { org.schabi.newpipe.extractor.comments.CommentsInfo.getInfo(ServiceList.YouTube, url) }
        val gesamt = try {
            (info.javaClass.getMethod("getCommentsCount").invoke(info) as? Number)?.toLong() ?: -1L
        } catch (_: Exception) {
            -1L
        }
        return JSONObject().put("ok", true).put("api", API)
            .put("kommentare", kommentarJson(url, info.relatedItems))
            .put("weiter", merkmal("kommentare", url, info.nextPage))
            .put("gesamt", gesamt)
            .put("aus", info.isCommentsDisabled)
            .put("netz", netz).put("konto", konto)
    }

    private fun htmlText(s: String): String = if (!s.contains('<') && !s.contains('&')) s else
        android.text.Html.fromHtml(s.replace("\n", "<br>"), android.text.Html.FROM_HTML_MODE_LEGACY).toString().trim()

    private fun kommentarJson(url: String, l: List<org.schabi.newpipe.extractor.comments.CommentsInfoItem>): JSONArray {
        val a = JSONArray()
        l.forEach { k ->
            val o = JSONObject()
                .put("id", k.commentId ?: "")
                .put("autor", k.uploaderName ?: "")
                .put("bild", bild(k.uploaderAvatars))
                .put("text", htmlText(k.commentText?.content ?: ""))
                .put("likes", k.likeCount)
                .put("wann", k.textualUploadDate ?: "")
                .put("angepinnt", k.isPinned)
                .put("herz", k.isHeartedByUploader)
                .put("besitzer", k.isChannelOwner)
                .put("antwortenZahl", k.replyCount)
                .put("antworten", merkmal("antworten", url, k.replies))
            try {
                o.put("datum", k.uploadDate?.offsetDateTime()?.toInstant()?.toEpochMilli() ?: 0L)
            } catch (_: Exception) {
            }
            a.put(o)
        }
        return a
    }

    /** Ähnliche Videos (YouTube-Vorschläge zu einem Video). 1.21: während einer Sperre keine einzige Anfrage an die gesperrte Stelle */
    fun aehnlich(url: String): JSONObject {
        // 1.23: eigene Abfrage in der Sprache der App – braucht die Videoauskunft nicht und geht meist auch während einer Sperre
        try {
            SeitenWeg.id(url)?.let { Suche.aehnlich(it) }?.let { return it.put("netz", "normal").put("konto", false) }
        } catch (_: Exception) {
        }
        if (plan.gesperrt && !Umleitung.an()) return aehnlichSuche(url)
        val info = try {
            mitWarten { StreamInfo.getInfo(ServiceList.YouTube, url) }
        } catch (e: Exception) {
            if (!gesperrt(e) || Umleitung.an()) throw e
            plan.zu()
            return aehnlichSuche(url)
        }
        return JSONObject().put("ok", true).put("api", API)
            .put("treffer", trefferJson(info.relatedItems.filterIsInstance<StreamInfoItem>()))
            .put("netz", "normal").put("konto", false)
    }

    private fun kanalTab(kanalUrl: String): org.schabi.newpipe.extractor.linkhandler.ListLinkHandler {
        val info = org.schabi.newpipe.extractor.channel.ChannelInfo.getInfo(ServiceList.YouTube, kanalUrl)
        return info.tabs.firstOrNull { it.contentFilters.contains(org.schabi.newpipe.extractor.channel.tabs.ChannelTabs.VIDEOS) }
            ?: info.tabs.first()
    }

    /** Neueste Videos eines Kanals (+ Name, Bild, Abonnenten); 1.24: auch Lives, Shorts, Playlists, Podcasts und die Suche im Kanal */
    fun kanal(kanalUrl: String, reiter: String = "", p: String = "", text: String = ""): JSONObject {
        if (reiter.isNotBlank() && reiter != "videos") {
            val (o, netz, konto) = mitStufen { Suche.kanalSeite(kanalUrl, reiter, p, text) }
            return (o ?: throw Fehler("leer", "Dieser Reiter ist gerade nicht lesbar")).put("netz", netz).put("konto", konto)
        }
        // 1.23: zuerst selbst, in der Sprache der App – NewPipe kann nur Englisch und bekommt automatisch übersetzte Titel
        try {
            val (o, netz, konto) = mitStufen { Suche.kanalSeite(kanalUrl) }
            if (o != null) return o.put("netz", netz).put("konto", konto)
        } catch (e: Throwable) {
            if (gesperrt(e)) throw e
        }
        val (paar, netz, konto) = mitStufen {
            val info = org.schabi.newpipe.extractor.channel.ChannelInfo.getInfo(ServiceList.YouTube, kanalUrl)
            val tab = info.tabs.firstOrNull { it.contentFilters.contains(org.schabi.newpipe.extractor.channel.tabs.ChannelTabs.VIDEOS) }
                ?: info.tabs.first()
            info to org.schabi.newpipe.extractor.channel.tabs.ChannelTabInfo.getInfo(ServiceList.YouTube, tab)
        }
        val (info, tab) = paar
        return JSONObject().put("ok", true).put("api", API)
            .put("name", info.name ?: "").put("bild", bild(info.avatars)).put("abonnenten", info.subscriberCount)
            .put("id", info.id ?: "").put("url", info.url ?: kanalUrl)
            .put("treffer", trefferJson(tab.relatedItems.filterIsInstance<StreamInfoItem>()))
            .put("weiter", merkmal("kanal", kanalUrl, tab.nextPage))
            .put("netz", netz).put("konto", konto)
    }

    /** Suchvorschläge beim Tippen */
    fun vorschlaege(text: String): JSONObject {
        val l = try {
            ServiceList.YouTube.suggestionExtractor.suggestionList(text)
        } catch (_: Exception) {
            emptyList()
        }
        return JSONObject().put("ok", true).put("api", API).put("vorschlaege", JSONArray(l.take(10)))
    }

    // ---------- Videoadressen ----------
    private fun ausInfo(info: StreamInfo, netz: String): JSONObject {
        val dauer = info.duration
        val o = JSONObject().put("ok", true).put("api", API)
            .put("url", info.url).put("titel", info.name ?: "").put("kanal", info.uploaderName ?: "")
            .put("kanalUrl", info.uploaderUrl ?: "").put("dauer", dauer).put("bild", bild(info.thumbnails))
            .put("kanalBild", try { bild(info.uploaderAvatars) } catch (_: Throwable) { "" })
            .put("abos", try { info.uploaderSubscriberCount } catch (_: Throwable) { -1L })
            .put("live", info.streamType == StreamType.LIVE_STREAM || info.streamType == StreamType.AUDIO_LIVE_STREAM)
            .put("aufrufe", info.viewCount)
            .put("likes", info.likeCount)
            .put("beschreibung", htmlText(info.description?.content ?: ""))
        // 1.18: Original statt automatisch übersetzter Beschreibung
        try {
            val id = info.id
            if (!id.isNullOrBlank()) Suche.original(id)?.let { (t, b) ->
                if (t.isNotBlank()) o.put("titel", t).put("titelSicher", true)
                if (b.isNotBlank()) o.put("beschreibung", b)
            }
        } catch (_: Throwable) {
        }
        o
            .put("hls", info.hlsUrl ?: "").put("dash", info.dashMpdUrl ?: "")
            .put("netz", netz).put("konto", false)
            // Kopfzeilen, die der Player beim Abspielen schicken sollte
            .put("kopf", JSONObject().put("User-Agent", UA).put("Origin", "https://www.youtube.com").put("Referer", "https://www.youtube.com/"))
        try {
            o.put("datum", info.uploadDate?.offsetDateTime()?.toInstant()?.toEpochMilli() ?: 0L)
        } catch (_: Exception) {
        }

        // Bild und Ton zusammen (meist 360p) – einfachster Weg
        val kombi = JSONArray()
        info.videoStreams.filter { it.isUrl }.forEach { s ->
            kombi.put(
                JSONObject().put("url", s.content).put("mime", s.format?.mimeType ?: "").put("hoehe", zeilen(s))
                    .put("fps", s.fps).put("codec", s.codec ?: "")
            )
        }
        o.put("kombi", kombi)

        // Nur Bild (HD) – mit fertigem DASH-Manifest, damit der Player in Stücken lädt (kein Drosseln)
        val video = JSONArray()
        info.videoOnlyStreams.filter { it.isUrl && zeilen(it) in 1..1080 }.forEach { s ->
            val j = JSONObject().put("url", s.content).put("mime", s.format?.mimeType ?: "").put("hoehe", zeilen(s))
                .put("fps", s.fps).put("codec", s.codec ?: "").put("bitrate", s.bitrate)
            manifest(s.content, s.itagItem, s.deliveryMethod, dauer)?.let { j.put("manifest", it) }
            video.put(j)
        }
        o.put("video", video)

        // 1.28: alles über 1080p für den Player, getrennt von „video“: ein älteres AI Snip nähme sonst von selbst 4K
        val hoch = JSONArray()
        info.videoOnlyStreams.filter { it.isUrl && zeilen(it) > 1080 }.forEach { s ->
            val m = try { manifest(s.content, s.itagItem, s.deliveryMethod, dauer) } catch (_: Exception) { null } ?: return@forEach
            hoch.put(
                JSONObject().put("url", s.content).put("mime", s.format?.mimeType ?: "").put("hoehe", zeilen(s))
                    .put("fps", s.fps).put("codec", s.codec ?: "").put("bitrate", s.bitrate).put("aufloesung", s.resolution ?: "").put("manifest", m)
            )
        }
        o.put("videoHoch", hoch)

        // ⬇ 1.17: Alle Bildspuren für den Download (144p … 4K/8K) mit Größe – ohne Manifest, der Player nutzt weiter „video“
        val alle = JSONArray()
        info.videoOnlyStreams.filter { it.isUrl }.forEach { s ->
            val laenge = try {
                s.itagItem?.contentLength ?: 0L
            } catch (_: Exception) {
                0L
            }
            alle.put(
                JSONObject().put("url", s.content).put("mime", s.format?.mimeType ?: "").put("hoehe", zeilen(s))
                    .put("fps", s.fps).put("codec", s.codec ?: "").put("bitrate", s.bitrate).put("groesse", laenge)
                    .put("aufloesung", s.resolution ?: "")
            )
        }
        o.put("videoAlle", alle)

        // Nur Ton – auch für „🎧 Nur Ton“
        val ton = JSONArray()
        info.audioStreams.filter { it.isUrl }.forEach { s ->
            val j = JSONObject().put("url", s.content).put("mime", s.format?.mimeType ?: "").put("bitrate", s.averageBitrate)
                .put("codec", s.codec ?: "").put("sprache", s.audioLocale?.toLanguageTag() ?: "")
                .put("groesse", try { s.itagItem?.contentLength ?: 0L } catch (_: Exception) { 0L })
                .put("spur", s.audioTrackName ?: "").put("typ", s.audioTrackType?.name ?: "")
            manifest(s.content, s.itagItem, s.deliveryMethod, dauer)?.let { j.put("manifest", it) }
            ton.put(j)
        }
        o.put("audio", ton)

        // Untertitel
        val ut = JSONArray()
        info.subtitles.filter { it.isUrl }.forEach { s ->
            ut.put(
                JSONObject().put("url", s.content).put("sprache", s.languageTag ?: "").put("auto", s.isAutoGenerated)
                    .put("mime", s.format?.mimeType ?: "").put("name", s.displayLanguageName ?: "")
            )
        }
        o.put("untertitel", ut)

        // 1.4: Vorschaubilder für die Zeitleiste (Storyboards – kleine Bilder, die YouTube selbst nutzt)
        val sb = JSONArray()
        try {
            info.previewFrames.forEach { f ->
                if (f.urls.isNotEmpty() && f.frameWidth > 0) sb.put(
                    JSONObject().put("urls", JSONArray(f.urls)).put("w", f.frameWidth).put("h", f.frameHeight)
                        .put("x", f.framesPerPageX).put("y", f.framesPerPageY).put("anzahl", f.totalCount).put("dauer", f.durationPerFrame)
                )
            }
        } catch (_: Exception) {
        }
        o.put("storyboards", sb)

        // Kapitel
        val kap = JSONArray()
        info.streamSegments.forEach { k -> kap.put(JSONObject().put("start", k.startTimeSeconds).put("titel", k.title ?: "")) }
        o.put("kapitel", kap)
        return o
    }

    /**
     * 1.27: Bildhöhe wie in „1080p“, bei Hochkant (Shorts) die kurze Seite. YouTube nennt dort 1920 Zeilen: Deshalb fielen 720p und 1080p
     * aus der Liste für den Player, und Shorts liefen höchstens mit 480×854.
     */
    private fun zeilen(s: VideoStream): Int = if (s.width > 0) minOf(s.width, s.height) else s.height

    private fun manifest(
        url: String, itag: org.schabi.newpipe.extractor.services.youtube.ItagItem?, art: DeliveryMethod, dauer: Long
    ): String? {
        if (itag == null || art != DeliveryMethod.PROGRESSIVE_HTTP) return null
        return try {
            YoutubeProgressiveDashManifestCreator.fromProgressiveStreamingUrl(url, itag, dauer)
        } catch (_: Exception) {
            null
        }
    }

    // ---------- Selbsttest ----------
    fun test(): JSONObject {
        val start = System.currentTimeMillis()
        val o = streams(TESTVIDEO)
        val gut = o.optJSONArray("audio")?.length() ?: 0
        if (gut == 0 && (o.optJSONArray("kombi")?.length() ?: 0) == 0 && o.optString("hls").isBlank()) throw Fehler("sonst", "Test-Video ohne abspielbare Adresse")
        Konto.letzterFehler = ""
        return JSONObject().put("ok", true).put("api", API).put("ms", System.currentTimeMillis() - start)
            .put("netz", o.optString("netz")).put("konto", o.optBoolean("konto"))
    }

    /** Stand für AI Snip und die Statusseite */
    fun info(): JSONObject = JSONObject().put("ok", true).put("api", API)
        .put("version", BuildConfig.VERSION_NAME).put("build", BuildConfig.VERSION_CODE).put("extractor", BuildConfig.EXTRACTOR)
        .put("kontoDa", Konto.da).put("kontoAktiv", Konto.aktiv).put("kontoSeit", Konto.aktivSeit)
        .put("naechsteProbe", if (Konto.aktiv) Konto.letzteProbe + 2 * 3_600_000L else 0L)
        .put("mobilVersuch", Konto.mobilVersuch).put("letzterFehler", Konto.letzterFehler)
        .put("captcha", Konto.pruefSeite.isNotBlank()).put("sperreSeit", plan.seit).put("probeUm", plan.probeUm)
        .put("freigabe", Konto.freigabeUm).put("mobilZuerstBis", Konto.mobilZuerstBis)

    fun fehlerJson(e: Throwable): JSONObject {
        val a = (e as? Fehler)?.art ?: art(e)
        if ((a == "bot" || a == "captcha") && !Umleitung.an()) Konto.letzterFehler = a
        return JSONObject().put("ok", false).put("api", API).put("fehler", a)
            .also { o -> (e as? Fehler)?.laender?.takeIf { it.isNotEmpty() }?.let { o.put("laender", JSONArray(it)) } }
            .put("text", (e as? Fehler)?.text ?: (e.message ?: e.javaClass.simpleName).take(200))
            .put("kontoDa", Konto.da).put("captcha", Konto.pruefSeite.isNotBlank()).put("wege", (e as? Fehler)?.wege.orEmpty())
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/java/com/mishkarockheart/aisnip/video/YtListe.kt")"
cat > 'app/src/main/java/com/mishkarockheart/aisnip/video/YtListe.kt' <<'AISNIP_EOF'
package com.mishkarockheart.aisnip.video

import org.json.JSONArray
import org.json.JSONObject

/**
 * 📋 1.23: Liest Videolisten direkt aus YouTubes Antworten (Kanal, ähnliche Videos) – auf Deutsch wie auf Englisch.
 * NewPipe fragt YouTube immer auf Englisch („en-GB“ ist dort die einzige Sprache) und bekommt dann automatisch übersetzte Titel.
 * Nur org.json, kein Android: Test in tools/YtListeTest.kt des AI-Snip-Projekts.
 */
object YtListe {
    fun text(o: JSONObject?): String {
        if (o == null) return ""
        for (k in listOf("simpleText", "content")) o.optString(k).takeIf { it.isNotBlank() }?.let { return it }
        val r = o.optJSONArray("runs") ?: return ""
        return (0 until r.length()).joinToString("") { r.optJSONObject(it)?.optString("text").orEmpty() }
    }

    fun sekunden(t: String): Long {
        val teile = t.split(':').mapNotNull { it.trim().toLongOrNull() }
        if (teile.isEmpty()) return 0
        return teile.fold(0L) { s, n -> s * 60 + n }
    }

    /** „1,6 Mio. Abonnenten“, „12.400 Abonnenten“, „1.5M subscribers“ → Zahl; -1 = keine */
    fun zahl(t: String): Long {
        val m = Regex("([\\d.,]+)[\\s\u00a0\u202f]*(Mio|Mrd|Tsd|[KkMmBb](?![A-Za-z]))?").find(t) ?: return -1L
        val roh = m.groupValues[1].trimEnd('.', ',')
        val f = when (m.groupValues[2].lowercase()) {
            "k", "tsd" -> 1_000.0; "m", "mio" -> 1_000_000.0; "b", "mrd" -> 1_000_000_000.0; else -> 1.0
        }
        val n = (if (f == 1.0) roh.replace(Regex("[.,]"), "") else roh.replace(",", ".")).toDoubleOrNull() ?: return -1L
        return (n * f).toLong()
    }

    /** „vor 6 Std.“, „vor 3 Tagen“, „Gestreamt vor 2 Wochen“ (auch englisch) → ungefährer Zeitpunkt, 0 = unbekannt */
    fun datum(t: String, jetzt: Long = System.currentTimeMillis()): Long {
        val m = Regex("(\\d+)[\\s\u00a0\u202f]*([A-Za-zÄÖÜäöü]+)").find(t) ?: return 0L
        val n = m.groupValues[1].toLongOrNull() ?: return 0L
        val e = m.groupValues[2].lowercase()
        val ms = when {
            e.startsWith("sec") || e.startsWith("sek") -> 1_000L
            e.startsWith("mi") -> 60_000L
            e.startsWith("h") || e.startsWith("std") || e.startsWith("stu") -> 3_600_000L
            e.startsWith("d") || e.startsWith("tag") -> 86_400_000L
            e.startsWith("w") -> 7 * 86_400_000L
            e.startsWith("mo") -> 30 * 86_400_000L
            e.startsWith("y") || e.startsWith("j") -> 365 * 86_400_000L
            else -> return 0L
        }
        return jetzt - n * ms
    }

    private fun bild(o: JSONObject?, name: String = "thumbnails"): String {
        val a = o?.optJSONArray(name) ?: return ""
        val u = a.optJSONObject(a.length() - 1)?.optString("url").orEmpty()
        return if (u.startsWith("//")) "https:$u" else u
    }

    /** alle Teile namens [name] unterhalb von [x], in der Reihenfolge der Seite */
    private fun alle(x: Any?, namen: Set<String>, aus: MutableList<Pair<String, JSONObject>> = ArrayList()): MutableList<Pair<String, JSONObject>> {
        when (x) {
            is JSONObject -> x.keys().forEach { k ->
                val v = x.opt(k)
                if (k in namen && v is JSONObject) aus += k to v else alle(v, namen, aus)
            }
            is JSONArray -> for (i in 0 until x.length()) alle(x.opt(i), namen, aus)
        }
        return aus
    }

    /** der Teil der Antwort, in dem die Liste steht (sonst kämen Sortier-Knöpfe und Werbung mit) */
    private fun listen(j: JSONObject): List<JSONArray> {
        val aus = ArrayList<JSONArray>()
        for (n in listOf("onResponseReceivedActions", "onResponseReceivedEndpoints")) {
            val a = j.optJSONArray(n) ?: continue
            for (i in 0 until a.length()) for (t in listOf("appendContinuationItemsAction", "reloadContinuationItemsCommand"))
                a.optJSONObject(i)?.optJSONObject(t)?.optJSONArray("continuationItems")?.let { aus += it }
        }
        if (aus.isNotEmpty()) return aus
        alle(j.optJSONObject("contents"), setOf("richGridRenderer", "secondaryResults")).forEach { (k, o) ->
            (if (k == "richGridRenderer") o.optJSONArray("contents") else o.optJSONObject("secondaryResults")?.optJSONArray("results") ?: o.optJSONArray("results"))?.let { aus += it }
        }
        // 1.24: Playlists und die Suche im Kanal stehen in einer einfachen Liste des gewählten Reiters
        if (aus.isEmpty()) reiterRoh(j).firstOrNull { it.optBoolean("selected") }?.optJSONObject("content")?.optJSONObject("sectionListRenderer")?.optJSONArray("contents")?.let { aus += it }
        return aus
    }

    // ---------- 1.24: Reiter eines Kanals ----------
    private fun reiterRoh(j: JSONObject): List<JSONObject> = alle(j.optJSONObject("contents"), setOf("tabRenderer", "expandableTabRenderer")).map { it.second }

    /** Ende der Adresse eines Reiters → Name in der App; gilt in jeder Sprache */
    private val REITER = mapOf("videos" to "videos", "streams" to "lives", "shorts" to "shorts", "playlists" to "playlists", "podcasts" to "podcasts", "search" to "suche")

    /** Welche Reiter hat dieser Kanal? [{art, p}] in der Reihenfolge von YouTube; p = Kennung für die Abfrage */
    fun reiter(j: JSONObject): JSONArray {
        val aus = JSONArray()
        val da = HashSet<String>()
        reiterRoh(j).forEach { r ->
            val e = r.optJSONObject("endpoint") ?: return@forEach
            val adresse = e.optJSONObject("commandMetadata")?.optJSONObject("webCommandMetadata")?.optString("url").orEmpty()
            val art = REITER[adresse.substringBefore('?').trimEnd('/').substringAfterLast('/')] ?: return@forEach
            val p = e.optJSONObject("browseEndpoint")?.optString("params").orEmpty()
            if (p.isNotBlank() && da.add(art)) aus.put(JSONObject().put("art", art).put("p", p))
        }
        return aus
    }

    /** „Neueste · Beliebt · Älteste“: [{text, an, c}] – alte und neue Form der Knöpfe */
    fun sortierung(j: JSONObject): JSONArray {
        val aus = JSONArray()
        alle(j, setOf("chipCloudChipRenderer", "chipViewModel")).forEach { (_, o) ->
            val c = alle(o, setOf("continuationCommand")).firstOrNull()?.second?.optString("token").orEmpty()
            val t = text(o.optJSONObject("text")).ifBlank { o.optString("text").takeIf { !it.startsWith("{") }.orEmpty() }
            val an = o.optBoolean("isSelected") || o.optBoolean("selected")
            if (t.isNotBlank() && (c.isNotBlank() || an)) aus.put(JSONObject().put("text", t).put("an", an).put("c", c))
        }
        return if (aus.length() in 2..4) aus else JSONArray()
    }

    /** Playlists und Podcasts: [{url, titel, bild, anzahl}] und das Merkmal für die nächste Seite */
    fun playlists(j: JSONObject): Pair<JSONArray, String> {
        val aus = JSONArray()
        val gesehen = HashSet<String>()
        var token = ""
        for (l in listen(j)) alle(l, setOf("lockupViewModel", "gridPlaylistRenderer", "playlistRenderer", "continuationItemRenderer")).forEach { (k, o) ->
            if (k == "continuationItemRenderer") {
                if (token.isBlank()) alle(o, setOf("continuationCommand")).firstOrNull()?.second?.optString("token")?.let { token = it }
                return@forEach
            }
            val neu = k == "lockupViewModel"
            if (neu && !Regex("PLAYLIST|PODCAST|ALBUM").containsMatchIn(o.optString("contentType"))) return@forEach
            val id = (if (neu) o.optString("contentId") else o.optString("playlistId")).takeIf { it.length > 11 } ?: return@forEach
            if (!gesehen.add(id)) return@forEach
            val titel = text(if (neu) o.optJSONObject("metadata")?.optJSONObject("lockupMetadataViewModel")?.optJSONObject("title") else o.optJSONObject("title")).ifBlank { return@forEach }
            val b = if (neu) bild(alle(o.optJSONObject("contentImage"), setOf("image")).firstOrNull()?.second, "sources") else bild(o.optJSONObject("thumbnail")).ifBlank { bild(o.optJSONArray("thumbnails")?.optJSONObject(0)) }
            val zahl = if (neu) alle(o.optJSONObject("contentImage"), setOf("thumbnailBadgeViewModel")).map { it.second.optString("text") }.firstOrNull { t -> t.any { it.isDigit() } }.orEmpty()
            else text(o.optJSONObject("videoCountShortText")).ifBlank { text(o.optJSONObject("videoCountText")) }.ifBlank { o.optString("videoCount") }
            aus.put(JSONObject().put("url", "https://www.youtube.com/playlist?list=$id").put("titel", titel).put("bild", b).put("anzahl", zahl(zahl).coerceAtLeast(0L)))
        }
        return aus to token
    }

    /** Beginn aus „Geplant für 28.12.26, 18:00“, „28. Dez. 2026, 18:00“, „Scheduled for 12/28/26, 6:00 PM“; 0 = nicht lesbar */
    fun geplant(t: String, zone: java.util.TimeZone = java.util.TimeZone.getDefault()): Long {
        val uhr = Regex("(\\d{1,2}):(\\d{2})[\\s\u00a0\u202f]*(AM|PM)?", RegexOption.IGNORE_CASE).findAll(t).lastOrNull() ?: return 0L
        var h = uhr.groupValues[1].toInt()
        val pm = uhr.groupValues[3].lowercase()
        if (pm == "pm" && h < 12) h += 12 else if (pm == "am" && h == 12) h = 0
        val d = Regex("(\\d{1,2})\\.\\s*(\\d{1,2})\\.\\s*(\\d{2,4})").find(t)?.let { Triple(it.groupValues[1], it.groupValues[2], it.groupValues[3]) }
            ?: Regex("(\\d{1,2})/(\\d{1,2})/(\\d{2,4})").find(t)?.let { Triple(it.groupValues[2], it.groupValues[1], it.groupValues[3]) }
            ?: Regex("(\\d{1,2})\\.\\s*([A-Za-zä]{3})[a-zä]*\\.?\\s*(\\d{4})").find(t)?.let { m ->
                MONATE.indexOfFirst { m.groupValues[2].lowercase() in it }.takeIf { it >= 0 }?.let { Triple(m.groupValues[1], (it + 1).toString(), m.groupValues[3]) }
            } ?: return 0L
        val jahr = d.third.toInt().let { if (it < 100) 2000 + it else it }
        val monat = d.second.toInt()
        if (monat !in 1..12) return 0L
        return java.util.GregorianCalendar(zone).apply { clear(); set(jahr, monat - 1, d.first.toInt(), h, uhr.groupValues[2].toInt()) }.timeInMillis
    }

    private val MONATE = listOf("jan", "feb", "mär mar mae", "apr", "mai may", "jun", "jul", "aug", "sep", "okt oct", "nov", "dez dec")
    private val GEPLANT = Regex("geplant|scheduled|premier|demnächst|upcoming|warten|waiting", RegexOption.IGNORE_CASE)

    /** Videos (Form wie im Rest des Moduls) und das Merkmal für die nächste Seite ("" = keine) */
    fun lesen(j: JSONObject, kanal: String = "", kanalUrl: String = ""): Pair<JSONArray, String> {
        val aus = JSONArray()
        val gesehen = HashSet<String>()
        var token = ""
        for (l in listen(j)) alle(l, setOf("videoRenderer", "compactVideoRenderer", "gridVideoRenderer", "lockupViewModel", "shortsLockupViewModel", "continuationItemRenderer")).forEach { (k, o) ->
            when (k) {
                "continuationItemRenderer" -> if (token.isBlank()) alle(o, setOf("continuationCommand")).firstOrNull()?.second?.optString("token")?.let { token = it }
                "lockupViewModel" -> kachel(o, kanal, kanalUrl)?.takeIf { gesehen.add(it.optString("url")) }?.let { aus.put(it) }
                "shortsLockupViewModel" -> kurz(o, kanal, kanalUrl)?.takeIf { gesehen.add(it.optString("url")) }?.let { aus.put(it) }
                else -> video(o, kanal, kanalUrl)?.takeIf { gesehen.add(it.optString("url")) }?.let { aus.put(it) }
            }
        }
        return aus to token
    }

    /** bisherige Form: videoRenderer, compactVideoRenderer, gridVideoRenderer */
    fun video(v: JSONObject, kanal: String = "", kanalUrl: String = ""): JSONObject? {
        val id = v.optString("videoId").takeIf { it.length == 11 } ?: return null
        val besitzer = (v.optJSONObject("ownerText") ?: v.optJSONObject("longBylineText") ?: v.optJSONObject("shortBylineText"))?.optJSONArray("runs")?.optJSONObject(0)
        val end = besitzer?.optJSONObject("navigationEndpoint")?.optJSONObject("browseEndpoint")
        val adresse = end?.optString("canonicalBaseUrl")?.ifBlank { null } ?: end?.optString("browseId")?.takeIf { it.startsWith("UC") }?.let { "/channel/$it" }
        val laengeText = v.optJSONObject("lengthText")
        val stil = alle(v.optJSONArray("thumbnailOverlays"), setOf("thumbnailOverlayTimeStatusRenderer")).firstOrNull()?.second
        val live = stil?.optString("style") == "LIVE" || (0 until (v.optJSONArray("badges")?.length() ?: 0)).any {
            v.optJSONArray("badges")?.optJSONObject(it)?.optJSONObject("metadataBadgeRenderer")?.optString("style") == "BADGE_STYLE_TYPE_LIVE_NOW"
        }
        val wann = text(v.optJSONObject("publishedTimeText"))
        // angekündigt: Beginn statt Upload-Zeit
        val beginn = v.optJSONObject("upcomingEventData")?.optString("startTime")?.toLongOrNull()?.let { it * 1000 } ?: 0L
        val aufrufe = text(v.optJSONObject("viewCountText")).ifBlank { text(v.optJSONObject("shortViewCountText")) }
        return fertig(
            id, text(v.optJSONObject("title")), besitzer?.optString("text")?.ifBlank { null } ?: kanal, adresse?.let { "https://www.youtube.com$it" } ?: kanalUrl,
            sekunden(text(laengeText).ifBlank { text(stil?.optJSONObject("text")) }), bild(v.optJSONObject("thumbnail")), wann, beginn, live, stil?.optString("style") == "SHORTS", aufrufe
        ).also { if (beginn > 0 || stil?.optString("style") == "UPCOMING") it.put("geplant", true) }
    }

    /** 1.24: Kacheln im Reiter „Shorts“ */
    private fun kurz(o: JSONObject, kanal: String, kanalUrl: String): JSONObject? {
        val id = alle(o.optJSONObject("onTap"), setOf("reelWatchEndpoint")).firstOrNull()?.second?.optString("videoId")?.takeIf { it.length == 11 }
            ?: o.optString("entityId").substringAfterLast("item-").takeIf { it.length == 11 } ?: return null
        val m = o.optJSONObject("overlayMetadata")
        val titel = text(m?.optJSONObject("primaryText")).ifBlank { o.optString("accessibilityText").substringBefore(',') }.ifBlank { return null }
        val b = bild(o.optJSONObject("thumbnail"), "sources").ifBlank { bild(alle(o.optJSONObject("thumbnailViewModel"), setOf("image")).firstOrNull()?.second, "sources") }
        return fertig(id, titel, kanal, kanalUrl, 0L, b, "", 0L, false, true, text(m?.optJSONObject("secondaryText")))
    }

    /** neue Form (YouTube stellt nach und nach um): lockupViewModel */
    private fun kachel(o: JSONObject, kanal: String, kanalUrl: String): JSONObject? {
        val art = o.optString("contentType")
        if (art.isNotBlank() && !art.contains("VIDEO")) return null
        val id = o.optString("contentId").takeIf { it.length == 11 } ?: return null
        val m = o.optJSONObject("metadata")?.optJSONObject("lockupMetadataViewModel")
        val titel = text(m?.optJSONObject("title")).ifBlank { return null }
        // je Zeile „Kanal“ bzw. „273 Tsd. Aufrufe“ · „vor 4 Tagen“
        val angaben = ArrayList<String>()
        alle(m?.optJSONObject("metadata"), setOf("contentMetadataViewModel")).firstOrNull()?.second?.optJSONArray("metadataRows")?.let { r ->
            for (i in 0 until r.length()) r.optJSONObject(i)?.optJSONArray("metadataParts")?.let { p -> for (n in 0 until p.length()) angaben += text(p.optJSONObject(n)?.optJSONObject("text")) }
        }
        val aufrufe = angaben.firstOrNull { ZUSCHAUER.containsMatchIn(it) }.orEmpty()
        val wann = angaben.firstOrNull { it != aufrufe && Regex("\\d").containsMatchIn(it) && (it.contains("vor ", true) || it.contains(" ago", true)) }.orEmpty()
        val name = angaben.firstOrNull { it.isNotBlank() && it != aufrufe && it != wann }.orEmpty()
        val abzeichen = alle(o.optJSONObject("contentImage"), setOf("thumbnailBadgeViewModel")).map { it.second }
        val live = abzeichen.any { it.optString("badgeStyle").contains("LIVE") } || Regex("Zuschauer|watching", RegexOption.IGNORE_CASE).containsMatchIn(aufrufe)
        val dauer = abzeichen.map { it.optString("text") }.firstOrNull { Regex("\\d+(:\\d\\d)+").matches(it.trim()) }.orEmpty()
        // 1.24: angekündigt – die neue Form nennt den Beginn nur als Text
        val plan = !live && (angaben.any { GEPLANT.containsMatchIn(it) } || abzeichen.any { GEPLANT.containsMatchIn(it.optString("text")) || it.optString("badgeStyle").contains("UPCOMING") })
        val beginn = if (plan) angaben.firstNotNullOfOrNull { geplant(it).takeIf { b -> b > 0 } } ?: 0L else 0L
        val sprung = alle(m, setOf("browseEndpoint")).firstOrNull()?.second
        val adresse = sprung?.optString("canonicalBaseUrl")?.ifBlank { null } ?: sprung?.optString("browseId")?.takeIf { it.startsWith("UC") }?.let { "/channel/$it" }
        val b = alle(o.optJSONObject("contentImage"), setOf("image")).firstOrNull()?.second
        return fertig(id, titel, kanal.ifBlank { name }, kanalUrl.ifBlank { adresse?.let { "https://www.youtube.com$it" }.orEmpty() }, sekunden(dauer), bild(b, "sources"), wann, beginn, live, false, aufrufe).also { if (plan) it.put("geplant", true) }
    }

    private val ZUSCHAUER = Regex("Aufruf|views?\\b|Zuschauer|watching", RegexOption.IGNORE_CASE)

    private fun fertig(id: String, titel: String, kanal: String, kanalUrl: String, dauer: Long, bild: String, wann: String, beginn: Long, live: Boolean, shorts: Boolean, aufrufe: String) = JSONObject()
        .put("url", "https://www.youtube.com/watch?v=$id").put("titel", titel).put("kanal", kanal).put("kanalUrl", kanalUrl)
        .put("dauer", dauer).put("bild", bild.substringBefore('?').ifBlank { "https://i.ytimg.com/vi/$id/hqdefault.jpg" })
        .put("datum", if (live) System.currentTimeMillis() else if (beginn > 0) beginn else datum(wann)).put("datumText", wann)
        .put("live", live).put("shorts", shorts).put("aufrufe", zahl(aufrufe).coerceAtLeast(0L)).put("geprueft", false)

    /** Kopf der Kanalseite: id, name, bild, abos (-1 = unbekannt); null = keine Kanalseite */
    fun kopf(j: JSONObject): JSONObject? {
        val m = j.optJSONObject("metadata")?.optJSONObject("channelMetadataRenderer") ?: return null
        val name = m.optString("title").ifBlank { return null }
        var abos = -1L
        fun suchen(x: Any?) {
            if (abos >= 0) return
            when (x) {
                is String -> if (x.length < 60 && Regex("\\d").containsMatchIn(x) && Regex("Abonnent|subscriber", RegexOption.IGNORE_CASE).containsMatchIn(x)) abos = zahl(x)
                is JSONObject -> x.keys().forEach { suchen(x.opt(it)) }
                is JSONArray -> for (i in 0 until x.length()) suchen(x.opt(i))
            }
        }
        suchen(j.optJSONObject("header"))
        return JSONObject().put("name", name).put("id", m.optString("externalId")).put("bild", bild(m.optJSONObject("avatar"))).put("abos", abos)
    }
}
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/res/drawable/ic_vorne.xml")"
cat > 'app/src/main/res/drawable/ic_vorne.xml' <<'AISNIP_EOF'
<?xml version="1.0" encoding="utf-8"?>
<!-- Abgerundetes Bildschirm-Rechteck mit Abspiel-Dreieck – im Stil von AI Snip -->
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp"
    android:height="108dp"
    android:viewportWidth="108"
    android:viewportHeight="108">
    <path
        android:fillColor="#FFB9A7FF"
        android:pathData="M34,38 h40 a8,8 0 0 1 8,8 v18 a8,8 0 0 1 -8,8 h-40 a8,8 0 0 1 -8,-8 v-18 a8,8 0 0 1 8,-8 z" />
    <path
        android:fillColor="#FF2A2440"
        android:pathData="M49,46 L63,55 L49,64 Z" />
    <path
        android:fillColor="#FFFFC857"
        android:pathData="M76,30 l2,5 l5,2 l-5,2 l-2,5 l-2,-5 l-5,-2 l5,-2 z" />
</vector>
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml")"
cat > 'app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml' <<'AISNIP_EOF'
<?xml version="1.0" encoding="utf-8"?>
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
    <background android:drawable="@color/icon_hinten" />
    <foreground android:drawable="@drawable/ic_vorne" />
    <monochrome android:drawable="@drawable/ic_vorne" />
</adaptive-icon>
AISNIP_EOF

mkdir -p "$(dirname "app/src/main/res/values/themes.xml")"
cat > 'app/src/main/res/values/themes.xml' <<'AISNIP_EOF'
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <style name="Thema" parent="android:Theme.Material.NoActionBar">
        <item name="android:statusBarColor">@android:color/transparent</item>
        <item name="android:navigationBarColor">@android:color/transparent</item>
        <item name="android:windowBackground">@color/hintergrund</item>
    </style>
    <color name="hintergrund">#FF15131C</color>
    <color name="icon_hinten">#FF2A2440</color>
</resources>
AISNIP_EOF

mkdir -p "$(dirname "build.gradle.kts")"
cat > 'build.gradle.kts' <<'AISNIP_EOF'
plugins {
    id("com.android.application") version "8.7.3" apply false
    id("org.jetbrains.kotlin.android") version "2.0.21" apply false
    id("org.jetbrains.kotlin.plugin.compose") version "2.0.21" apply false
}
AISNIP_EOF

mkdir -p "$(dirname "gradle.properties")"
cat > 'gradle.properties' <<'AISNIP_EOF'
org.gradle.jvmargs=-Xmx4g -Dfile.encoding=UTF-8
android.useAndroidX=true
android.nonTransitiveRClass=true
kotlin.code.style=official
AISNIP_EOF

mkdir -p "$(dirname "settings.gradle.kts")"
cat > 'settings.gradle.kts' <<'AISNIP_EOF'
pluginManagement { repositories { google(); mavenCentral(); gradlePluginPortal() } }
dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.FAIL_ON_PROJECT_REPOS)
    repositories {
        google()
        mavenCentral()
        // NewPipe Extractor (GPL-3) liegt bei JitPack
        maven { url = uri("https://jitpack.io") }
    }
}
rootProject.name = "AISnipVideo"
include(":app")
AISNIP_EOF

echo "Projekt erzeugt: $(find . -type f | wc -l) Dateien"
