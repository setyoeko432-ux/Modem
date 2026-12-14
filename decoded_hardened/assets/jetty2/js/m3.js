/* UZ801 Control Center — Core M3 Helpers, Theme, i18n, and API Client */
(function (w) {
  "use strict";

  var I18N = {
    id: {
      appTitle: "UZ801 Control Center",
      appSub: "4G LTE USB Wi-Fi Dongle",
      navStatus: "Status",
      navWifi: "Wi-Fi 2.4G",
      navDevices: "Perangkat",
      navQuota: "Kuota",
      navNetwork: "Jaringan & APN",
      navSystem: "Sistem",
      connected: "Terhubung",
      disconnected: "Terputus",
      mobileData: "Data Seluler",
      safeReboot: "Mulai Ulang Aman",
      dlSpeed: "Kecepatan Unduh",
      ulSpeed: "Kecepatan Unggah",
      devHealth: "Kesehatan Perangkat",
      socTemp: "Suhu SoC",
      freeRam: "RAM Bebas",
      coresActive: "Core Aktif",
      uptime: "Waktu Nyala",
      usageQuota: "Penggunaan Data & Kuota",
      monthlyQuota: "Kuota Bulanan",
      remaining: "tersisa",
      wifiShare: "Berbagi Cepat Wi-Fi 2.4 GHz",
      showQr: "Tampilkan Kode QR",
      connDevices: "Perangkat Terhubung",
      rename: "Ubah Nama",
      blockMac: "Blokir MAC",
      noDevices: "Belum ada perangkat terhubung.",
      saved: "Tersimpan.",
      errGeneric: "Permintaan gagal."
    },
    en: {
      appTitle: "UZ801 Control Center",
      appSub: "4G LTE USB Wi-Fi Dongle",
      navStatus: "Status",
      navWifi: "Wi-Fi 2.4G",
      navDevices: "Devices",
      navQuota: "Quota",
      navNetwork: "Network & APN",
      navSystem: "System",
      connected: "Connected",
      disconnected: "Disconnected",
      mobileData: "Mobile Data",
      safeReboot: "Safe Reboot",
      dlSpeed: "Download Speed",
      ulSpeed: "Upload Speed",
      devHealth: "Device Health",
      socTemp: "SoC Temp",
      freeRam: "Free RAM",
      coresActive: "Cores Active",
      uptime: "Uptime",
      usageQuota: "Data Usage & Quota",
      monthlyQuota: "Monthly Quota",
      remaining: "remaining",
      wifiShare: "Wi-Fi 2.4 GHz Quick Share",
      showQr: "Show QR Code",
      connDevices: "Connected Devices",
      rename: "Rename",
      blockMac: "Block MAC",
      noDevices: "No connected devices.",
      saved: "Saved.",
      errGeneric: "Request failed."
    }
  };

  var currentLang = "id";

  function t(key) {
    var dict = I18N[currentLang] || I18N.id;
    return dict[key] || I18N.en[key] || key;
  }

  function setLang(lang) {
    currentLang = lang === "en" ? "en" : "id";
    var nodes = document.querySelectorAll("[data-i18n]");
    for (var i = 0; i < nodes.length; i++) {
      nodes[i].textContent = t(nodes[i].getAttribute("data-i18n"));
    }
  }

  function applyTheme(theme) {
    var mode = theme || "auto";
    if (mode === "auto") {
      var dark = w.matchMedia && w.matchMedia("(prefers-color-scheme: dark)").matches;
      document.documentElement.setAttribute("data-theme", dark ? "dark" : "light");
    } else {
      document.documentElement.setAttribute("data-theme", mode === "dark" ? "dark" : "light");
    }
  }

  function hexToRgb(hex) {
    var m = /^#?([a-f\d]{2})([a-f\d]{2})([a-f\d]{2})$/i.exec(hex || "");
    if (!m) return null;
    return [parseInt(m[1], 16), parseInt(m[2], 16), parseInt(m[3], 16)];
  }

  function mixHex(rgb, target, weight) {
    var r = Math.round(rgb[0] * (1 - weight) + target[0] * weight);
    var g = Math.round(rgb[1] * (1 - weight) + target[1] * weight);
    var b = Math.round(rgb[2] * (1 - weight) + target[2] * weight);
    return "#" + [r, g, b].map(function (v) {
      var s = Math.max(0, Math.min(255, v)).toString(16);
      return s.length < 2 ? "0" + s : s;
    }).join("");
  }

  function applySeedColor(hex) {
    var rgb = hexToRgb(hex);
    if (!rgb) return;
    var root = document.documentElement.style;
    var isDark = document.documentElement.getAttribute("data-theme") === "dark";
    if (isDark) {
      root.setProperty("--md-sys-color-primary", mixHex(rgb, [255, 255, 255], 0.55));
      root.setProperty("--md-sys-color-primary-container", mixHex(rgb, [0, 0, 0], 0.35));
      root.setProperty("--md-sys-color-on-primary-container", "#FFFFFF");
    } else {
      root.setProperty("--md-sys-color-primary", hex);
      root.setProperty("--md-sys-color-primary-container", mixHex(rgb, [255, 255, 255], 0.82));
      root.setProperty("--md-sys-color-on-primary-container", mixHex(rgb, [0, 0, 0], 0.65));
    }
  }

  function api(funcNo, extra) {
    var payload = { funcNo: funcNo };
    if (extra) {
      for (var k in extra) {
        if (Object.prototype.hasOwnProperty.call(extra, k)) {
          payload[k] = extra[k];
        }
      }
    }
    return fetch("/ajax", {
      method: "POST",
      credentials: "same-origin",
      headers: {
        "Content-Type": "application/json",
        "X-Mifi-Req": "1"
      },
      body: JSON.stringify(payload)
    }).then(function (res) {
      return res.text().then(function (txt) {
        var json;
        try {
          json = JSON.parse(txt);
        } catch (e) {
          json = { flag: "0", error_info: "INVALID_RESPONSE", results: [] };
        }
        if (res.status === 401) {
          if (!/index\.html$/i.test(w.location.pathname)) {
            (w.top || w).location.href = "/index.html";
          }
        } else if (res.status === 403 && json.error_info === "PASSWORD_CHANGE_REQUIRED") {
          if (!/index\.html$/i.test(w.location.pathname)) {
            (w.top || w).location.href = "/index.html#change-password";
          }
        }
        json._httpStatus = res.status;
        return json;
      });
    });
  }

  function toast(msg) {
    var el = document.getElementById("m3-snackbar");
    if (!el) return;
    el.textContent = msg;
    el.classList.add("show");
    clearTimeout(toast._timer);
    toast._timer = setTimeout(function () {
      el.classList.remove("show");
    }, 3000);
  }

  function el(tag, cls, text) {
    var node = document.createElement(tag);
    if (cls) node.className = cls;
    if (text !== undefined && text !== null) node.textContent = String(text);
    return node;
  }

  w.M3 = {
    t: t,
    setLang: setLang,
    applyTheme: applyTheme,
    applySeedColor: applySeedColor,
    api: api,
    toast: toast,
    el: el
  };
})(window);
