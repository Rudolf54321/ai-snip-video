#!/bin/bash
# AI Snip Video 1.20 – erzeugt das komplette Android-Projekt im Ordner "aisnipvideo".
# Freie Software unter GPL-3. Entwickelt von Mishka Rockheart.
set -e
rm -rf aisnipvideo
mkdir -p aisnipvideo
cd aisnipvideo

mkdir -p "$(dirname "NEUES.md")"
cat > 'NEUES.md' <<'AISNIP_EOF'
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
1.20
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
 *  - art = "captcha": die Sperre lösen. 1.20: „url“ = das gesperrte Video. Das Fenster zeigt genau dieses Video und schließt sich erst, wenn das Modul
 *    es wirklich laden kann (vorher: YouTube-Startseite, sofort wieder zu, gelöst war nichts).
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
            text = if (art == "captcha") "🤖 YouTube prüft gerade. Bitte lösen – das Fenster schließt sich von selbst, sobald das Video geht."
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
            dazu(knopf("🔑 Anmelden") { web.loadUrl(ANMELDEN) })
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

        web.loadUrl(
            if (art != "captcha") ANMELDEN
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
     * Kann das Modul das Video jetzt laden? Von selbst nur, wenn sich seit der letzten Prüfung etwas geändert hat, höchstens alle 8 s und 8-mal –
     * jede Prüfung ist selbst eine Anfrage an YouTube.
     */
    private fun testen(vonHand: Boolean) {
        if (fertig || prueft || !vonHand && bleiben) return
        val c = cookies()
        val seite = web.url.orEmpty()
        val jetzt = System.currentTimeMillis()
        if (!vonHand) {
            if ("youtube.com" !in seite.substringBefore('?') || c.isBlank() || c == geprueftMit || jetzt - geprueftUm < 8_000 || vonSelbst >= 8) return
            vonSelbst++
        }
        prueft = true
        geprueftUm = jetzt
        geprueftMit = c
        if (vonHand) hinweis.text = "⏳ Prüft, ob das Video jetzt geht …"
        // Die Freigabe (GOOGLE_ABUSE_EXEMPTION) setzt Google auf google.com – mitnehmen
        val freigabe = CookieManager.getInstance().getCookie("https://www.google.com").orEmpty().split(';').map { it.trim() }.filter { it.startsWith("GOOGLE_ABUSE_EXEMPTION=") }
        Thread {
            val altCaptcha = Konto.captcha
            val altKonto = Konto.konto
            var r = "sonst"
            var mitKonto = false
            try {
                // 1. nur mit der Freigabe, ohne Konto
                Konto.captchaSpeichern((listOf(Konto.ohneAnmeldung(c)) + freigabe).filter { it.isNotBlank() }.joinToString("; "))
                r = Werk.geht(this, video, mitKonto = false)
                // 2. im Fenster angemeldet → mit diesem Konto
                if (r != "ok" && "SAPISID=" in c) {
                    Konto.kontoSpeichern(c)
                    r = Werk.geht(this, video, mitKonto = true)
                    mitKonto = r == "ok"
                }
            } catch (_: Throwable) {
                r = "sonst"
            }
            if (r != "ok") {
                Konto.captchaSpeichern(altCaptcha)
                if (altKonto.isNotBlank()) Konto.kontoSpeichern(altKonto)
            } else if (mitKonto) {
                Konto.ruheBis = 0L
                Konto.letzteProbe = System.currentTimeMillis()
                Konto.aktiv = true
            }
            runOnUiThread {
                prueft = false
                if (isFinishing) return@runOnUiThread
                if (r == "ok") geloest(if (mitKonto) "✅ Gelöst – mit deinem Konto" else "✅ Gelöst – das Video startet")
                else if (vonHand) hinweis.text = when (r) {
                    "netz" -> "⚠ Kein Internet."
                    else -> "⚠ YouTube sperrt noch. Captcha lösen, anmelden oder über Mobilfunk versuchen."
                }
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
            val r = try { Werk.geht(this, video, mitKonto = false, mobil = true) } catch (_: Throwable) { "sonst" }
            if (r == "ok") Werk.mobilMerken()
            runOnUiThread {
                prueft = false
                if (isFinishing) return@runOnUiThread
                if (r == "ok") geloest("📶 Geht über Mobilfunk – das Video startet")
                else hinweis.text = if (r == "kein") "⚠ Kein Mobilfunk. Sind mobile Daten an und der Flugmodus aus?" else "⚠ Auch über Mobilfunk gesperrt. Captcha lösen oder anmelden."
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
        // Gleich ehrlich prüfen, ob es mit dem Konto klappt
        Thread {
            val r = Werk.kontoTesten(this)
            if (r == "ok") {
                Konto.ruheBis = 0L
                Konto.freigabeUm = System.currentTimeMillis()
            }
            runOnUiThread {
                Toast.makeText(
                    this,
                    if (r == "ok") "✅ Angemeldet und getestet – das Konto wird nur bei einer Sperre benutzt"
                    else "⚠ Angemeldet, aber YouTube sperrt auch mit Konto ($r). Captcha lösen oder später nochmal.",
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

    private companion object {
        const val ANMELDEN = "https://accounts.google.com/ServiceLogin?service=youtube&uilel=3&passive=true&hl=de" +
            "&continue=https%3A%2F%2Fwww.youtube.com%2Fsignin%3Faction_handle_signin%3Dtrue%26app%3Dm%26hl%3Dde%26next%3Dhttps%253A%252F%252Fm.youtube.com%252F"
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
        val con = (Netz.mobil?.openConnection(ziel) ?: ziel.openConnection()) as HttpURLConnection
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
        Konto.kopf(url).forEach { (k, v) ->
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
        if (zuletzt.contains("google.com/sorry")) Konto.pruefSeite = zuletzt
        if (zuletzt.contains("google.com/sorry")) throw ReCaptchaException("reCaptcha Challenge requested", zuletzt)
        return Response(code, con.responseMessage ?: "", kopf, text, zuletzt)
    }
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
            when (method) {
                "info" -> Werk.info()
                "suche" -> Werk.suche(
                    arg.orEmpty(), (extras?.getInt("max", 20) ?: 20).coerceIn(1, 50),
                    extras?.getString("zeit").orEmpty(), extras?.getString("filter").orEmpty()
                )
                // 1.12: 💿 alle Titel einer Playlist / eines Albums
                "playlist" -> Werk.playlist(arg.orEmpty())
                "streams" -> Werk.streams(arg.orEmpty())
                "test" -> Werk.test()
                "weiter" -> Werk.weiter(arg.orEmpty())
                "aehnlich" -> Werk.aehnlich(arg.orEmpty())
                "kanal" -> Werk.kanal(arg.orEmpty())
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
                                (if (o.optString("netz") == "mobil") " · über Mobilfunk" else "") +
                                (if (o.optBoolean("konto")) " · mit Konto" else " · ohne Konto") + ")"
                        } else "❌ " + o.optString("text")
                        testet = false
                        neu++
                    }
                }
            ) { Text("▶ YouTube testen") }
            if (test.isNotBlank()) Text(test, style = MaterialTheme.typography.bodyMedium)
        }

        Karte {
            Text("🔑 YouTube-Konto (nur bei Sperre)", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
            Text(
                "Standard ist ohne Konto. Sperrt YouTube („Bestätige, dass du kein Bot bist“), versucht das Modul es zuerst über " +
                    "Mobilfunk, dann mit dem Konto – und schaltet alle 2 Stunden zurück, sobald es ohne geht.\n\n" +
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
    fun originalBeschreibung(videoId: String): String? = try {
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
        else JSONObject(a.responseBody() ?: "{}").optJSONObject("videoDetails")?.optString("shortDescription")?.takeIf { it.isNotBlank() }
    } catch (_: Throwable) {
        null
    }

    private fun anfrage(koerper: JSONObject): JSONObject {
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
            "https://www.youtube.com/youtubei/v1/search?prettyPrint=false", kopf, koerper.toString().toByteArray()
        )
        if (a.responseCode() == 429) throw Werk.Fehler("bot", "YouTube bremst gerade (HTTP 429)")
        if (a.responseCode() >= 400) throw Werk.Fehler("netz", "YouTube-Suche nicht erreichbar (HTTP ${a.responseCode()})")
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
        reihe.take(max).forEach { v -> video(v)?.let { treffer.put(it) } }
        val weiter = if (token.isBlank()) "" else android.util.Base64.encodeToString(
            JSONObject().put("art", "zsuche").put("wert", begriff).put("zeit", zeit).put("c", token).toString().toByteArray(),
            android.util.Base64.NO_WRAP
        )
        return JSONObject().put("ok", true).put("api", Werk.API).put("treffer", treffer).put("weiter", weiter).put("zeit", zeit)
            .put("kanaele", kanaele)
    }

    /** „1,6 Mio. Abonnenten“, „12.400 Abonnenten“, „1.5M subscribers“ → Zahl (1.13: YouTube antwortet jetzt deutsch) */
    private fun zahl(t: String): Long {
        val m = Regex("([\\d.,]+)\\s*(Mio|Mrd|Tsd|[KkMmBb])?").find(t) ?: return -1L
        val roh = m.groupValues[1].trimEnd('.', ',')
        val f = when (m.groupValues[2].lowercase()) {
            "k", "tsd" -> 1_000.0; "m", "mio" -> 1_000_000.0; "b", "mrd" -> 1_000_000_000.0; else -> 1.0
        }
        val n = (if (f == 1.0) roh.replace(Regex("[.,]"), "") else roh.replace(",", ".")).toDoubleOrNull() ?: return -1L
        return (n * f).toLong()
    }

    /** 👤 Kanal-Treffer (oben in der Suche): id, Name, Bild, Abonnenten */
    private fun kanal(c: JSONObject): JSONObject? {
        val id = c.optString("channelId").takeIf { it.startsWith("UC") } ?: return null
        val bilder = c.optJSONObject("thumbnail")?.optJSONArray("thumbnails")
        var bild = if (bilder != null && bilder.length() > 0) bilder.getJSONObject(bilder.length() - 1).optString("url") else ""
        if (bild.startsWith("//")) bild = "https:$bild"
        // YouTube vertauscht je nach Kanal die Felder (@Name ↔ Abonnenten)
        val a = text(c.optJSONObject("subscriberCountText"))
        val b = text(c.optJSONObject("videoCountText"))
        val abos = listOf(a, b).firstOrNull { it.contains("subscriber", true) || it.contains("Abo", true) }?.let { zahl(it) } ?: -1L
        val handle = listOf(a, b).firstOrNull { it.startsWith("@") }.orEmpty()
        return JSONObject().put("id", id).put("name", text(c.optJSONObject("title"))).put("bild", bild)
            .put("abos", abos).put("handle", handle).put("url", "https://www.youtube.com/channel/$id")
    }

    private fun text(o: JSONObject?): String {
        if (o == null) return ""
        o.optString("simpleText").takeIf { it.isNotBlank() }?.let { return it }
        val r = o.optJSONArray("runs") ?: return ""
        return (0 until r.length()).joinToString("") { r.getJSONObject(it).optString("text") }
    }

    private fun sekunden(t: String): Long {
        val teile = t.split(':').mapNotNull { it.trim().toLongOrNull() }
        if (teile.isEmpty()) return 0
        return teile.fold(0L) { s, n -> s * 60 + n }
    }

    /** „vor 6 Std.“, „vor 3 Tagen“, „Gestreamt vor 2 Wochen“ (auch englisch) → ungefährer Zeitpunkt */
    private fun datum(t: String): Long {
        val m = Regex("(\\d+)\\s*([A-Za-zÄÖÜäöü]+)").find(t) ?: return 0L
        val n = m.groupValues[1].toLong()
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
        return System.currentTimeMillis() - n * ms
    }

    private fun video(v: JSONObject): JSONObject? {
        val id = v.optString("videoId").takeIf { it.length == 11 } ?: return null
        val besitzer = v.optJSONObject("ownerText")?.optJSONArray("runs")?.optJSONObject(0)
        val kanalUrl = besitzer?.optJSONObject("navigationEndpoint")?.optJSONObject("browseEndpoint")?.optString("canonicalBaseUrl").orEmpty()
        val bilder = v.optJSONObject("thumbnail")?.optJSONArray("thumbnails")
        val bild = if (bilder != null && bilder.length() > 0) bilder.getJSONObject(bilder.length() - 1).optString("url").substringBefore('?') else ""
        val laenge = text(v.optJSONObject("lengthText"))
        var live = false
        val abzeichen = v.optJSONArray("badges") ?: JSONArray()
        for (i in 0 until abzeichen.length()) {
            if (abzeichen.optJSONObject(i)?.optJSONObject("metadataBadgeRenderer")?.optString("style") == "BADGE_STYLE_TYPE_LIVE_NOW") live = true
        }
        val wann = text(v.optJSONObject("publishedTimeText"))
        val aufrufe = Regex("[\\d,.]+").find(text(v.optJSONObject("viewCountText")))?.value?.replace(Regex("[,.]"), "")?.toLongOrNull() ?: 0L
        return JSONObject()
            .put("url", "https://www.youtube.com/watch?v=$id").put("titel", text(v.optJSONObject("title")))
            .put("kanal", besitzer?.optString("text").orEmpty())
            .put("kanalUrl", if (kanalUrl.isNotBlank()) "https://www.youtube.com$kanalUrl" else "")
            .put("dauer", sekunden(laenge)).put("bild", bild)
            .put("datum", if (live) System.currentTimeMillis() else datum(wann)).put("datumText", wann)
            .put("live", live).put("shorts", false).put("aufrufe", aufrufe).put("geprueft", false)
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

/**
 * Die eigentliche Arbeit: YouTube durchsuchen und die Videoadressen holen – ohne Werbung.
 * Bei einer Sperre stufenweise: 1. Mobilfunk · 2. Konto (falls hinterlegt) · sonst Fehler „bot“/„captcha“ an AI Snip.
 * Antworten sind JSON (Version [API]) – AI Snip kennt nur dieses Format, keinen Code des Moduls.
 */
object Werk {
    /** Version der Schnittstelle zu AI Snip – bei Änderungen am Format erhöhen */
    const val API = 8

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
    class Fehler(val art: String, val text: String, val wege: String = "") : Exception(text)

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

    private fun <T> mitWarten(block: () -> T): T {
        var letzte: Exception? = null
        for (versuch in 0..2) {
            try {
                return block()
            } catch (e: Exception) {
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

    /**
     * 1.20: Lässt YouTube dieses Video jetzt durch? „ok“ oder „bot“/„captcha“/„netz“. Ist das Video selbst weg (privat, gelöscht …), ist die Sperre trotzdem gelöst.
     * [mobil] = über Mobilfunk („kein“ = nicht verfügbar)
     */
    fun geht(ctx: Context, url: String, mitKonto: Boolean, mobil: Boolean = false): String {
        init(ctx)
        val vorher = Konto.aktiv
        if (vorher != mitKonto) Konto.aktiv = mitKonto
        return try {
            val u = url.ifBlank { TESTVIDEO }
            if (mobil) Netz.mitMobil(app) { StreamInfo.getInfo(ServiceList.YouTube, u) } ?: return "kein"
            else StreamInfo.getInfo(ServiceList.YouTube, u)
            "ok"
        } catch (e: Exception) {
            art(e).let { if (it == "bot" || it == "captcha" || it == "netz") it else "ok" }
        } finally {
            if (vorher != mitKonto) Konto.aktiv = vorher
        }
    }

    fun mobilMerken() { Konto.mobilVersuch = true; Konto.mobilZuerstBis = System.currentTimeMillis() + MOBIL_ZUERST_MS }

    /** Nach dem Anmelden: klappt ein Testvideo mit dem Konto? „ok“ oder die Fehlerart */
    fun kontoTesten(ctx: Context): String {
        init(ctx)
        val vorher = Konto.aktiv
        Konto.aktiv = true
        return try {
            StreamInfo.getInfo(ServiceList.YouTube, TESTVIDEO)
            "ok"
        } catch (e: Exception) {
            art(e)
        } finally {
            Konto.aktiv = vorher
        }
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

    /** Ähnliche Videos (YouTube-Vorschläge zu einem Video) */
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

    fun aehnlich(url: String): JSONObject {
        val (info, netz, konto) = mitStufen { mitWarten { StreamInfo.getInfo(ServiceList.YouTube, url) } }
        return JSONObject().put("ok", true).put("api", API)
            .put("treffer", trefferJson(info.relatedItems.filterIsInstance<StreamInfoItem>()))
            .put("netz", netz).put("konto", konto)
    }

    private fun kanalTab(kanalUrl: String): org.schabi.newpipe.extractor.linkhandler.ListLinkHandler {
        val info = org.schabi.newpipe.extractor.channel.ChannelInfo.getInfo(ServiceList.YouTube, kanalUrl)
        return info.tabs.firstOrNull { it.contentFilters.contains(org.schabi.newpipe.extractor.channel.tabs.ChannelTabs.VIDEOS) }
            ?: info.tabs.first()
    }

    /** Neueste Videos eines Kanals (+ Name, Bild, Abonnenten) */
    fun kanal(kanalUrl: String): JSONObject {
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
    fun streams(url: String): JSONObject {
        val (info, netz, konto) = mitStufen { mitWarten { StreamInfo.getInfo(ServiceList.YouTube, url) } }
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
            if (!id.isNullOrBlank()) Suche.originalBeschreibung(id)?.let { o.put("beschreibung", it) }
        } catch (_: Throwable) {
        }
        o
            .put("hls", info.hlsUrl ?: "").put("dash", info.dashMpdUrl ?: "")
            .put("netz", netz).put("konto", konto)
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
                JSONObject().put("url", s.content).put("mime", s.format?.mimeType ?: "").put("hoehe", s.height)
                    .put("fps", s.fps).put("codec", s.codec ?: "")
            )
        }
        o.put("kombi", kombi)

        // Nur Bild (HD) – mit fertigem DASH-Manifest, damit der Player in Stücken lädt (kein Drosseln)
        val video = JSONArray()
        info.videoOnlyStreams.filter { it.isUrl && it.height in 1..1080 }.forEach { s ->
            val j = JSONObject().put("url", s.content).put("mime", s.format?.mimeType ?: "").put("hoehe", s.height)
                .put("fps", s.fps).put("codec", s.codec ?: "").put("bitrate", s.bitrate)
            manifest(s.content, s.itagItem, s.deliveryMethod, dauer)?.let { j.put("manifest", it) }
            video.put(j)
        }
        o.put("video", video)

        // ⬇ 1.17: Alle Bildspuren für den Download (144p … 4K/8K) mit Größe – ohne Manifest, der Player nutzt weiter „video“
        val alle = JSONArray()
        info.videoOnlyStreams.filter { it.isUrl }.forEach { s ->
            val laenge = try {
                s.itagItem?.contentLength ?: 0L
            } catch (_: Exception) {
                0L
            }
            alle.put(
                JSONObject().put("url", s.content).put("mime", s.format?.mimeType ?: "").put("hoehe", s.height)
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
        if (gut == 0 && (o.optJSONArray("kombi")?.length() ?: 0) == 0) throw Fehler("sonst", "Test-Video ohne abspielbare Adresse")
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
        .put("freigabe", Konto.freigabeUm).put("mobilZuerstBis", Konto.mobilZuerstBis)

    fun fehlerJson(e: Throwable): JSONObject {
        val a = (e as? Fehler)?.art ?: art(e)
        if (a == "bot" || a == "captcha") Konto.letzterFehler = a
        return JSONObject().put("ok", false).put("api", API).put("fehler", a)
            .put("text", (e as? Fehler)?.text ?: (e.message ?: e.javaClass.simpleName).take(200))
            .put("kontoDa", Konto.da).put("wege", (e as? Fehler)?.wege.orEmpty())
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
