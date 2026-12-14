(function () {
  "use strict";

  var state = {
    lastRx: null,
    lastTx: null,
    lastTick: 0,
    netModeText: "4G LTE",
    dbmText: "-- dBm"
  };

  var DAYS_ID = ["Min", "Sen", "Sel", "Rab", "Kam", "Jum", "Sab"];

  function api(funcNo, extra) {
    var payload = Object.assign({ funcNo: funcNo }, extra || {});
    return fetch("/ajax", {
      method: "POST",
      credentials: "same-origin",
      headers: {
        "Content-Type": "application/json",
        "X-Mifi-Req": "1"
      },
      body: JSON.stringify(payload)
    }).then(function (resp) {
      if (resp.status === 401) {
        window.location.replace("index.html");
        return null;
      }
      return resp.json();
    });
  }

  function signalLabel(rssi) {
    if (rssi >= 4) return "Sinyal Sangat Baik";
    if (rssi === 3) return "Sinyal Baik";
    if (rssi === 2) return "Sinyal Cukup";
    if (rssi === 1) return "Sinyal Lemah";
    return "Tidak Ada Sinyal";
  }

  function fmtGB(kb) {
    var gb = (Number(kb) || 0) / (1024 * 1024);
    return gb.toFixed(1) + " GB";
  }

  function dayShort(dateStr, fallbackIdx) {
    if (dateStr) {
      var d = new Date(dateStr + "T00:00:00");
      if (!isNaN(d.getTime())) {
        return DAYS_ID[d.getDay()];
      }
    }
    var order = ["Sen", "Sel", "Rab", "Kam", "Jum", "Sab", "Min"];
    return order[fallbackIdx % 7];
  }

  function updateHeroTitle() {
    var el = document.getElementById("u-hero-title");
    if (el) el.textContent = state.netModeText + " · " + state.dbmText;
  }

  function renderUsage(res) {
    var days = (res && res.days) ? res.days : [];
    var totalKb = 0;
    for (var i = 0; i < days.length; i++) {
      totalKb += (Number(days[i].rx) || 0) + (Number(days[i].tx) || 0);
    }

    var limitMB = Number(res && res.dataLimitMB) || 0;
    var limitKb = limitMB * 1024;
    var pctEl = document.getElementById("u-quota-pct");
    var barEl = document.getElementById("u-quota-bar");
    var usedEl = document.getElementById("u-quota-used");
    var remEl = document.getElementById("u-quota-rem");

    if (limitKb > 0) {
      var pct = Math.min(100, Math.round((totalKb / limitKb) * 100));
      var remKb = Math.max(0, limitKb - totalKb);
      pctEl.textContent = pct + "% terpakai";
      barEl.style.width = pct + "%";
      usedEl.textContent = fmtGB(totalKb) + " dari " + fmtGB(limitKb);
      remEl.textContent = "Sisa Kuota: " + fmtGB(remKb);
    } else {
      pctEl.textContent = fmtGB(totalKb) + " terpakai";
      barEl.style.width = totalKb > 0 ? "100%" : "0%";
      usedEl.textContent = fmtGB(totalKb) + " digunakan";
      remEl.textContent = "Sisa Kuota: Tanpa Batas";
    }

    // Build 7-day chart
    var last7 = days.slice(-7);
    while (last7.length < 7) {
      last7.unshift({ date: "", rx: 0, tx: 0 });
    }

    var maxGb = 1;
    var valsGb = [];
    for (var j = 0; j < last7.length; j++) {
      var gb = ((Number(last7[j].rx) || 0) + (Number(last7[j].tx) || 0)) / (1024 * 1024);
      valsGb.push(gb);
      if (gb > maxGb) maxGb = gb;
    }

    // Round Y-axis ceiling to nice integer >= 5 if small or ceil(maxGb)
    var axisMax = Math.max(1, Math.ceil(maxGb));
    if (axisMax <= 5 && maxGb > 0) {
      axisMax = Math.max(axisMax, Math.ceil(maxGb));
    }

    var yaxis = document.getElementById("u-yaxis");
    yaxis.innerHTML = "";
    for (var t = 5; t >= 0; t--) {
      var tickVal = (axisMax * t) / 5;
      var tickTxt = Number.isInteger(tickVal) ? (tickVal + " GB") : (tickVal.toFixed(1) + " GB");
      var sp = document.createElement("span");
      sp.textContent = tickTxt;
      yaxis.appendChild(sp);
    }

    var barsEl = document.getElementById("u-bars");
    barsEl.innerHTML = "";
    for (var k = 0; k < last7.length; k++) {
      var v = valsGb[k];
      var hPct = v > 0 ? Math.max(4, Math.round((v / axisMax) * 100)) : 2;
      var col = document.createElement("div");
      col.className = "u-bar-col";

      var valLbl = document.createElement("div");
      valLbl.className = "u-bar-val";
      valLbl.textContent = v.toFixed(1) + " GB";

      var fill = document.createElement("div");
      fill.className = "u-bar-fill";
      fill.style.height = hPct + "%";

      var dayLbl = document.createElement("div");
      dayLbl.className = "u-bar-day";
      dayLbl.textContent = dayShort(last7[k].date, k);

      col.appendChild(valLbl);
      col.appendChild(fill);
      col.appendChild(dayLbl);
      barsEl.appendChild(col);
    }
  }

  function poll() {
    api(1001).then(function (r) {
      if (!r || r.flag !== "1" || !r.results || !r.results[0]) return;
      var d = r.results[0];
      var rssi = Math.max(0, Math.min(5, parseInt(d.rssi, 10) || 0));
      var bars = document.querySelectorAll("#u-signal-bars span");
      for (var i = 0; i < bars.length; i++) {
        bars[i].classList.toggle("on", i < rssi);
      }

      var connected = String(d.netstatus) === "1" || String(d.netstatus).toLowerCase() === "connected";
      var oper = d.oper || "Operator";
      state.netModeText = d.netmode || "4G LTE";
      updateHeroTitle();

      document.getElementById("u-hero-sub").textContent = signalLabel(rssi);
      var pill = document.getElementById("u-status-pill");
      pill.classList.toggle("offline", !connected);
      document.getElementById("u-pill-text").textContent = oper + " · " + (connected ? "Terhubung" : "Terputus");
      document.getElementById("u-conn-status").textContent = "Status Koneksi: " + (connected ? "Terhubung" : "Terputus");
      document.getElementById("u-net-mode").textContent = d.netmode ? (d.netmode + " / WCDMA Auto") : "LTE / WCDMA Auto";
    }).catch(function () {});

    api(1029).then(function (r) {
      if (!r || r.flag !== "1" || !r.results || !r.results[0]) return;
      var d = r.results[0];
      if (d.dbm) {
        state.dbmText = d.dbm;
        updateHeroTitle();
      }
      if (d.uptime) {
        document.getElementById("u-uptime").textContent = "Aktif: " + d.uptime;
      }
    }).catch(function () {});

    api(1003).then(function (r) {
      if (!r || r.flag !== "1" || !r.results || !r.results[0]) return;
      var d = r.results[0];
      var rxKb = parseFloat(d.rx_bytes || d.down_bytes || d.download || 0) || 0;
      var txKb = parseFloat(d.tx_bytes || d.up_bytes || d.upload || 0) || 0;
      var now = Date.now();
      if (state.lastTick > 0 && now > state.lastTick) {
        var dtSec = (now - state.lastTick) / 1000;
        var dlMbps = Math.max(0, ((rxKb - state.lastRx) * 8) / (dtSec * 1000));
        var ulMbps = Math.max(0, ((txKb - state.lastTx) * 8) / (dtSec * 1000));
        document.getElementById("u-dl").textContent = dlMbps.toFixed(1) + " Mbps";
        document.getElementById("u-ul").textContent = ulMbps.toFixed(1) + " Mbps";
      }
      state.lastRx = rxKb;
      state.lastTx = txKb;
      state.lastTick = now;
    }).catch(function () {});

    api(1068).then(function (r) {
      if (!r || r.flag !== "1" || !r.results || !r.results[0]) return;
      renderUsage(r.results[0]);
    }).catch(function () {});
  }

  // Boot: verify session via WHOAMI (1060)
  api(1060).then(function (r) {
    if (!r || r.flag !== "1" || !r.results || !r.results[0]) {
      window.location.replace("index.html");
      return;
    }
    poll();
    setInterval(poll, 5000);
  }).catch(function () {
    window.location.replace("index.html");
  });
})();
