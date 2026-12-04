#!/bin/bash
# AI Snip Video 1.1 – erzeugt das komplette Android-Projekt im Ordner "aisnipvideo".
# Freie Software unter GPL-3. Entwickelt von Mishka Rockheart.
set -e
rm -rf aisnipvideo
mkdir -p aisnipvideo
cd aisnipvideo

mkdir -p "$(dirname "NEUES.md")"
cat > 'NEUES.md' <<'AISNIP_EOF'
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
1.1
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
 *  - art = "captcha": „Ich bin kein Roboter“ lösen – ganz ohne Konto
 * Die Cookies landen verschlüsselt nur im Modul. AI Snip sieht weder Passwort noch Cookies.
 */
class Anmelden : ComponentActivity() {
    private lateinit var web: WebView
    private var art = "konto"
    private var fertig = false

    @SuppressLint("SetJavaScriptEnabled")
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        Konto.init(this)
        art = intent.getStringExtra("art") ?: "konto"

        val dunkel = Color.parseColor("#FF15131C")
        val kopf = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setBackgroundColor(Color.parseColor("#FF2A2440"))
            setPadding(32, 24, 16, 24)
        }
        val hinweis = TextView(this).apply {
            text = if (art == "captcha") "🤖 Captcha lösen – danach „Fertig“ tippen"
            else "🔑 Bei YouTube anmelden – am besten mit einem Zweitkonto"
            setTextColor(Color.WHITE)
            textSize = 15f
        }
        val knopf = Button(this).apply {
            text = "Fertig"
            setOnClickListener { pruefen(true) }
        }
        kopf.addView(hinweis, LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f))
        kopf.addView(knopf)

        web = WebView(this)
        val cm = CookieManager.getInstance()
        cm.setAcceptCookie(true)
        cm.setAcceptThirdPartyCookies(web, true)
        web.settings.javaScriptEnabled = true
        web.settings.domStorageEnabled = true
        // Google lässt eingebettete Browser oft nicht anmelden – darum als normaler Firefox
        web.settings.userAgentString = "Mozilla/5.0 (Android 15; Mobile; rv:140.0) Gecko/140.0 Firefox/140.0"
        web.webViewClient = object : WebViewClient() {
            override fun onPageFinished(view: WebView?, url: String?) {
                pruefen(false)
            }
        }

        val wurzel = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setBackgroundColor(dunkel)
            addView(kopf)
            addView(web, LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f))
        }
        ViewCompat.setOnApplyWindowInsetsListener(wurzel) { v, ins ->
            val r = ins.getInsets(WindowInsetsCompat.Type.systemBars() or WindowInsetsCompat.Type.ime())
            v.setPadding(r.left, r.top, r.right, r.bottom)
            ins
        }
        setContentView(wurzel)

        web.loadUrl(
            if (art == "captcha") "https://www.youtube.com/"
            else "https://accounts.google.com/ServiceLogin?service=youtube&uilel=3&passive=true&hl=de" +
                "&continue=https%3A%2F%2Fwww.youtube.com%2Fsignin%3Faction_handle_signin%3Dtrue%26app%3Dm%26hl%3Dde%26next%3Dhttps%253A%252F%252Fm.youtube.com%252F"
        )
    }

    /** Angemeldet bzw. Captcha gelöst? Dann speichern und schließen. */
    private fun pruefen(vonHand: Boolean) {
        if (fertig) return
        val cookies = (CookieManager.getInstance().getCookie("https://www.youtube.com") ?: "")
        if (art == "konto") {
            if (cookies.contains("SAPISID=")) {
                fertig = true
                Konto.kontoSpeichern(cookies)
                Konto.letzterFehler = ""
                Toast.makeText(this, "✅ Angemeldet – das Konto wird nur bei einer Sperre benutzt", Toast.LENGTH_LONG).show()
                setResult(RESULT_OK)
                finish()
            } else if (vonHand) {
                Toast.makeText(this, "Noch nicht angemeldet", Toast.LENGTH_SHORT).show()
            }
        } else {
            val url = web.url ?: ""
            if (vonHand || (!url.contains("sorry") && cookies.isNotBlank() && url.contains("youtube.com"))) {
                if (cookies.isBlank()) {
                    if (vonHand) Toast.makeText(this, "Noch keine Bestätigung", Toast.LENGTH_SHORT).show()
                    return
                }
                fertig = true
                // Die Freigabe (GOOGLE_ABUSE_EXEMPTION) setzt Google auf google.com – mitnehmen
                val google = CookieManager.getInstance().getCookie("https://www.google.com") ?: ""
                val freigabe = google.split(';').map { it.trim() }.filter { it.startsWith("GOOGLE_ABUSE_EXEMPTION=") }
                Konto.captchaSpeichern((listOf(cookies) + freigabe).joinToString("; "))
                Konto.letzterFehler = ""
                Toast.makeText(this, "✅ Captcha gespeichert", Toast.LENGTH_SHORT).show()
                setResult(RESULT_OK)
                finish()
            }
        }
    }

    override fun onDestroy() {
        CookieManager.getInstance().flush()
        web.destroy()
        super.onDestroy()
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

    var letzteProbe: Long
        get() = sp.getLong("probe", 0L)
        set(v) = sp.edit().putLong("probe", v).apply()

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
        Konto.kopf(url).forEach { (k, v) -> con.setRequestProperty(k, v) }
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

    /** [block] über Mobilfunk ausführen – null, wenn kein Mobilfunk verfügbar ist */
    @Synchronized
    fun <T> mitMobil(ctx: Context, block: () -> T): T? {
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
            if (!warten.await(8, TimeUnit.SECONDS)) return null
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
 *  - "suche"   arg=Text  → Treffer (extras: "max")
 *  - "streams" arg=URL   → Videoadressen, Ton, Untertitel, Kapitel
 *  - "test"              → Selbsttest mit einem Test-Video
 *  - "weiter"  arg=Merkmal → nächste Seite (Suche/Kanal) – ab API 2
 *  - "aehnlich" arg=URL   → ähnliche Videos – ab API 2
 *  - "kanal"   arg=URL    → neueste Videos eines Kanals – ab API 2
 *  - "vorschlaege" arg=Text → Suchvorschläge – ab API 2
 *  - "mobil"   arg=an/aus → Stufe 1 (Mobilfunk bei Sperre) schalten
 *
 * Antwort: Bundle mit "json" (siehe [Werk]). Läuft blockierend – AI Snip ruft im Hintergrund auf.
 */
class Schnittstelle : ContentProvider() {
    override fun onCreate(): Boolean = true

    override fun call(method: String, arg: String?, extras: Bundle?): Bundle {
        val json = try {
            Werk.init(context!!)
            when (method) {
                "info" -> Werk.info()
                "suche" -> Werk.suche(arg.orEmpty(), (extras?.getInt("max", 20) ?: 20).coerceIn(1, 50))
                "streams" -> Werk.streams(arg.orEmpty())
                "test" -> Werk.test()
                "weiter" -> Werk.weiter(arg.orEmpty())
                "aehnlich" -> Werk.aehnlich(arg.orEmpty())
                "kanal" -> Werk.kanal(arg.orEmpty())
                "vorschlaege" -> Werk.vorschlaege(arg.orEmpty())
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
    const val API = 2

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
            NewPipe.init(Laden(), Localization("de", "DE"), ContentCountry("DE"))
            bereit = true
        }
    }

    // ---------- Fehler ----------
    class Fehler(val art: String, val text: String) : Exception(text)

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
     * Mit Stufen gegen YouTube-Sperren. Liefert das Ergebnis und, über welches Netz/Konto es klappte.
     */
    private fun <T> mitStufen(block: () -> T): Triple<T, String, Boolean> {
        probe()
        try {
            return Triple(block(), "normal", Konto.aktiv)
        } catch (e: Exception) {
            if (!gesperrt(e)) throw e
            Konto.letzterFehler = art(e)
            // Stufe 1: anderes Netz (andere Internet-Adresse)
            if (Konto.mobilVersuch && Netz.imWlan(app)) {
                try {
                    Netz.mitMobil(app) { block() }?.let { return Triple(it, "mobil", Konto.aktiv) }
                } catch (e2: Exception) {
                    if (!gesperrt(e2)) throw e2
                }
            }
            // Stufe 2: Konto, falls hinterlegt und noch nicht aktiv
            if (Konto.da && !Konto.aktiv) {
                Konto.aktiv = true
                Konto.letzteProbe = System.currentTimeMillis()
                try {
                    return Triple(block(), "normal", true)
                } catch (e3: Exception) {
                    if (!gesperrt(e3)) throw e3
                    throw Fehler(art(e3), "YouTube sperrt gerade – auch mit Konto")
                }
            }
            throw Fehler(
                art(e),
                if (art(e) == "captcha") "YouTube möchte ein Captcha – im Modul „🤖 Captcha lösen“"
                else if (Konto.da) "YouTube sperrt gerade – bitte später nochmal"
                else "YouTube sperrt gerade – „🔑 Anmelden“ hilft"
            )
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

    fun suche(anfrage: String, max: Int): JSONObject {
        val (info, netz, konto) = mitStufen { SearchInfo.getInfo(ServiceList.YouTube, suchHandler(anfrage)) }
        return JSONObject().put("ok", true).put("api", API)
            .put("treffer", trefferJson(info.relatedItems.filterIsInstance<StreamInfoItem>().take(max)))
            .put("weiter", merkmal("suche", anfrage, info.nextPage))
            .put("netz", netz).put("konto", konto)
    }

    /** Nächste Seite einer Suche oder eines Kanals ([token] aus „weiter“) */
    fun weiter(token: String): JSONObject {
        val j = JSONObject(String(android.util.Base64.decode(token, android.util.Base64.NO_WRAP)))
        val page = java.io.ObjectInputStream(java.io.ByteArrayInputStream(android.util.Base64.decode(j.getString("page"), android.util.Base64.NO_WRAP)))
            .use { it.readObject() } as org.schabi.newpipe.extractor.Page
        val art = j.optString("art")
        val wert = j.optString("wert")
        val (seite, netz, konto) = mitStufen {
            if (art == "kanal") {
                org.schabi.newpipe.extractor.channel.tabs.ChannelTabInfo.getMoreItems(ServiceList.YouTube, kanalTab(wert), page)
            } else SearchInfo.getMoreItems(ServiceList.YouTube, suchHandler(wert), page)
        }
        return JSONObject().put("ok", true).put("api", API)
            .put("treffer", trefferJson(seite.items.filterIsInstance<StreamInfoItem>()))
            .put("weiter", merkmal(art, wert, seite.nextPage))
            .put("netz", netz).put("konto", konto)
    }

    /** Ähnliche Videos (YouTube-Vorschläge zu einem Video) */
    fun aehnlich(url: String): JSONObject {
        val (info, netz, konto) = mitStufen { StreamInfo.getInfo(ServiceList.YouTube, url) }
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
        val (info, netz, konto) = mitStufen { StreamInfo.getInfo(ServiceList.YouTube, url) }
        val dauer = info.duration
        val o = JSONObject().put("ok", true).put("api", API)
            .put("url", info.url).put("titel", info.name ?: "").put("kanal", info.uploaderName ?: "")
            .put("kanalUrl", info.uploaderUrl ?: "").put("dauer", dauer).put("bild", bild(info.thumbnails))
            .put("live", info.streamType == StreamType.LIVE_STREAM || info.streamType == StreamType.AUDIO_LIVE_STREAM)
            .put("aufrufe", info.viewCount)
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

        // Nur Ton – auch für „🎧 Nur Ton“
        val ton = JSONArray()
        info.audioStreams.filter { it.isUrl }.forEach { s ->
            val j = JSONObject().put("url", s.content).put("mime", s.format?.mimeType ?: "").put("bitrate", s.averageBitrate)
                .put("codec", s.codec ?: "").put("sprache", s.audioLocale?.toLanguageTag() ?: "")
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

    fun fehlerJson(e: Throwable): JSONObject {
        val a = (e as? Fehler)?.art ?: art(e)
        if (a == "bot" || a == "captcha") Konto.letzterFehler = a
        return JSONObject().put("ok", false).put("api", API).put("fehler", a)
            .put("text", (e as? Fehler)?.text ?: (e.message ?: e.javaClass.simpleName).take(200))
            .put("kontoDa", Konto.da)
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
