/* UZ801 Control Center — Material 3 Dashboard Controller */
(function () {
  "use strict";

  var state = {
    prefs: { theme: "auto", lang: "id", seedColor: "#6750A4", dataLimitMB: 0, resetDay: 1, hiddenSsid: false, deviceNames: {} },
    lastRx: null,
    lastTx: null,
    lastTick: 0,
    activeTab: "status",
    wifiQrDataUrl: "",
    wifiKey: "",
    clients: [],
    macSlots: [],
    macMode: 0,
    maxSta: 32,
    devFilter: "all",
    devQuery: "",
    repeaterActive: true
  };

  function fmtBytes(kb) {
    var mb = kb / 1024;
    if (mb >= 1024) return (mb / 1024).toFixed(1) + " GB";
    return mb.toFixed(1) + " MB";
  }

  function fmtUptime(sec) {
    if (sec === undefined || sec === null || sec < 0) return "--";
    var h = Math.floor(sec / 3600);
    var m = Math.floor((sec % 3600) / 60);
    var s = Math.floor(sec % 60);
    return String(h).padStart(2, "0") + ":" + String(m).padStart(2, "0") + ":" + String(s).padStart(2, "0");
  }

  function switchTab(tab) {
    state.activeTab = tab;
    var tabs = ["status", "wifi", "devices", "quota", "network", "system"];
    for (var i = 0; i < tabs.length; i++) {
      var sec = document.getElementById("tab-" + tabs[i]);
      if (sec) sec.classList.toggle("hidden", tabs[i] !== tab);
    }
    var btns = document.querySelectorAll(".m3-nav-btn");
    for (var j = 0; j < btns.length; j++) {
      btns[j].classList.toggle("active", btns[j].getAttribute("data-tab") === tab);
    }
    if (tab === "devices") { loadMacFilter(); loadWol(); }
    if (tab === "network") { loadApn(); loadNetworkHardware(); }
    if (tab === "system") { loadSessions(); loadSystemHardware(); }
  }

  function openModal(title, bodyNode, extraActions) {
    document.getElementById("modal-title").textContent = title;
    var body = document.getElementById("modal-body");
    body.innerHTML = "";
    if (bodyNode) body.appendChild(bodyNode);
    var actions = document.getElementById("modal-actions");
    while (actions.children.length > 1) {
      actions.removeChild(actions.firstChild);
    }
    if (extraActions) {
      for (var i = 0; i < extraActions.length; i++) {
        actions.insertBefore(extraActions[i], actions.lastElementChild);
      }
    }
    document.getElementById("m3-modal").classList.add("open");
  }

  function closeModal() {
    document.getElementById("m3-modal").classList.remove("open");
  }

  function escapeWifiField(val) {
    return String(val || "").replace(/([\\;,:"])/g, "\\$1");
  }

  function renderWifiQr(ssid, pwd, sec) {
    var box = document.getElementById("wifi-qr-box");
    var head = document.getElementById("qr-ssid-head");
    var sVal = document.getElementById("qr-ssid-val");
    var pVal = document.getElementById("qr-pwd-val");
    if (head) head.textContent = ssid || "-";
    if (sVal) sVal.textContent = ssid || "-";
    if (pVal) pVal.textContent = pwd ? pwd : (sec === "nopass" ? "(Terbuka)" : "••••••••");
    if (!box || typeof qrcode !== "function" || !ssid) return;

    var payload = "WIFI:T:" + (sec || "WPA") + ";S:" + escapeWifiField(ssid) + ";P:" + escapeWifiField(pwd || "") + ";;";
    var qr = qrcode(0, "M");
    qr.addData(payload);
    qr.make();
    var url = qr.createDataURL(6, 2);
    state.wifiQrDataUrl = url;
    box.innerHTML = "";
    var img = M3.el("img");
    img.src = url;
    img.alt = "QR Wi-Fi " + ssid;
    box.appendChild(img);
  }

  function updateSliderLabel(val) {
    var v = parseInt(val, 10) || 10;
    document.getElementById("wf-maxsta-val").textContent = String(v);
    document.getElementById("wf-maxsta-desc").textContent = v + " dari 32 perangkat";
  }

  function loadPrefs() {
    return M3.api(1064).then(function (r) {
      if (r && r.flag === "1" && r.results && r.results[0]) {
        var p = r.results[0].prefs || {};
        state.prefs = Object.assign({}, state.prefs, p);
        M3.applyTheme(state.prefs.theme || "auto");
        M3.applySeedColor(state.prefs.seedColor || "#6750A4");
        M3.setLang(state.prefs.lang || "id");
        document.getElementById("app-theme").value = state.prefs.theme || "auto";
        document.getElementById("app-lang").value = state.prefs.lang || "id";
        document.getElementById("seed-custom").value = state.prefs.seedColor || "#6750A4";
        document.getElementById("q-limit").value = state.prefs.dataLimitMB || 0;
        document.getElementById("q-reset").value = state.prefs.resetDay || 1;
        var hid = Boolean(state.prefs.hiddenSsid);
        document.getElementById("wf-hidden").checked = hid;
        document.getElementById("wf-hidden-wrap").classList.toggle("checked", hid);
        highlightSwatch(state.prefs.seedColor || "#6750A4");
      }
    });
  }

  function highlightSwatch(hex) {
    var sw = document.querySelectorAll("#seed-swatches .m3-swatch");
    for (var i = 0; i < sw.length; i++) {
      sw[i].classList.toggle("active", (sw[i].getAttribute("data-color") || "").toLowerCase() === (hex || "").toLowerCase());
    }
  }

  function deviceAvatar(name) {
    var n = String(name || "").toLowerCase();
    var path = "M57-160q-23.51 0-40.26-17.63Q0-195.25 0-220h141q-24 0-42-18t-18-42v-500q0-24 18-42t42-18h678q24 0 42 18t18 42v500q0 24-18 42t-42 18h141q0 25-17.62 42.5Q924.75-160 900-160H57Zm447-32q10-10 10-24t-10-24q-10-10-24-10t-24 10q-10 10-10 24t10 24q10 10 24 10t24-10Zm-363-88h678v-500H141v500Zm0 0v-500 500Z";
    if (n.indexOf("phone") >= 0 || n.indexOf("hp") >= 0 || n.indexOf("android") >= 0 || n.indexOf("iphone") >= 0 || n.indexOf("samsung") >= 0) {
      path = "M260-40q-24.75 0-42.37-17.63Q200-75.25 200-100v-760q0-24 18-42t42-18h438q24.75 0 42.38 17.62Q758-884.75 758-860v150q18 3 30 16.95 12 13.96 12 31.63V-587q0 19-12 33t-30 17v437q0 24.75-17.62 42.37Q722.75-40 698-40H260Zm0-60h438v-760H260v760Zm0 0v-760 760Zm219-620q12 0 21-9t9-21q0-12-9-21t-21-9q-12 0-21 9t-9 21q0 12 9 21t21 9Z";
    } else if (n.indexOf("ipad") >= 0 || n.indexOf("tab") >= 0) {
      path = "M100-160q-24.75 0-42.37-17.63Q40-195.25 40-220v-520q0-24.75 17.63-42.38Q75.25-800 100-800h760q24.75 0 42.38 17.62Q920-764.75 920-740v520q0 24.75-17.62 42.37Q884.75-160 860-160H100Zm30-580h-30v520h30v-520Zm60 520h580v-520H190v520Zm640-520v520h30v-520h-30Zm0 0h30-30Zm-700 0h-30 30Z";
    } else if (n.indexOf("tv") >= 0 || n.indexOf("cast") >= 0) {
      path = "M140-200q-24 0-42-18t-18-42v-520q0-24 18-42t42-18h680q24 0 42 18t18 42v520q0 24-18 42t-42 18H630v50q0 12.75-8.62 21.37Q612.75-120 600-120H360q-12.75 0-21.37-8.63Q330-137.25 330-150v-50H140Zm0-60h680v-520H140v520Zm0 0v-520 520Z";
    }
    return '<svg class="m3-inline-icon" aria-hidden="true" xmlns="http://www.w3.org/2000/svg" viewBox="0 -960 960 960" fill="currentColor"><path d="' + path + '"/></svg>';
  }

  function renderDeviceRows(box, clients) {
    if (!box) return;
    box.innerHTML = "";
    if (!clients.length) {
      box.appendChild(M3.el("div", "m3-subtitle", M3.t("noDevices")));
      return;
    }
    var names = state.prefs.deviceNames || {};
    for (var i = 0; i < clients.length; i++) {
      (function (c) {
        var mac = (c.mac || "").toLowerCase();
        var label = names[mac] || c.hostname || c.name || mac || "Client";
        var item = M3.el("div", "m3-list-item");
        var main = M3.el("div", "m3-list-main");
        main.appendChild(M3.el("div", "m3-list-title", label));
        main.appendChild(M3.el("div", "m3-list-sub", (c.ip || "-") + " · " + (c.mac || "-")));
        var act = M3.el("div", "m3-chip-row");
        var btnRen = M3.el("button", "m3-btn tonal sm", M3.t("rename"));
        btnRen.type = "button";
        btnRen.addEventListener("click", function () { promptRename(mac, label); });
        var btnBlk = M3.el("button", "m3-btn outlined sm", M3.t("blockMac"));
        btnBlk.type = "button";
        btnBlk.addEventListener("click", function () { blockMac(c.mac); });
        act.appendChild(btnRen);
        act.appendChild(btnBlk);
        item.appendChild(main);
        item.appendChild(act);
        box.appendChild(item);
      })(clients[i]);
    }
  }

  function updateDevicesKpi() {
    var activeCount = state.clients.length;
    var maxCap = state.maxSta || 32;
    var filledMacs = state.macSlots.filter(function (s) { return s.mac && s.mac.length > 0; });
    var modeName = state.macMode === 1 ? "Whitelist" : (state.macMode === 2 ? "Blacklist" : "Nonaktif");

    document.getElementById("dev-kpi-active").textContent = String(activeCount);
    document.getElementById("dev-kpi-cap").textContent = activeCount + " / " + maxCap;
    document.getElementById("dev-kpi-bar").style.width = Math.min(100, Math.round((activeCount / Math.max(1, maxCap)) * 100)) + "%";
    document.getElementById("dev-kpi-filter").textContent = modeName + (state.macMode ? " (" + filledMacs.length + ")" : "");
    document.getElementById("dev-kpi-filter-sub").textContent = filledMacs.length + " alamat terdaftar";
  }

  function renderDevicesTabList() {
    var box = document.getElementById("devices-full-list");
    if (!box) return;
    box.innerHTML = "";
    var names = state.prefs.deviceNames || {};
    var q = (state.devQuery || "").toLowerCase();
    var rows = [];

    if (state.devFilter !== "blocked") {
      for (var i = 0; i < state.clients.length; i++) {
        var c = state.clients[i];
        var macL = (c.mac || "").toLowerCase();
        var label = names[macL] || c.hostname || c.name || macL || "Client";
        rows.push({ kind: "active", label: label, ip: c.ip || "-", mac: c.mac || "-", macLower: macL });
      }
    }
    if (state.devFilter === "all" || state.devFilter === "blocked") {
      for (var j = 0; j < state.macSlots.length; j++) {
        var sl = state.macSlots[j];
        if (!sl.mac) continue;
        var slLower = sl.mac.toLowerCase();
        var sLabel = names[slLower] || sl.mac;
        rows.push({ kind: "blocked", label: sLabel, ip: "Slot #" + sl.id, mac: sl.mac, macLower: slLower, slotId: sl.id });
      }
    }

    var filtered = rows.filter(function (r) {
      if (!q) return true;
      return r.label.toLowerCase().indexOf(q) >= 0 || r.ip.toLowerCase().indexOf(q) >= 0 || r.macLower.indexOf(q) >= 0;
    });

    document.getElementById("dev-list-count").textContent = "(" + filtered.length + ")";
    if (!filtered.length) {
      box.appendChild(M3.el("div", "m3-subtitle", M3.t("noDevices")));
      return;
    }

    for (var k = 0; k < filtered.length; k++) {
      (function (r) {
        var item = M3.el("div", "m3-list-item");
        var left = M3.el("div");
        left.style.display = "flex";
        left.style.alignItems = "center";
        left.style.gap = "12px";
        var avatarEl = M3.el("div", "m3-avatar");
        avatarEl.innerHTML = deviceAvatar(r.label);
        left.appendChild(avatarEl);

        var main = M3.el("div", "m3-list-main");
        var titleRow = M3.el("div");
        titleRow.style.display = "flex";
        titleRow.style.alignItems = "center";
        titleRow.style.gap = "8px";
        titleRow.appendChild(M3.el("span", "m3-list-title", r.label));
        titleRow.appendChild(M3.el("span", "m3-badge " + (r.kind === "active" ? "active" : "blocked"), r.kind === "active" ? "Aktif" : "Diblokir"));
        main.appendChild(titleRow);
        main.appendChild(M3.el("div", "m3-list-sub", (r.kind === "active" ? "IP: " + r.ip + " · " : "") + "MAC: " + r.mac));
        left.appendChild(main);

        var act = M3.el("div", "m3-chip-row");
        var btnRen = M3.el("button", "m3-icon-btn", "✎");
        btnRen.type = "button";
        btnRen.title = M3.t("rename");
        btnRen.setAttribute("aria-label", M3.t("rename"));
        btnRen.addEventListener("click", function () { promptRename(r.macLower, r.label); });
        act.appendChild(btnRen);

        if (r.kind === "active") {
          var btnBlk = M3.el("button", "m3-btn outlined sm", "Blokir");
          btnBlk.type = "button";
          btnBlk.addEventListener("click", function () { blockMac(r.mac); });
          act.appendChild(btnBlk);
        } else {
          var btnUnb = M3.el("button", "m3-btn outlined sm", "Buka");
          btnUnb.type = "button";
          btnUnb.addEventListener("click", function () { removeMacSlot(r.slotId); });
          act.appendChild(btnUnb);
        }

        item.appendChild(left);
        item.appendChild(act);
        box.appendChild(item);
      })(filtered[k]);
    }
  }

  function pollStatus() {
    M3.api(1001).then(function (r) {
      if (!r || r.flag !== "1" || !r.results || !r.results[0]) return;
      var d = r.results[0];
      var rssi = Math.max(0, Math.min(5, parseInt(d.rssi, 10) || 0));
      var bars = document.querySelectorAll("#signal-bars span");
      for (var i = 0; i < bars.length; i++) {
        bars[i].classList.toggle("on", i < rssi);
      }
      var connected = String(d.netstatus) === "1" || String(d.netstatus).toLowerCase() === "connected";
      var sw = document.getElementById("sw-data");
      sw.checked = connected;
      document.getElementById("sw-data-wrap").classList.toggle("checked", connected);
      var operTxt = d.oper || "Tanpa SIM";
      var statusTxt = connected ? M3.t("connected") : (state.repeaterActive ? "Hotspot HP (STA)" : M3.t("disconnected"));
      document.getElementById("hero-meta").textContent = operTxt + " · " + (d.netmode || "LTE") + " · " + statusTxt;
    });

    M3.api(1029).then(function (r) {
      if (!r || r.flag !== "1" || !r.results || !r.results[0]) return;
      var d = r.results[0];
      var dbm = d.dbm || "-- dBm";
      document.getElementById("hero-net").textContent = "4G LTE · " + dbm;
      if (d.fw_ver || d.version) {
        document.getElementById("fw-subtitle").textContent = "4G LTE USB Wi-Fi Dongle · " + (d.fw_ver || d.version);
      }
    });

    M3.api(1002).then(function (r) {
      if (!r || r.flag !== "1" || !r.results || !r.results[0]) return;
      var d = r.results[0];
      var ssid = d.ssid || "-";
      document.getElementById("qs-ssid").textContent = ssid;
      document.getElementById("qs-ip").textContent = d.wlan_ip || d.ip || d.IP || "192.168.100.1";
      if (!document.getElementById("wf-ssid").matches(":focus")) {
        document.getElementById("wf-ssid").value = d.ssid || "";
      }
      if (d.dns1 && !document.getElementById("dns1").matches(":focus")) {
        document.getElementById("dns1").value = d.dns1;
      }
      if (d.dns2 && !document.getElementById("dns2").matches(":focus")) {
        document.getElementById("dns2").value = d.dns2;
      }
      var pwdVal = document.getElementById("wf-pwd").value || state.wifiKey || "";
      var secMode = document.getElementById("wf-enc").value === "0" ? "nopass" : "WPA";
      renderWifiQr(ssid, pwdVal, secMode);
    });

    M3.api(1003).then(function (r) {
      if (!r || r.flag !== "1" || !r.results || !r.results[0]) return;
      var d = r.results[0];
      var rxKb = parseFloat(d.rx_bytes || d.download || 0) || 0;
      var txKb = parseFloat(d.tx_bytes || d.upload || 0) || 0;
      var now = Date.now();
      if (state.lastTick > 0 && now > state.lastTick) {
        var dtSec = (now - state.lastTick) / 1000;
        var dlMbps = Math.max(0, ((rxKb - state.lastRx) * 8) / (dtSec * 1000));
        var ulMbps = Math.max(0, ((txKb - state.lastTx) * 8) / (dtSec * 1000));
        document.getElementById("kpi-dl").textContent = dlMbps.toFixed(1);
        document.getElementById("kpi-ul").textContent = ulMbps.toFixed(1);
      }
      state.lastRx = rxKb;
      state.lastTx = txKb;
      state.lastTick = now;
      document.getElementById("kpi-dl-total").textContent = "Total: " + fmtBytes(rxKb);
      document.getElementById("kpi-ul-total").textContent = "Total: " + fmtBytes(txKb);
      if (d.max_sta) {
        state.maxSta = parseInt(d.max_sta, 10) || 32;
        document.getElementById("qs-max").textContent = d.max_sta;
        var sl = document.getElementById("wf-maxsta");
        if (sl && !sl.matches(":active")) {
          sl.value = d.max_sta;
          updateSliderLabel(d.max_sta);
        }
      }
    });

    M3.api(1070).then(function (r) {
      if (!r || r.flag !== "1" || !r.results || !r.results[0]) return;
      var d = r.results[0];
      document.getElementById("dh-temp").textContent = (d.tempC >= 0 ? d.tempC + "°C" : "--°C");
      document.getElementById("dh-ram").textContent = (d.ramFreeMB >= 0 ? d.ramFreeMB + " MB" : "-- MB");
      document.getElementById("dh-cores").textContent = (d.coresOnline > 0 ? String(d.coresOnline) : "--");
      document.getElementById("dh-uptime").textContent = M3.t("uptime") + ": " + fmtUptime(d.uptimeSeconds);
    });

    M3.api(1011).then(function (r) {
      if (!r || r.flag !== "1" || !r.results || !r.results[0]) return;
      var clients = r.results[0].clients || r.results[0].list || [];
      state.clients = clients;
      document.getElementById("dev-count-chip").textContent = String(clients.length);
      document.getElementById("wifi-devices-title").textContent = "Perangkat Terhubung (" + clients.length + ")";
      renderDeviceRows(document.getElementById("status-devices-list"), clients);
      renderDeviceRows(document.getElementById("wifi-devices-list"), clients.slice(0, 5));
      updateDevicesKpi();
      renderDevicesTabList();
    });

    M3.api(1068).then(function (r) {
      if (!r || r.flag !== "1" || !r.results || !r.results[0]) return;
      renderUsage(r.results[0].days || []);
    });
  }

  function renderUsage(days) {
    var totalKb = 0;
    for (var i = 0; i < days.length; i++) {
      totalKb += (Number(days[i].rx) || 0) + (Number(days[i].tx) || 0);
    }
    var totalMb = totalKb / 1024;
    var limitMb = Number(state.prefs.dataLimitMB) || 0;
    var summary = document.getElementById("quota-summary");
    var bar = document.getElementById("quota-bar");
    var badge = document.getElementById("quota-badge");
    var resetEl = document.getElementById("quota-reset");

    if (limitMb > 0) {
      var pct = Math.min(100, (totalMb / limitMb) * 100);
      summary.textContent = fmtBytes(totalKb) + " / " + (limitMb >= 1024 ? (limitMb / 1024).toFixed(1) + " GB" : limitMb + " MB");
      bar.style.width = pct.toFixed(1) + "%";
      badge.textContent = pct.toFixed(0) + "%";
      badge.className = "m3-chip " + (pct >= 80 ? "warning" : "success");
      resetEl.textContent = "Reset tgl " + (state.prefs.resetDay || 1);
    } else {
      summary.textContent = fmtBytes(totalKb) + " digunakan";
      bar.style.width = "100%";
      badge.textContent = "Tanpa Batas";
      badge.className = "m3-chip";
      resetEl.textContent = "";
    }

    var chart = document.getElementById("usage-7day");
    chart.innerHTML = "";
    var last7 = days.slice(-7);
    var maxKb = 1;
    for (var j = 0; j < last7.length; j++) {
      var k = (Number(last7[j].rx) || 0) + (Number(last7[j].tx) || 0);
      if (k > maxKb) maxKb = k;
    }
    for (var m = 0; m < last7.length; m++) {
      var kb = (Number(last7[m].rx) || 0) + (Number(last7[m].tx) || 0);
      var hPct = Math.max(6, Math.round((kb / maxKb) * 100));
      var col = M3.el("div", "m3-bar-col");
      col.appendChild(M3.el("div", "m3-bar-val", fmtBytes(kb)));
      var fill = M3.el("div", "m3-bar-fill");
      fill.style.height = hPct + "%";
      col.appendChild(fill);
      col.appendChild(M3.el("div", "m3-bar-day", String(last7[m].d || "").slice(-5)));
      chart.appendChild(col);
    }

    var hist = document.getElementById("quota-history-list");
    hist.innerHTML = "";
    for (var n = days.length - 1; n >= 0; n--) {
      var item = M3.el("div", "m3-list-item");
      item.appendChild(M3.el("span", "m3-list-title", days[n].d));
      item.appendChild(M3.el("span", "m3-list-sub", "↓ " + fmtBytes(days[n].rx || 0) + " · ↑ " + fmtBytes(days[n].tx || 0)));
      hist.appendChild(item);
    }
  }

  function promptRename(mac, current) {
    var wrap = M3.el("div", "m3-field");
    wrap.appendChild(M3.el("label", "", "Nama untuk " + mac));
    var inp = M3.el("input", "m3-input");
    inp.value = current || "";
    inp.maxLength = 32;
    wrap.appendChild(inp);
    var btn = M3.el("button", "m3-btn filled", "Simpan");
    btn.type = "button";
    btn.addEventListener("click", function () {
      var names = Object.assign({}, state.prefs.deviceNames || {});
      names[mac] = inp.value.trim();
      M3.api(1065, { prefs: { deviceNames: names } }).then(function (r) {
        if (r && r.flag === "1") {
          state.prefs.deviceNames = names;
          M3.toast(M3.t("saved"));
          closeModal();
          pollStatus();
        } else {
          M3.toast((r && r.error_info) || M3.t("errGeneric"));
        }
      });
    });
    openModal(M3.t("rename"), wrap, [btn]);
  }

  function findFreeMacSlot() {
    for (var id = 1; id <= 10; id++) {
      var found = state.macSlots.find(function (s) { return s.id === id; });
      if (!found || !found.mac) return id;
    }
    return 1;
  }

  function addMacToFilter(mac) {
    if (!mac) return;
    var norm = String(mac).trim().toUpperCase();
    var slotId = findFreeMacSlot();
    M3.api(1054, { id: slotId, mac: norm }).then(function (r) {
      if (r && r.flag === "1") {
        return M3.api(1055);
      }
      return r;
    }).then(function (r) {
      M3.toast(r && r.flag === "1" ? "MAC ditambahkan ke slot #" + slotId + ": " + norm : ((r && r.error_info) || M3.t("errGeneric")));
      loadMacFilter();
    });
  }

  function removeMacSlot(slotId) {
    M3.api(1054, { id: slotId, mac: "" }).then(function (r) {
      if (r && r.flag === "1") {
        return M3.api(1055);
      }
      return r;
    }).then(function (r) {
      M3.toast(r && r.flag === "1" ? "MAC dihapus dari filter." : ((r && r.error_info) || M3.t("errGeneric")));
      loadMacFilter();
    });
  }

  function blockMac(mac) {
    addMacToFilter(mac);
  }

  function openQrModal() {
    var wrap = M3.el("div");
    var f = M3.el("div", "m3-field");
    f.appendChild(M3.el("label", "", "Konfirmasi Password Admin"));
    var inp = M3.el("input", "m3-input");
    inp.type = "password";
    f.appendChild(inp);
    var qrBox = M3.el("div");
    qrBox.style.textAlign = "center";
    qrBox.style.marginTop = "12px";
    wrap.appendChild(f);
    wrap.appendChild(qrBox);

    var btn = M3.el("button", "m3-btn filled", "Tampilkan QR");
    btn.type = "button";
    btn.addEventListener("click", function () {
      M3.api(1069, { password: inp.value }).then(function (r) {
        if (r && r.flag === "1" && r.results && r.results[0]) {
          var w = r.results[0];
          var sec = w.security || "WPA";
          var key = w.wifiKey || "";
          state.wifiKey = key;
          renderWifiQr(w.ssid, key, sec);
          var payload = "WIFI:T:" + sec + ";S:" + escapeWifiField(w.ssid) + ";P:" + escapeWifiField(key) + ";;";
          qrBox.innerHTML = "";
          if (typeof qrcode === "function") {
            var qr = qrcode(0, "M");
            qr.addData(payload);
            qr.make();
            var img = M3.el("img");
            img.src = qr.createDataURL(6, 2);
            img.alt = "Wi-Fi QR Code";
            qrBox.appendChild(img);
          }
          qrBox.appendChild(M3.el("div", "m3-subtitle", "SSID: " + w.ssid + " (" + sec + ")"));
        } else {
          M3.toast((r && r.error_info) || M3.t("errGeneric"));
        }
      });
    });
    openModal(M3.t("wifiShare"), wrap, [btn]);
  }

  function highlightMacMode(mode) {
    var btns = document.querySelectorAll("#mac-mode-group .m3-seg-btn");
    for (var i = 0; i < btns.length; i++) {
      var m = parseInt(btns[i].getAttribute("data-mode"), 10);
      var active = m === mode;
      btns[i].classList.toggle("active", active);
      var base = m === 0 ? "Nonaktif" : (m === 2 ? "Blacklist" : "Whitelist");
      btns[i].textContent = active ? "✓ " + base : base;
    }
  }

  function loadMacFilter() {
    M3.api(1052).then(function (r) {
      if (!r || r.flag !== "1" || !r.results || !r.results[0]) return;
      var d = r.results[0];
      if (d.type !== undefined) {
        state.macMode = parseInt(d.type, 10) || 0;
        highlightMacMode(state.macMode);
      }
      var raw = d.macs || d.list || [];
      var normalized = [];
      for (var i = 0; i < raw.length; i++) {
        if (typeof raw[i] === "string") {
          normalized.push({ id: i + 1, mac: raw[i] });
        } else if (raw[i] && typeof raw[i] === "object") {
          normalized.push({ id: parseInt(raw[i].id, 10) || (i + 1), mac: raw[i].mac || "" });
        }
      }
      state.macSlots = normalized;

      var box = document.getElementById("mac-filter-list");
      box.innerHTML = "";
      var filled = normalized.filter(function (x) { return x.mac && x.mac.length > 0; });
      if (!filled.length) {
        box.appendChild(M3.el("div", "m3-subtitle", "Belum ada MAC di daftar filter."));
      } else {
        for (var j = 0; j < filled.length; j++) {
          (function (slot) {
            var row = M3.el("div", "m3-list-item");
            var main = M3.el("div", "m3-list-main");
            main.appendChild(M3.el("div", "m3-list-title", slot.mac));
            var badge = M3.el("span", "m3-badge " + (state.macMode === 1 ? "active" : "blocked"),
              state.macMode === 1 ? "Diizinkan" : "Diblokir");
            main.appendChild(badge);
            var del = M3.el("button", "m3-btn outlined sm", "Buka");
            del.type = "button";
            del.addEventListener("click", function () { removeMacSlot(slot.id); });
            row.appendChild(main);
            row.appendChild(del);
            box.appendChild(row);
          })(filled[j]);
        }
      }
      updateDevicesKpi();
      renderDevicesTabList();
    });
  }

  function loadApn() {
    M3.api(1016).then(function (r) {
      if (!r || r.flag !== "1" || !r.results || !r.results[0]) return;
      var d = r.results[0];
      if (d.name && !document.getElementById("apn-name").matches(":focus")) document.getElementById("apn-name").value = d.name;
      if (d.apn && !document.getElementById("apn-apn").matches(":focus")) document.getElementById("apn-apn").value = d.apn;
      if (d.active) document.getElementById("apn-no").value = d.active;
    });
  }

  function loadSessions() {
    M3.api(1062).then(function (r) {
      var box = document.getElementById("sessions-list");
      box.innerHTML = "";
      if (!r || r.flag !== "1" || !r.results) return;
      for (var i = 0; i < r.results.length; i++) {
        (function (s) {
          var row = M3.el("div", "m3-list-item");
          var main = M3.el("div", "m3-list-main");
          main.appendChild(M3.el("div", "m3-list-title", s.address + (s.current === "1" ? " (Saat ini)" : "")));
          main.appendChild(M3.el("div", "m3-list-sub", "ID: " + s.id + " · Idle " + s.idleSeconds + "s"));
          row.appendChild(main);
          if (s.current !== "1") {
            var rev = M3.el("button", "m3-btn danger sm", "Putus");
            rev.type = "button";
            rev.addEventListener("click", function () {
              M3.api(1063, { id: s.id }).then(function () { loadSessions(); });
            });
            row.appendChild(rev);
          }
          box.appendChild(row);
        })(r.results[i]);
      }
    });
  }


  function setSwitchUi(inputId, wrapId, checked) {
    var inp = document.getElementById(inputId);
    var wrap = document.getElementById(wrapId);
    if (inp) inp.checked = Boolean(checked);
    if (wrap) wrap.classList.toggle("checked", Boolean(checked));
  }


  function loadWol() {
    M3.api(1080).then(function (r) {
      if (!r || r.flag !== "1" || !r.results || !r.results[0]) return;
      var d = r.results[0];
      if (d.lastMac && !document.getElementById("wol-mac").matches(":focus")) {
        document.getElementById("wol-mac").value = d.lastMac;
      }
      document.getElementById("wol-badge").textContent = d.sentCount > 0 ? ("Terkirim: " + d.sentCount) : "Siap";
    });
  }

  function loadNetworkHardware() {
    M3.api(1071).then(function (r) {
      if (!r || r.flag !== "1" || !r.results || !r.results[0]) return;
      var d = r.results[0];
      document.getElementById("tel-iface").textContent = d.iface || "--";
      document.getElementById("tel-sinr").textContent = d.sinr || "--";
      document.getElementById("tel-rsrp").textContent = d.rsrp || "--";
      document.getElementById("tel-rsrq").textContent = d.rsrq || "--";
      document.getElementById("tel-pci").textContent = d.pci || "--";
      document.getElementById("tel-temp").textContent = (d.maxTempC >= 0 ? d.maxTempC + "°C (" + d.thermalZones + " zona)" : "--");
      document.getElementById("tel-band").value = d.band || "auto";
    });
    M3.api(1073).then(function (r) {
      if (!r || r.flag !== "1" || !r.results || !r.results[0]) return;
      var d = r.results[0];
      document.getElementById("wd-status").textContent = d.status || "ready";
      document.getElementById("wd-meta").textContent = "Stall: " + (d.stallCount || 0) + " · Interval: " + (d.intervalSec || 120) + "s";
      setSwitchUi("wd-enabled", "wd-en-wrap", d.enabled !== false);
      document.getElementById("wd-interval").value = d.intervalSec || 120;
    });
    M3.api(1075, { action: "get" }).then(function (r) {
      if (!r || r.flag !== "1" || !r.results || !r.results[0]) return;
      var d = r.results[0];
      setSwitchUi("rep-enabled", "rep-en-wrap", Boolean(d.enabled));
      document.getElementById("rep-ssid").value = d.ssid || "";
      document.getElementById("rep-sec").value = d.security || "WPA2";
      state.repeaterActive = Boolean(d.enabled);
      var badge = document.getElementById("rep-badge");
      badge.textContent = d.enabled ? (d.apPausedBySta ? "STA Aktif (AP Dijeda)" : "Aktif") : "Nonaktif";
      badge.className = "m3-chip " + (d.enabled && d.configured ? "success" : "");
    });
    M3.api(1076).then(function (r) {
      if (!r || r.flag !== "1" || !r.results || !r.results[0]) return;
      var d = r.results[0];
      document.getElementById("ttl-mode").value = d.mode || "off";
      setSwitchUi("ttl-v6", "ttl-v6-wrap", Boolean(d.ipv6Hl));
      document.getElementById("ttl-badge").textContent = d.mode && d.mode !== "off" ? ("TTL=" + d.mode) : "Nonaktif";
    });
    M3.api(1079).then(function (r) {
      if (!r || r.flag !== "1" || !r.results || !r.results[0]) return;
      var d = r.results[0];
      document.getElementById("usb-mode").value = d.usbMode || "rndis";
      setSwitchUi("usb-lowheat", "usb-lowheat-wrap", Boolean(d.usbOnlyLowHeat));
      document.getElementById("usb-state").textContent = d.usbIfaceState || "standby";
    });
  }

  function loadSystemHardware() {
    M3.api(1072).then(function (r) {
      if (!r || r.flag !== "1" || !r.results || !r.results[0]) return;
      var d = r.results[0];
      document.getElementById("hw-tx").value = d.txPower || "high";
      setSwitchUi("hw-throttle", "hw-throttle-wrap", d.thermalAutoThrottle !== false);
      setSwitchUi("hw-led", "hw-led-wrap", Boolean(d.ledNightMode));
      setSwitchUi("hw-adb", "hw-adb-wrap", Boolean(d.adbEnabled));
      var b = document.getElementById("hw-throttle-badge");
      b.textContent = d.throttled ? "Throttled (≥60°C)" : "Normal";
      b.className = "m3-chip " + (d.throttled ? "warning" : "success");
    });
    loadSmsInbox();
    M3.api(1077).then(function (r) {
      if (!r || r.flag !== "1" || !r.results || !r.results[0]) return;
      var d = r.results[0];
      document.getElementById("cpu-gov").value = d.governor || "ondemand";
      document.getElementById("cpu-freq").value = d.maxFreqMhz || 1000;
      document.getElementById("zram-limit").value = d.zramLimitMB !== undefined ? d.zramLimitMB : 128;
      document.getElementById("cpu-gov-badge").textContent = (d.sysGovernor || d.governor || "ondemand") + " · " + (d.maxFreqMhz || 1000) + "MHz";
    });
    M3.api(1078, { action: "get" }).then(function (r) {
      if (!r || r.flag !== "1" || !r.results || !r.results[0]) return;
      var d = r.results[0];
      setSwitchUi("ntp-enabled", "ntp-en-wrap", d.ntpEnabled !== false);
      document.getElementById("ntp-server").value = d.ntpServer || "pool.ntp.org";
      setSwitchUi("reboot-enabled", "reboot-en-wrap", Boolean(d.autoRebootEnabled));
      document.getElementById("reboot-hour").value = d.rebootHour !== undefined ? d.rebootHour : 4;
      document.getElementById("ntp-badge").textContent = d.lastSyncEpoch > 0 ? "Tersinkron" : "Menunggu";
    });
  }

  function loadSmsInbox() {
    M3.api(1074, { action: "list" }).then(function (r) {
      var box = document.getElementById("sms-inbox-list");
      if (!box) return;
      box.innerHTML = "";
      if (!r || r.flag !== "1" || !r.results || !r.results[0]) return;
      var msgs = r.results[0].messages || [];
      document.getElementById("sms-count").textContent = String(msgs.length);
      if (!msgs.length) {
        box.appendChild(M3.el("div", "m3-subtitle", "Tidak ada pesan SMS."));
        return;
      }
      for (var i = 0; i < msgs.length; i++) {
        (function (m) {
          var row = M3.el("div", "m3-list-item");
          var main = M3.el("div", "m3-list-main");
          main.appendChild(M3.el("div", "m3-list-title", m.sender || "Operator"));
          main.appendChild(M3.el("div", "m3-list-sub", m.body || ""));
          var del = M3.el("button", "m3-btn outlined sm", "Hapus");
          del.type = "button";
          del.addEventListener("click", function () {
            M3.api(1074, { action: "delete", id: m.id }).then(function () { loadSmsInbox(); });
          });
          row.appendChild(main);
          row.appendChild(del);
          box.appendChild(row);
        })(msgs[i]);
      }
    });
  }

  function bindEvents() {
    var navBtns = document.querySelectorAll(".m3-nav-btn");
    for (var i = 0; i < navBtns.length; i++) {
      navBtns[i].addEventListener("click", function () {
        switchTab(this.getAttribute("data-tab"));
      });
    }

    document.getElementById("lnk-manage-devices").addEventListener("click", function () {
      switchTab("devices");
    });

    document.getElementById("modal-close").addEventListener("click", closeModal);
    document.getElementById("btn-open-qr").addEventListener("click", openQrModal);

    document.getElementById("btn-logout").addEventListener("click", function () {
      M3.api(1061).then(function () { window.location.href = "/index.html"; });
    });

    document.getElementById("sw-data").addEventListener("change", function () {
      var on = this.checked ? 1 : 0;
      document.getElementById("sw-data-wrap").classList.toggle("checked", this.checked);
      M3.api(1004, { conn_mode: on }).then(function (r) {
        M3.toast(r && r.flag === "1" ? M3.t("saved") : M3.t("errGeneric"));
        pollStatus();
      });
    });

    document.getElementById("btn-reboot").addEventListener("click", function () {
      var msg = M3.el("p", "", "Modem UZ801 akan dimulai ulang. Koneksi akan terputus sekitar 30 detik.");
      var ok = M3.el("button", "m3-btn danger", "Mulai Ulang Sekarang");
      ok.type = "button";
      ok.addEventListener("click", function () {
        M3.api(1013).then(function (r) {
          closeModal();
          M3.toast(r && r.flag === "1" ? "Modem sedang dimulai ulang..." : ((r && r.error_info) || M3.t("errGeneric")));
        });
      });
      openModal(M3.t("safeReboot"), msg, [ok]);
    });

    // Wi-Fi 2.4G controls
    var wfSlider = document.getElementById("wf-maxsta");
    wfSlider.addEventListener("input", function () { updateSliderLabel(this.value); });

    var wfPwd = document.getElementById("wf-pwd");
    document.getElementById("toggle-wf-pwd").addEventListener("click", function () {
      wfPwd.type = wfPwd.type === "password" ? "text" : "password";
    });

    var wfHid = document.getElementById("wf-hidden");
    wfHid.addEventListener("change", function () {
      document.getElementById("wf-hidden-wrap").classList.toggle("checked", this.checked);
    });

    document.getElementById("wifi-config-form").addEventListener("submit", function (e) {
      e.preventDefault();
      var ssid = document.getElementById("wf-ssid").value.trim();
      var maxSta = parseInt(wfSlider.value, 10) || 10;
      var enc = parseInt(document.getElementById("wf-enc").value, 10);
      var pwd = wfPwd.value;
      var hid = wfHid.checked;

      var tasks = [
        M3.api(1007, { ssid: ssid, maxSta: maxSta }),
        M3.api(1065, { prefs: { hiddenSsid: hid } })
      ];
      if (enc === 0 || pwd.length > 0) {
        tasks.push(M3.api(1010, { encryp_type: enc, pwd: enc === 0 ? "" : pwd }));
      }
      Promise.all(tasks).then(function (res) {
        var ok = res.every(function (r) { return r && r.flag === "1"; });
        if (ok) {
          state.prefs.hiddenSsid = hid;
          if (pwd) state.wifiKey = pwd;
          renderWifiQr(ssid, enc === 0 ? "" : (pwd || state.wifiKey), enc === 0 ? "nopass" : "WPA");
          M3.toast(M3.t("saved"));
          pollStatus();
        } else {
          var firstErr = res.find(function (r) { return !r || r.flag !== "1"; });
          M3.toast((firstErr && firstErr.error_info) || M3.t("errGeneric"));
        }
      });
    });

    document.getElementById("btn-copy-wfpwd").addEventListener("click", function () {
      var val = wfPwd.value || state.wifiKey || "";
      if (!val) {
        M3.toast("Masukkan sandi Wi-Fi atau buka QR Admin terlebih dahulu.");
        return;
      }
      if (navigator.clipboard && navigator.clipboard.writeText) {
        navigator.clipboard.writeText(val).then(function () { M3.toast("Sandi Wi-Fi disalin."); });
      } else {
        M3.toast("Sandi: " + val);
      }
    });

    document.getElementById("btn-dl-qr").addEventListener("click", function () {
      if (!state.wifiQrDataUrl) {
        M3.toast("QR belum siap.");
        return;
      }
      var a = document.createElement("a");
      a.href = state.wifiQrDataUrl;
      a.download = "uz801-wifi-qr.png";
      document.body.appendChild(a);
      a.click();
      document.body.removeChild(a);
    });

    // Devices & MAC Filter
    document.getElementById("dev-search").addEventListener("input", function () {
      state.devQuery = this.value.trim();
      renderDevicesTabList();
    });

    var fChips = document.querySelectorAll("[data-dev-filter]");
    for (var fc = 0; fc < fChips.length; fc++) {
      fChips[fc].addEventListener("click", function () {
        state.devFilter = this.getAttribute("data-dev-filter");
        for (var k = 0; k < fChips.length; k++) {
          var isAct = fChips[k] === this;
          fChips[k].classList.toggle("active", isAct);
          var lbl = fChips[k].getAttribute("data-dev-filter");
          var txt = lbl === "all" ? "Semua" : (lbl === "active" ? "Aktif" : "Terblokir");
          fChips[k].textContent = isAct ? "✓ " + txt : txt;
        }
        renderDevicesTabList();
      });
    }

    var segBtns = document.querySelectorAll("#mac-mode-group .m3-seg-btn");
    for (var sb = 0; sb < segBtns.length; sb++) {
      segBtns[sb].addEventListener("click", function () {
        var mode = parseInt(this.getAttribute("data-mode"), 10);
        M3.api(1053, { type: mode }).then(function (r) {
          if (r && r.flag === "1") {
            return M3.api(1055);
          }
          return r;
        }).then(function (r) {
          if (r && r.flag === "1") {
            state.macMode = mode;
            highlightMacMode(mode);
            updateDevicesKpi();
            M3.toast(M3.t("saved"));
          } else {
            M3.toast((r && r.error_info) || M3.t("errGeneric"));
          }
        });
      });
    }

    document.getElementById("mac-add-form").addEventListener("submit", function (e) {
      e.preventDefault();
      var inp = document.getElementById("mac-add-input");
      var mac = inp.value.trim().toUpperCase();
      inp.value = "";
      addMacToFilter(mac);
    });

    // Network & APN
    document.getElementById("net-mode-form").addEventListener("submit", function (e) {
      e.preventDefault();
      M3.api(1005, { net_mode: parseInt(document.getElementById("net-mode").value, 10) }).then(function (r) {
        M3.toast(r && r.flag === "1" ? M3.t("saved") : ((r && r.error_info) || M3.t("errGeneric")));
      });
    });

    document.getElementById("apn-form").addEventListener("submit", function (e) {
      e.preventDefault();
      var no = parseInt(document.getElementById("apn-no").value, 10) || 1;
      M3.api(1017, {
        no: no,
        name: document.getElementById("apn-name").value.trim(),
        apn: document.getElementById("apn-apn").value.trim(),
        user: document.getElementById("apn-user").value.trim(),
        pwd: document.getElementById("apn-pwd").value || "0",
        auth: parseInt(document.getElementById("apn-auth").value, 10) || 0
      }).then(function (r) {
        if (r && r.flag === "1") {
          return M3.api(1018, { profile_num: no });
        }
        return r;
      }).then(function (r) {
        M3.toast(r && r.flag === "1" ? M3.t("saved") : ((r && r.error_info) || M3.t("errGeneric")));
      });
    });

    document.getElementById("dns-form").addEventListener("submit", function (e) {
      e.preventDefault();
      M3.api(1012, {
        dns1: document.getElementById("dns1").value.trim(),
        dns2: document.getElementById("dns2").value.trim()
      }).then(function (r) {
        M3.toast(r && r.flag === "1" ? M3.t("saved") : ((r && r.error_info) || M3.t("errGeneric")));
      });
    });

    document.getElementById("dhcp-form").addEventListener("submit", function (e) {
      e.preventDefault();
      M3.api(1026, {
        range_low: document.getElementById("dhcp-low").value.trim(),
        range_high: document.getElementById("dhcp-high").value.trim()
      }).then(function (r) {
        M3.toast(r && r.flag === "1" ? M3.t("saved") : ((r && r.error_info) || M3.t("errGeneric")));
      });
    });

    // Quota
    document.getElementById("quota-form").addEventListener("submit", function (e) {
      e.preventDefault();
      var limit = parseInt(document.getElementById("q-limit").value, 10) || 0;
      var day = parseInt(document.getElementById("q-reset").value, 10) || 1;
      M3.api(1065, { prefs: { dataLimitMB: limit, resetDay: day } }).then(function (r) {
        if (r && r.flag === "1") {
          state.prefs.dataLimitMB = limit;
          state.prefs.resetDay = day;
          M3.toast(M3.t("saved"));
          pollStatus();
        } else {
          M3.toast((r && r.error_info) || M3.t("errGeneric"));
        }
      });
    });

    // System & Appearance
    var sws = document.querySelectorAll("#seed-swatches .m3-swatch");
    for (var s = 0; s < sws.length; s++) {
      sws[s].addEventListener("click", function () {
        var c = this.getAttribute("data-color");
        document.getElementById("seed-custom").value = c;
        highlightSwatch(c);
        M3.applySeedColor(c);
      });
    }
    document.getElementById("seed-custom").addEventListener("input", function () {
      highlightSwatch(this.value);
      M3.applySeedColor(this.value);
    });

    document.getElementById("btn-save-appearance").addEventListener("click", function () {
      var prefs = {
        theme: document.getElementById("app-theme").value,
        lang: document.getElementById("app-lang").value,
        seedColor: document.getElementById("seed-custom").value
      };
      M3.api(1065, { prefs: prefs }).then(function (r) {
        if (r && r.flag === "1") {
          state.prefs = Object.assign({}, state.prefs, prefs);
          M3.applyTheme(prefs.theme);
          M3.applySeedColor(prefs.seedColor);
          M3.setLang(prefs.lang);
          M3.toast(M3.t("saved"));
        } else {
          M3.toast((r && r.error_info) || M3.t("errGeneric"));
        }
      });
    });

    document.getElementById("chg-pwd-form").addEventListener("submit", function (e) {
      e.preventDefault();
      M3.api(1020, {
        oldpwd: document.getElementById("sys-oldpwd").value,
        newpwd: document.getElementById("sys-newpwd").value
      }).then(function (r) {
        M3.toast(r && r.flag === "1" ? M3.t("saved") : ((r && r.error_info) || M3.t("errGeneric")));
      });
    });

    document.getElementById("btn-gen-rec").addEventListener("click", function () {
      var wrap = M3.el("div");
      var f = M3.el("div", "m3-field");
      f.appendChild(M3.el("label", "", "Konfirmasi Password Admin"));
      var inp = M3.el("input", "m3-input");
      inp.type = "password";
      f.appendChild(inp);
      var out = M3.el("div", "m3-chip success hidden");
      wrap.appendChild(f);
      wrap.appendChild(out);
      var btn = M3.el("button", "m3-btn filled", "Buat Kode");
      btn.type = "button";
      btn.addEventListener("click", function () {
        M3.api(1067, { password: inp.value }).then(function (r) {
          if (r && r.flag === "1" && r.results && r.results[0]) {
            out.textContent = r.results[0].recoveryCode;
            out.classList.remove("hidden");
          } else {
            M3.toast((r && r.error_info) || M3.t("errGeneric"));
          }
        });
      });
      openModal("Kode Pemulihan (1067)", wrap, [btn]);
    });
  }


    // Hardware-maximizing controls (1071-1075)
    document.getElementById("band-lock-form").addEventListener("submit", function (e) {
      e.preventDefault();
      M3.api(1071, { action: "setBand", band: document.getElementById("tel-band").value }).then(function (r) {
        M3.toast(r && r.flag === "1" ? M3.t("saved") : ((r && r.error_info) || M3.t("errGeneric")));
        loadNetworkHardware();
      });
    });

    document.getElementById("wd-enabled").addEventListener("change", function () {
      setSwitchUi("wd-enabled", "wd-en-wrap", this.checked);
    });
    document.getElementById("watchdog-form").addEventListener("submit", function (e) {
      e.preventDefault();
      M3.api(1073, {
        action: "set",
        enabled: document.getElementById("wd-enabled").checked,
        intervalSec: parseInt(document.getElementById("wd-interval").value, 10) || 120
      }).then(function (r) {
        M3.toast(r && r.flag === "1" ? M3.t("saved") : ((r && r.error_info) || M3.t("errGeneric")));
        loadNetworkHardware();
      });
    });
    document.getElementById("btn-wd-probe").addEventListener("click", function () {
      M3.api(1073, { action: "probe" }).then(function (r) {
        M3.toast(r && r.flag === "1" ? "Probe selesai" : ((r && r.error_info) || M3.t("errGeneric")));
        loadNetworkHardware();
      });
    });


    document.getElementById("btn-rep-scan").addEventListener("click", function () {
      var box = document.getElementById("rep-scan-list");
      box.innerHTML = "";
      box.appendChild(M3.el("div", "m3-subtitle", "Memindai Wi-Fi di sekitar..."));
      M3.api(1075, { action: "scan" }).then(function (r) {
        box.innerHTML = "";
        var list = (r && r.flag === "1" && r.results && r.results[0] && r.results[0].scanResults) || [];
        if (!list.length) {
          box.appendChild(M3.el("div", "m3-subtitle", "Tidak ada jaringan ditemukan (atau jalankan di perangkat UZ801)."));
          return;
        }
        for (var i = 0; i < list.length; i++) {
          (function (net) {
            var row = M3.el("div", "m3-list-item");
            var main = M3.el("div", "m3-list-main");
            main.appendChild(M3.el("div", "m3-list-title", net.ssid));
            main.appendChild(M3.el("div", "m3-list-sub", (net.security || "WPA2") + " · " + net.level + " dBm"));
            var pick = M3.el("button", "m3-btn outlined sm", "Pilih");
            pick.type = "button";
            pick.addEventListener("click", function () {
              document.getElementById("rep-ssid").value = net.ssid;
              document.getElementById("rep-sec").value = net.security === "OPEN" ? "OPEN" : "WPA2";
            });
            row.appendChild(main);
            row.appendChild(pick);
            box.appendChild(row);
          })(list[i]);
        }
      });
    });

    document.getElementById("rep-enabled").addEventListener("change", function () {
      setSwitchUi("rep-enabled", "rep-en-wrap", this.checked);
    });
    document.getElementById("repeater-form").addEventListener("submit", function (e) {
      e.preventDefault();
      M3.api(1075, {
        action: "set",
        enabled: document.getElementById("rep-enabled").checked,
        ssid: document.getElementById("rep-ssid").value.trim(),
        security: document.getElementById("rep-sec").value,
        pwd: document.getElementById("rep-pwd").value
      }).then(function (r) {
        M3.toast(r && r.flag === "1" ? M3.t("saved") : ((r && r.error_info) || M3.t("errGeneric")));
        loadNetworkHardware();
      });
    });

    ["hw-throttle", "hw-led", "hw-adb"].forEach(function (id) {
      var map = { "hw-throttle": "hw-throttle-wrap", "hw-led": "hw-led-wrap", "hw-adb": "hw-adb-wrap" };
      document.getElementById(id).addEventListener("change", function () {
        setSwitchUi(id, map[id], this.checked);
      });
    });
    document.getElementById("hw-control-form").addEventListener("submit", function (e) {
      e.preventDefault();
      M3.api(1072, {
        txPower: document.getElementById("hw-tx").value,
        thermalAutoThrottle: document.getElementById("hw-throttle").checked,
        ledNightMode: document.getElementById("hw-led").checked,
        adbEnabled: document.getElementById("hw-adb").checked
      }).then(function (r) {
        M3.toast(r && r.flag === "1" ? M3.t("saved") : ((r && r.error_info) || M3.t("errGeneric")));
        loadSystemHardware();
      });
    });

    document.getElementById("btn-sms-refresh").addEventListener("click", loadSmsInbox);


    // 1076-1080 controls
    document.getElementById("ttl-v6").addEventListener("change", function () { setSwitchUi("ttl-v6", "ttl-v6-wrap", this.checked); });
    document.getElementById("ttl-form").addEventListener("submit", function (e) {
      e.preventDefault();
      M3.api(1076, { action: "set", mode: document.getElementById("ttl-mode").value, ipv6Hl: document.getElementById("ttl-v6").checked }).then(function (r) {
        M3.toast(r && r.flag === "1" ? M3.t("saved") : ((r && r.error_info) || M3.t("errGeneric")));
        loadNetworkHardware();
      });
    });

    document.getElementById("usb-lowheat").addEventListener("change", function () { setSwitchUi("usb-lowheat", "usb-lowheat-wrap", this.checked); });
    document.getElementById("usb-gadget-form").addEventListener("submit", function (e) {
      e.preventDefault();
      M3.api(1079, { action: "set", usbMode: document.getElementById("usb-mode").value, usbOnlyLowHeat: document.getElementById("usb-lowheat").checked }).then(function (r) {
        M3.toast(r && r.flag === "1" ? M3.t("saved") : ((r && r.error_info) || M3.t("errGeneric")));
        loadNetworkHardware();
      });
    });

    document.getElementById("cpu-zram-form").addEventListener("submit", function (e) {
      e.preventDefault();
      M3.api(1077, {
        action: "set",
        governor: document.getElementById("cpu-gov").value,
        maxFreqMhz: parseInt(document.getElementById("cpu-freq").value, 10) || 1000,
        zramLimitMB: parseInt(document.getElementById("zram-limit").value, 10) || 0
      }).then(function (r) {
        M3.toast(r && r.flag === "1" ? M3.t("saved") : ((r && r.error_info) || M3.t("errGeneric")));
        loadSystemHardware();
      });
    });

    document.getElementById("ntp-enabled").addEventListener("change", function () { setSwitchUi("ntp-enabled", "ntp-en-wrap", this.checked); });
    document.getElementById("reboot-enabled").addEventListener("change", function () { setSwitchUi("reboot-enabled", "reboot-en-wrap", this.checked); });
    document.getElementById("ntp-form").addEventListener("submit", function (e) {
      e.preventDefault();
      M3.api(1078, {
        action: "set",
        ntpEnabled: document.getElementById("ntp-enabled").checked,
        ntpServer: document.getElementById("ntp-server").value.trim(),
        autoRebootEnabled: document.getElementById("reboot-enabled").checked,
        rebootHour: parseInt(document.getElementById("reboot-hour").value, 10) || 4
      }).then(function (r) {
        M3.toast(r && r.flag === "1" ? M3.t("saved") : ((r && r.error_info) || M3.t("errGeneric")));
        loadSystemHardware();
      });
    });
    document.getElementById("btn-ntp-sync").addEventListener("click", function () {
      M3.api(1078, { action: "sync" }).then(function (r) {
        M3.toast(r && r.flag === "1" ? "NTP disinkronkan" : ((r && r.error_info) || M3.t("errGeneric")));
        loadSystemHardware();
      });
    });

    document.getElementById("wol-form").addEventListener("submit", function (e) {
      e.preventDefault();
      M3.api(1080, { action: "send", mac: document.getElementById("wol-mac").value.trim().toUpperCase() }).then(function (r) {
        M3.toast(r && r.flag === "1" ? "Magic packet WoL dikirim" : ((r && r.error_info) || M3.t("errGeneric")));
        loadWol();
      });
    });

  // Boot — redirect non-admin Wi-Fi user sessions to dedicated user.html
  M3.api(1060).then(function (r) {
    if (r && r.flag === "1" && r.results && r.results[0] && r.results[0].role === "user") {
      window.location.replace("user.html");
    }
  }).catch(function () {});
  bindEvents();
  var h = (window.location.hash || "").replace("#", "");
  if (h && document.getElementById("tab-" + h)) switchTab(h);
  loadPrefs().then(function () { loadNetworkHardware(); pollStatus(); });
  setInterval(pollStatus, 5000);
})();
