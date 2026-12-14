package com.mifiservice.security;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.FileReader;
import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.InetAddress;

import org.json.JSONArray;
import org.json.JSONObject;

/**
 * Hardware-maximizing features for UZ801 (MSM8916):
 * 1071 Telemetry & LTE Band Lock, 1072 Thermal Guard / Tx Power / LED Night Mode / Safe ADB,
 * 1073 Modem Bearer Watchdog, 1074 Lightweight SMS Inbox, 1075 Wi-Fi Repeater (P2P->STA).
 */
public final class HardwareFeatures {
    private static final String[] BANDS = { "auto", "B1", "B3", "B5", "B8", "B40" };
    private static final int THROTTLE_TEMP_C = 60;
    private static final int CRITICAL_TEMP_C = 63;
    private static final int RECOVER_TEMP_C = 55;
    private static final int THROTTLE_FREQ_KHZ = 400000;
    private static final int CRITICAL_FREQ_KHZ = 200000;
    private static volatile long lastThermalCheckMs = 0L;
    private static volatile long lastWatchdogCheckMs = 0L;
    private static volatile int consecutiveDataFails = 0;
    private static volatile boolean wcnssTuned = false;
    private static volatile boolean autoChannelDone = false;
    private static volatile int pendingApChannel = -1;
    private static volatile int pendingApBonding = -1;

    private HardwareFeatures() {
    }

    private static boolean asBool(JSONObject obj, String key, boolean def) {
        if (obj == null || !obj.has(key)) return def;
        Object v = obj.opt(key);
        if (v instanceof Boolean) return ((Boolean) v).booleanValue();
        if (v instanceof Number) return ((Number) v).intValue() != 0;
        if (v instanceof String) {
            String t = ((String) v).trim().toLowerCase();
            if ("true".equals(t) || "1".equals(t)) return true;
            if ("false".equals(t) || "0".equals(t)) return false;
        }
        return def;
    }

    public static JSONObject handleTelemetry(JSONObject body) throws Exception {
        synchronized (AuthStore.class) {
            JSONObject store = AuthStore.read();
            JSONObject tel = store.optJSONObject("telemetry");
            if (tel == null) {
                tel = new JSONObject();
            }
            String action = body == null ? "" : body.optString("action", "");
            if ("setBand".equals(action)) {
                String band = body.optString("band", "auto");
                if (!isAllowedBand(band)) {
                    band = "auto";
                }
                tel.put("band", band);
                store.put("telemetry", tel);
                AuthStore.write(store);
            }
            JSONObject out = new JSONObject();
            out.put("band", tel.optString("band", "auto"));
            out.put("iface", readIfaceState());
            int[] tz = readThermalSummary();
            out.put("thermalZones", tz[0]);
            out.put("maxTempC", tz[1]);
            out.put("sinr", tel.optString("sinr", "--"));
            out.put("rsrp", tel.optString("rsrp", "--"));
            out.put("rsrq", tel.optString("rsrq", "--"));
            out.put("pci", tel.optString("pci", "--"));
            applyLiveTelephonySignals(out);
            return out;
        }
    }

    public static JSONObject handleControl(JSONObject body) throws Exception {
        synchronized (AuthStore.class) {
            JSONObject store = AuthStore.read();
            JSONObject ctrl = store.optJSONObject("hardware");
            if (ctrl == null) {
                ctrl = new JSONObject();
                ctrl.put("txPower", "high");
                ctrl.put("ledNightMode", false);
                ctrl.put("adbEnabled", false);
                ctrl.put("thermalAutoThrottle", true);
            }
            boolean changed = false;
            if (body != null) {
                if (body.has("txPower")) {
                    String tx = body.optString("txPower", "high");
                    if ("low".equals(tx) || "medium".equals(tx) || "high".equals(tx)) {
                        ctrl.put("txPower", tx);
                        ctrl.remove("prevTxPower");
                        applyWifiTxPower(tx);
                        changed = true;
                    }
                }
                if (body.has("ledNightMode")) {
                    boolean night = asBool(body, "ledNightMode", false);
                    ctrl.put("ledNightMode", night);
                    applyLedNightMode(night);
                    changed = true;
                }
                if (body.has("adbEnabled")) {
                    ctrl.put("adbEnabled", asBool(body, "adbEnabled", false));
                    changed = true;
                }
                if (body.has("thermalAutoThrottle")) {
                    ctrl.put("thermalAutoThrottle", asBool(body, "thermalAutoThrottle", true));
                    changed = true;
                }
                if (body.has("wifiChannel")) {
                    String ch = body.optString("wifiChannel", "6").trim();
                    if ("1".equals(ch) || "6".equals(ch) || "11".equals(ch) || "0".equals(ch)) {
                        ctrl.put("wifiChannel", ch);
                        applyHostapdChannel(ch);
                        changed = true;
                    }
                }
            }
            boolean wasThrottled = asBool(ctrl, "throttled", false);
            boolean autoThrottle = asBool(ctrl, "thermalAutoThrottle", true);
            int[] tz = readThermalSummary();
            int maxT = tz[1];
            if (autoThrottle && maxT >= THROTTLE_TEMP_C) {
                if (!ctrl.has("prevTxPower")) {
                    String curTx = ctrl.optString("txPower", "high");
                    ctrl.put("prevTxPower", ("low".equals(curTx) || "medium".equals(curTx)) ? "high" : curTx);
                }
                ctrl.put("txPower", "low");
                ctrl.put("throttled", true);
                if (maxT >= CRITICAL_TEMP_C) {
                    applyWifiTxPower("min");
                    applyCpuOnlineCores(1);
                    applyCpuMaxFreqKhz(CRITICAL_FREQ_KHZ);
                } else {
                    applyWifiTxPower("low");
                    applyCpuOnlineCores(2);
                    applyCpuMaxFreqKhz(THROTTLE_FREQ_KHZ);
                }
                applyCpuGovernor("powersave");
                changed = true;
            } else if (autoThrottle && maxT >= RECOVER_TEMP_C && maxT < THROTTLE_TEMP_C) {
                if (!ctrl.has("prevTxPower")) {
                    String curTx = ctrl.optString("txPower", "high");
                    ctrl.put("prevTxPower", ("low".equals(curTx) || "medium".equals(curTx)) ? "high" : curTx);
                }
                if (!"medium".equals(ctrl.optString("txPower", ""))) {
                    ctrl.put("txPower", "medium");
                    applyWifiTxPower("medium");
                    changed = true;
                }
                if (wasThrottled) {
                    ctrl.put("throttled", false);
                    applyCpuOnlineCores(4);
                    restoreConfiguredCpu(store);
                    changed = true;
                }
            } else {
                if (ctrl.has("prevTxPower")) {
                    String restoreTx = ctrl.optString("prevTxPower", "high");
                    ctrl.put("txPower", restoreTx);
                    ctrl.remove("prevTxPower");
                    applyWifiTxPower(restoreTx);
                    changed = true;
                } else if (wasThrottled) {
                    ctrl.put("txPower", "high");
                    applyWifiTxPower("high");
                    changed = true;
                }
                if (wasThrottled) {
                    ctrl.put("throttled", false);
                    applyCpuOnlineCores(4);
                    restoreConfiguredCpu(store);
                    changed = true;
                }
            }
            if (changed) {
                store.put("hardware", ctrl);
                AuthStore.write(store);
            }
            return new JSONObject(ctrl.toString());
        }
    }

    public static JSONObject handleWatchdog(JSONObject body) throws Exception {
        synchronized (AuthStore.class) {
            JSONObject store = AuthStore.read();
            JSONObject wd = store.optJSONObject("watchdog");
            if (wd == null) {
                wd = new JSONObject();
                wd.put("enabled", true);
                wd.put("intervalSec", 120);
                wd.put("stallCount", 0);
                wd.put("lastCheckEpoch", 0L);
                wd.put("lastRecoveryEpoch", 0L);
                wd.put("status", "ready");
            }
            String action = body == null ? "" : body.optString("action", "");
            if ("set".equals(action)) {
                if (body.has("enabled")) {
                    wd.put("enabled", asBool(body, "enabled", true));
                }
                if (body.has("intervalSec")) {
                    int iv = body.optInt("intervalSec", 120);
                    if (iv < 30) iv = 30;
                    if (iv > 600) iv = 600;
                    wd.put("intervalSec", iv);
                }
            } else if ("probe".equals(action)) {
                runWatchdogProbe(wd);
            }
            store.put("watchdog", wd);
            AuthStore.write(store);
            return new JSONObject(wd.toString());
        }
    }

    public static JSONObject handleSms(JSONObject body) throws Exception {
        synchronized (AuthStore.class) {
            JSONObject store = AuthStore.read();
            JSONArray list = store.optJSONArray("smsInbox");
            if (list == null) {
                list = new JSONArray();
            }
            String action = body == null ? "list" : body.optString("action", "list");
            if ("delete".equals(action)) {
                String id = body.optString("id", "");
                JSONArray next = new JSONArray();
                for (int i = 0; i < list.length(); i++) {
                    JSONObject item = list.optJSONObject(i);
                    if (item != null && !id.equals(item.optString("id", ""))) {
                        next.put(item);
                    }
                }
                list = next;
                store.put("smsInbox", list);
                AuthStore.write(store);
            } else if ("seed".equals(action)) {
                JSONObject msg = new JSONObject();
                msg.put("id", String.valueOf(System.currentTimeMillis()));
                msg.put("sender", body.optString("sender", "Operator"));
                msg.put("body", body.optString("text", ""));
                msg.put("ts", System.currentTimeMillis() / 1000L);
                JSONArray next = new JSONArray();
                next.put(msg);
                for (int i = 0; i < list.length() && i < 19; i++) {
                    JSONObject prev = list.optJSONObject(i); if (prev != null) next.put(prev);
                }
                list = next;
                store.put("smsInbox", list);
                AuthStore.write(store);
            }
            JSONObject out = new JSONObject();
            out.put("messages", list);
            out.put("count", list.length());
            return out;
        }
    }

    public static JSONObject handleRepeater(JSONObject body) throws Exception {
        synchronized (AuthStore.class) {
            JSONObject store = AuthStore.read();
            JSONObject rep = store.optJSONObject("repeater");
            if (rep == null) {
                rep = new JSONObject();
                rep.put("enabled", true);
                rep.put("ssid", "");
                rep.put("security", "WPA2");
                rep.put("configured", false);
                rep.put("apPausedBySta", true);
            }
            String action = body == null ? "get" : body.optString("action", "get");
            if ("scan".equals(action)) {
                JSONObject out = new JSONObject(rep.toString());
                out.put("scanResults", scanWifiSta());
                return out;
            }
            boolean applied = false;
            if ("set".equals(action) || "connect".equals(action)) {
                boolean enabled = asBool(body, "enabled", false);
                String ssid = body.optString("ssid", "").trim();
                String sec = body.optString("security", "WPA2");
                String pwd = body.optString("pwd", "");
                boolean cfgOk = ssid.length() > 0 && ("OPEN".equals(sec) || pwd.length() >= 8);
                rep.put("enabled", enabled);
                rep.put("ssid", ssid);
                rep.put("security", "OPEN".equals(sec) ? "OPEN" : "WPA2");
                rep.put("configured", cfgOk);
                rep.put("apPausedBySta", enabled);
                store.put("repeater", rep);
                AuthStore.write(store);
                applied = applyWifiSta(enabled, ssid, "OPEN".equals(sec) ? "OPEN" : "WPA2", pwd);
            }
            JSONObject out = new JSONObject(rep.toString());
            out.put("wifiApplied", applied);
            return out;
        }
    }


    public static JSONObject handleTtl(JSONObject body) throws Exception {
        synchronized (AuthStore.class) {
            JSONObject store = AuthStore.read();
            JSONObject ttl = store.optJSONObject("ttl");
            if (ttl == null) {
                ttl = new JSONObject();
                ttl.put("mode", "off");
                ttl.put("ipv6Hl", false);
            }
            if (body != null && "set".equals(body.optString("action", ""))) {
                String mode = body.optString("mode", "off");
                if ("off".equals(mode) || "64".equals(mode) || "65".equals(mode) || "66".equals(mode)) {
                    ttl.put("mode", mode);
                }
                if (body.has("ipv6Hl")) {
                    ttl.put("ipv6Hl", asBool(body, "ipv6Hl", false));
                }
                store.put("ttl", ttl);
                AuthStore.write(store);
            }
            String mode = ttl.optString("mode", "off");
            JSONObject out = new JSONObject(ttl.toString());
            out.put("rulePreview", "off".equals(mode) ? "" : "iptables -t mangle -I POSTROUTING 1 -j TTL --ttl-set " + mode);
            return out;
        }
    }

    public static JSONObject handleCpuZram(JSONObject body) throws Exception {
        synchronized (AuthStore.class) {
            JSONObject store = AuthStore.read();
            JSONObject cz = store.optJSONObject("cpuZram");
            if (cz == null) {
                cz = new JSONObject();
                cz.put("governor", "ondemand");
                cz.put("maxFreqMhz", 1000);
                cz.put("zramLimitMB", 128);
            }
            if (body != null && "set".equals(body.optString("action", ""))) {
                String gov = body.optString("governor", "ondemand");
                if ("ondemand".equals(gov) || "interactive".equals(gov) || "powersave".equals(gov)) {
                    cz.put("governor", gov);
                }
                if (body.has("maxFreqMhz")) {
                    int f = body.optInt("maxFreqMhz", 1000);
                    if (f < 400) f = 400;
                    if (f > 1200) f = 1200;
                    cz.put("maxFreqMhz", f);
                }
                if (body.has("zramLimitMB")) {
                    int z = body.optInt("zramLimitMB", 128);
                    if (z < 0) z = 0;
                    if (z > 256) z = 256;
                    cz.put("zramLimitMB", z);
                }
                store.put("cpuZram", cz);
                AuthStore.write(store);
                JSONObject hw = store.optJSONObject("hardware");
                if (hw == null || !asBool(hw, "throttled", false)) {
                    applyCpuGovernor(cz.optString("governor", "interactive"));
                    applyCpuMaxFreqKhz(cz.optInt("maxFreqMhz", 1000) * 1000);
                }
            }
            JSONObject out = new JSONObject(cz.toString());
            out.put("sysGovernor", readFirstLine("/sys/devices/system/cpu/cpu0/cpufreq/scaling_governor", cz.optString("governor", "ondemand")));
            return out;
        }
    }

    public static JSONObject handleNtpSchedule(JSONObject body) throws Exception {
        synchronized (AuthStore.class) {
            JSONObject store = AuthStore.read();
            JSONObject ntp = store.optJSONObject("ntpSchedule");
            if (ntp == null) {
                ntp = new JSONObject();
                ntp.put("ntpEnabled", true);
                ntp.put("ntpServer", "pool.ntp.org");
                ntp.put("autoRebootEnabled", false);
                ntp.put("rebootHour", 4);
                ntp.put("lastSyncEpoch", 0L);
            }
            String action = body == null ? "get" : body.optString("action", "get");
            if ("set".equals(action)) {
                if (body.has("ntpEnabled")) ntp.put("ntpEnabled", asBool(body, "ntpEnabled", true));
                if (body.has("ntpServer")) {
                    String srv = body.optString("ntpServer", "pool.ntp.org").trim();
                    if (srv.length() > 0) ntp.put("ntpServer", srv);
                }
                if (body.has("autoRebootEnabled")) ntp.put("autoRebootEnabled", asBool(body, "autoRebootEnabled", false));
                if (body.has("rebootHour")) {
                    int hr = body.optInt("rebootHour", 4);
                    if (hr < 0) hr = 0;
                    if (hr > 23) hr = 23;
                    ntp.put("rebootHour", hr);
                }
                store.put("ntpSchedule", ntp);
                AuthStore.write(store);
            } else if ("sync".equals(action)) {
                ntp.put("lastSyncEpoch", System.currentTimeMillis() / 1000L);
                store.put("ntpSchedule", ntp);
                AuthStore.write(store);
            }
            JSONObject out = new JSONObject(ntp.toString());
            out.put("deviceEpoch", System.currentTimeMillis() / 1000L);
            return out;
        }
    }

    public static JSONObject handleUsbGadget(JSONObject body) throws Exception {
        synchronized (AuthStore.class) {
            JSONObject store = AuthStore.read();
            JSONObject usb = store.optJSONObject("usbGadget");
            if (usb == null) {
                usb = new JSONObject();
                usb.put("usbMode", "rndis");
                usb.put("usbOnlyLowHeat", false);
            }
            if (body != null && "set".equals(body.optString("action", ""))) {
                String mode = body.optString("usbMode", "rndis");
                if ("rndis".equals(mode) || "ecm".equals(mode)) {
                    usb.put("usbMode", mode);
                }
                if (body.has("usbOnlyLowHeat")) {
                    usb.put("usbOnlyLowHeat", asBool(body, "usbOnlyLowHeat", false));
                }
                store.put("usbGadget", usb);
                AuthStore.write(store);
            }
            JSONObject out = new JSONObject(usb.toString());
            String st = readFirstLine("/sys/class/net/usb0/operstate", "");
            if (st.length() == 0) st = readFirstLine("/sys/class/net/rndis0/operstate", "standby");
            out.put("usbIfaceState", st);
            return out;
        }
    }

    public static JSONObject handleWol(JSONObject body) throws Exception {
        synchronized (AuthStore.class) {
            JSONObject store = AuthStore.read();
            JSONObject wol = store.optJSONObject("wol");
            if (wol == null) {
                wol = new JSONObject();
                wol.put("lastMac", "");
                wol.put("sentCount", 0);
                wol.put("lastSentEpoch", 0L);
            }
            if (body != null && "send".equals(body.optString("action", ""))) {
                String mac = body.optString("mac", "").trim().toUpperCase();
                if (Validator.isMac(mac)) {
                    sendMagicPacket(mac);
                    wol.put("lastMac", mac);
                    wol.put("sentCount", wol.optInt("sentCount", 0) + 1);
                    wol.put("lastSentEpoch", System.currentTimeMillis() / 1000L);
                    store.put("wol", wol);
                    AuthStore.write(store);
                }
            }
            return new JSONObject(wol.toString());
        }
    }

    private static void sendMagicPacket(String mac) {
        DatagramSocket sock = null;
        try {
            String[] parts = mac.split(":");
            byte[] macBytes = new byte[6];
            for (int i = 0; i < 6; i++) {
                macBytes[i] = (byte) Integer.parseInt(parts[i], 16);
            }
            byte[] pkt = new byte[102];
            for (int i = 0; i < 6; i++) pkt[i] = (byte) 0xff;
            for (int i = 6; i < pkt.length; i += 6) {
                System.arraycopy(macBytes, 0, pkt, i, 6);
            }
            sock = new DatagramSocket();
            sock.setBroadcast(true);
            DatagramPacket dp = new DatagramPacket(pkt, pkt.length, InetAddress.getByName("255.255.255.255"), 9);
            sock.send(dp);
        } catch (Exception ignored) {
        } finally {
            if (sock != null) try { sock.close(); } catch (Exception ignored) {}
        }
    }

    private static String readFirstLine(String path, String fallback) {
        File f = new File(path);
        if (!f.isFile() || !f.canRead()) return fallback;
        BufferedReader r = null;
        try {
            r = new BufferedReader(new FileReader(f));
            String line = r.readLine();
            return (line != null && line.trim().length() > 0) ? line.trim() : fallback;
        } catch (Exception ignored) {
            return fallback;
        } finally {
            if (r != null) try { r.close(); } catch (Exception ignored) {}
        }
    }


    private static Object getWifiManager() {
        try {
            com.mifiservice.device.WifiApController ap = com.mifiservice.device.WifiApController.getInstance();
            if (ap == null) return null;
            java.lang.reflect.Field f = ap.getClass().getDeclaredField("mWifiManager");
            f.setAccessible(true);
            return f.get(ap);
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static void setApEnabledSafe(boolean on) {
        try {
            com.mifiservice.device.WifiApController ap = com.mifiservice.device.WifiApController.getInstance();
            if (ap == null) return;
            android.net.wifi.WifiConfiguration cfg = on ? ap.getWifiApConfiguration() : null;
            java.lang.reflect.Method m = ap.getClass().getMethod("setWifiApEnabled",
                    android.net.wifi.WifiConfiguration.class, boolean.class);
            m.invoke(ap, cfg, Boolean.valueOf(on));
        } catch (Throwable ignored) {
        }
    }

    private static JSONArray scanWifiSta() {
        JSONArray arr = new JSONArray();
        try {
            Object wm = getWifiManager();
            if (wm == null) return arr;
            setApEnabledSafe(false);
            wm.getClass().getMethod("setWifiEnabled", boolean.class).invoke(wm, Boolean.TRUE);
            wm.getClass().getMethod("startScan").invoke(wm);
            Object resObj = wm.getClass().getMethod("getScanResults").invoke(wm);
            if (resObj instanceof java.util.List) {
                java.util.List<?> list = (java.util.List<?>) resObj;
                java.util.HashSet<String> seen = new java.util.HashSet<String>();
                for (int i = 0; i < list.size() && arr.length() < 20; i++) {
                    Object sr = list.get(i);
                    if (sr == null) continue;
                    String ssid = String.valueOf(sr.getClass().getField("SSID").get(sr));
                    if (ssid == null || ssid.length() == 0 || seen.contains(ssid)) continue;
                    seen.add(ssid);
                    int level = sr.getClass().getField("level").getInt(sr);
                    String caps = String.valueOf(sr.getClass().getField("capabilities").get(sr));
                    JSONObject item = new JSONObject();
                    item.put("ssid", ssid);
                    item.put("level", level);
                    item.put("security", (caps != null && (caps.contains("WPA") || caps.contains("WEP"))) ? "WPA2" : "OPEN");
                    arr.put(item);
                }
            }
        } catch (Throwable ignored) {
        }
        return arr;
    }

    private static boolean applyWifiSta(boolean enabled, String ssid, String sec, String pwd) {
        try {
            Object wm = getWifiManager();
            if (wm == null) return false;
            if (!enabled) {
                wm.getClass().getMethod("setWifiEnabled", boolean.class).invoke(wm, Boolean.FALSE);
                setApEnabledSafe(true);
                return true;
            }
            if (ssid == null || ssid.length() == 0) return false;
            setApEnabledSafe(false);
            wm.getClass().getMethod("setWifiEnabled", boolean.class).invoke(wm, Boolean.TRUE);
            android.net.wifi.WifiConfiguration wc = new android.net.wifi.WifiConfiguration();
            wc.SSID = "\"" + ssid + "\"";
            if ("OPEN".equals(sec)) {
                java.util.BitSet km = (java.util.BitSet) wc.getClass().getField("allowedKeyManagement").get(wc);
                if (km != null) km.set(0);
            } else {
                wc.preSharedKey = "\"" + pwd + "\"";
            }
            Integer netId = (Integer) wm.getClass().getMethod("addNetwork",
                    android.net.wifi.WifiConfiguration.class).invoke(wm, wc);
            if (netId != null && netId.intValue() >= 0) {
                wm.getClass().getMethod("enableNetwork", int.class, boolean.class)
                        .invoke(wm, netId, Boolean.TRUE);
                wm.getClass().getMethod("saveConfiguration").invoke(wm);
                wm.getClass().getMethod("reconnect").invoke(wm);
                return true;
            }
        } catch (Throwable ignored) {
        }
        return false;
    }

    private static boolean isAllowedBand(String band) {
        for (int i = 0; i < BANDS.length; i++) {
            if (BANDS[i].equals(band)) return true;
        }
        return false;
    }

    private static String readIfaceState() {
        String[] ifaces = { "rmnet0", "rmnet_data0", "eth0", "wlan0" };
        for (int i = 0; i < ifaces.length; i++) {
            File f = new File("/sys/class/net/" + ifaces[i] + "/operstate");
            if (f.isFile() && f.canRead()) {
                BufferedReader r = null;
                try {
                    r = new BufferedReader(new FileReader(f));
                    String line = r.readLine();
                    if (line != null && line.trim().length() > 0) {
                        return ifaces[i] + ":" + line.trim();
                    }
                } catch (Exception ignored) {
                } finally {
                    if (r != null) try { r.close(); } catch (Exception ignored) {}
                }
            }
        }
        return "unknown";
    }

    private static int readTempC(File f) {
        String raw = readFirstLine(f.getPath(), "");
        if (raw.length() == 0) return -1;
        try {
            int v = Integer.parseInt(raw);
            return v > 1000 ? v / 1000 : v;
        } catch (Exception e) {
            return -1;
        }
    }

    private static int[] readThermalSummary() {
        int count = 0;
        int max = -1;
        for (int i = 0; i < 10; i++) {
            File f = new File("/sys/class/thermal/thermal_zone" + i + "/temp");
            if (f.isFile() && f.canRead()) {
                int t = readTempC(f);
                if (t >= 0) {
                    count++;
                    if (t > max) max = t;
                }
            }
        }
        return new int[] { count, max };
    }

    private static void applyLedNightMode(boolean night) {
        File leds = new File("/sys/class/leds");
        if (!leds.isDirectory()) return;
        File[] children = leds.listFiles();
        if (children == null) return;
        byte[] val = (night ? "0\n" : "255\n").getBytes();
        for (int i = 0; i < children.length; i++) {
            File br = new File(children[i], "brightness");
            if (br.isFile() && br.canWrite()) {
                FileOutputStream fos = null;
                try {
                    fos = new FileOutputStream(br);
                    fos.write(val);
                } catch (Exception ignored) {
                } finally {
                    if (fos != null) try { fos.close(); } catch (Exception ignored) {}
                }
            }
        }
    }

    public static void enforceBackgroundTasks() {
        ensureWcnssStabilityTuning();
        ensurePendingAutoChannelApplied();
        enforceThermalLimit();
        enforceWatchdog();
    }

    public static void prepareAutoChannel(android.net.wifi.WifiManager wm) {
        if (autoChannelDone || wm == null) {
            return;
        }
        autoChannelDone = true;
        try {
            boolean wasWifiEnabled = wm.isWifiEnabled();
            if (!wasWifiEnabled) {
                wm.setWifiEnabled(true);
                for (int i = 0; i < 12; i++) {
                    if (wm.isWifiEnabled()) break;
                    Thread.sleep(250L);
                }
            }
            wm.startScan();
            java.util.List<android.net.wifi.ScanResult> results = null;
            for (int i = 0; i < 14; i++) {
                Thread.sleep(300L);
                results = wm.getScanResults();
                if (results != null && !results.isEmpty()) {
                    break;
                }
            }

            int[] candidates = new int[] { 1, 6, 11 };
            int[] scores = new int[] { 0, 0, 0 };
            int[] overlapStrong = new int[] { 0, 0, 0 };
            int total24 = 0;

            if (results != null) {
                for (int i = 0; i < results.size(); i++) {
                    android.net.wifi.ScanResult sr = results.get(i);
                    if (sr == null || sr.frequency < 2400 || sr.frequency > 2485) {
                        continue;
                    }
                    total24++;
                    int apCh = (sr.frequency - 2407) / 5;
                    int weight = Math.max(5, 100 + sr.level);
                    for (int c = 0; c < candidates.length; c++) {
                        int dist = Math.abs(apCh - candidates[c]);
                        if (dist <= 4) {
                            scores[c] += weight * (5 - dist);
                            if (sr.level >= -75) {
                                overlapStrong[c]++;
                            }
                        }
                    }
                }
            }

            int bestIdx = 0;
            for (int c = 1; c < candidates.length; c++) {
                if (scores[c] < scores[bestIdx]) {
                    bestIdx = c;
                }
            }
            int bestCh = candidates[bestIdx];
            int bonding = (total24 <= 4 && overlapStrong[bestIdx] == 0) ? 1 : 0;

            pendingApChannel = bestCh;
            pendingApBonding = bonding;
            applyWcnssBonding(bonding);
            applyHostapdChannelAndHt(bestCh, bonding);

            synchronized (AuthStore.class) {
                JSONObject store = AuthStore.read();
                JSONObject ctrl = store.optJSONObject("hardware");
                if (ctrl == null) {
                    ctrl = new JSONObject();
                }
                ctrl.put("wifiChannel", String.valueOf(bestCh));
                ctrl.put("channelBonding", bonding == 1);
                ctrl.put("nearbyWifiCount", total24);
                store.put("hardware", ctrl);
                AuthStore.write(store);
            }
            android.util.Log.i("HardwareFeatures", "AutoChannel selected ch=" + bestCh + " bonding=" + bonding + " nearby24=" + total24);
        } catch (Throwable t) {
            android.util.Log.w("HardwareFeatures", "AutoChannel scan failed: " + t.getMessage());
        }
    }

    private static synchronized void ensurePendingAutoChannelApplied() {
        if (pendingApChannel <= 0) {
            return;
        }
        File conf = new File("/data/misc/wifi/hostapd.conf");
        if (!conf.isFile() || !conf.canRead()) {
            return;
        }
        String desiredCh = "channel=" + pendingApChannel;
        String curCh = readMatchingLine(conf, "channel=");
        if (curCh == null) {
            return;
        }
        if (!desiredCh.equals(curCh.trim())) {
            applyHostapdChannelAndHt(pendingApChannel, pendingApBonding == 1 ? 1 : 0);
            runRootCmd("ndc softap stopap; sleep 1; ndc softap startap");
        }
        pendingApChannel = -1;
    }

    private static void applyWcnssBonding(int bonding) {
        String[] paths = new String[] {
                "/data/misc/wifi/WCNSS_qcom_cfg.ini",
                "/system/etc/wifi/WCNSS_qcom_cfg.ini"
        };
        String line = "gChannelBondingMode24GHz=" + bonding;
        for (int i = 0; i < paths.length; i++) {
            File f = new File(paths[i]);
            if (!f.isFile() || !f.canRead()) {
                continue;
            }
            String existing = readMatchingLine(f, "gChannelBondingMode24GHz=");
            if (existing != null) {
                replaceConfigLines(f, new String[] { "gChannelBondingMode24GHz=" }, new String[] { line });
            } else {
                replaceConfigLines(f, new String[] { "END" }, new String[] { line + "\n\nEND" });
            }
        }
    }

    private static void applyHostapdChannelAndHt(int ch, int bonding) {
        File conf = new File("/data/misc/wifi/hostapd.conf");
        if (!conf.isFile() || !conf.canRead()) {
            return;
        }
        String htCap = "[SHORT-GI-20][GF][DSSS_CCK-40][LSIG-TXOP-PROT]";
        if (bonding == 1) {
            String htDir = (ch >= 7) ? "[HT40-]" : "[HT40+]";
            htCap = htDir + "[SHORT-GI-20][SHORT-GI-40][DSSS_CCK-40][LSIG-TXOP-PROT]";
        }
        replaceConfigLines(conf,
                new String[] { "channel=", "ht_capab=" },
                new String[] { "channel=" + ch, "ht_capab=" + htCap });
    }

    private static String readMatchingLine(File f, String prefix) {
        BufferedReader r = null;
        try {
            r = new BufferedReader(new FileReader(f));
            String line;
            while ((line = r.readLine()) != null) {
                if (line.startsWith(prefix)) {
                    return line;
                }
            }
        } catch (Exception ignored) {
        } finally {
            if (r != null) try { r.close(); } catch (Exception ignored) {}
        }
        return null;
    }

    public static synchronized void enforceThermalLimit() {
        long now = System.currentTimeMillis();
        if (now - lastThermalCheckMs < 3000L) {
            return;
        }
        lastThermalCheckMs = now;
        try {
            handleControl(null);
        } catch (Throwable ignored) {
        }
    }

    public static synchronized void enforceWatchdog() {
        long nowMs = System.currentTimeMillis();
        long intervalMs = 120000L;
        try {
            synchronized (AuthStore.class) {
                JSONObject store = AuthStore.read();
                JSONObject wd = store.optJSONObject("watchdog");
                if (wd != null) {
                    if (!asBool(wd, "enabled", true)) {
                        return;
                    }
                    int iv = wd.optInt("intervalSec", 120);
                    if (iv < 30) iv = 30;
                    if (iv > 600) iv = 600;
                    intervalMs = iv * 1000L;
                }
            }
        } catch (Throwable ignored) {
        }
        if (nowMs - lastWatchdogCheckMs < intervalMs) {
            return;
        }
        lastWatchdogCheckMs = nowMs;
        try {
            JSONObject req = new JSONObject();
            req.put("action", "probe");
            handleWatchdog(req);
        } catch (Throwable ignored) {
        }
    }

    private static void runWatchdogProbe(JSONObject wd) throws Exception {
        long now = System.currentTimeMillis() / 1000L;
        wd.put("lastCheckEpoch", now);
        boolean enabled = asBool(wd, "enabled", true);
        ensureBridgeAndApHealth();
        String telOut = runRootCmdOut("dumpsys telephony.registry");
        boolean dataPossible = telOut.indexOf("mDataConnectionPossible=true") >= 0;
        boolean dataConnected = telOut.indexOf("mDataConnectionState=2") >= 0;
        String iface = readIfaceState();
        if (!dataPossible && !dataConnected && iface.indexOf(":up") < 0) {
            consecutiveDataFails = 0;
            wd.put("status", "standby-no-sim");
            return;
        }
        boolean pingOk = runRootPing("8.8.8.8") || runRootPing("1.1.1.1");
        if (pingOk) {
            consecutiveDataFails = 0;
            wd.put("status", "healthy");
            return;
        }
        consecutiveDataFails++;
        if (!enabled) {
            wd.put("status", "stalled");
            return;
        }
        wd.put("stallCount", wd.optInt("stallCount", 0) + 1);
        wd.put("lastRecoveryEpoch", now);
        if (consecutiveDataFails >= 3) {
            runRootCmd("killall rild");
            consecutiveDataFails = 0;
            wd.put("status", "recovered-rild");
        } else {
            runRootCmd("svc data disable; sleep 2; svc data enable");
            wd.put("status", "recovered-data");
        }
    }

    private static void ensureBridgeAndApHealth() {
        String brState = readFirstLine("/sys/class/net/br0/operstate", "");
        if ("down".equals(brState)) {
            runRootCmd("ifconfig br0 up");
        }
    }

    private static void ensureWcnssStabilityTuning() {
        if (wcnssTuned) {
            return;
        }
        wcnssTuned = true;
        String cfg = "/data/misc/wifi/WCNSS_qcom_cfg.ini";
        File f = new File(cfg);
        if (!f.isFile() || !f.canRead()) {
            return;
        }
        File bak = new File(cfg + ".bak");
        if (!bak.exists()) {
            copyFileSimple(f, bak);
        }
        replaceConfigLines(f,
                new String[] { "gEnableImps=1", "gEnableBmps=1", "gEnableIdleScan=1" },
                new String[] { "gEnableImps=0", "gEnableBmps=0", "gEnableIdleScan=0" });
    }

    private static void applyHostapdChannel(String ch) {
        File conf = new File("/data/misc/wifi/hostapd.conf");
        if (conf.isFile() && conf.canRead()) {
            replaceConfigLines(conf,
                    new String[] { "channel=" },
                    new String[] { "channel=" + ch });
        }
        runRootCmd("ndc softap stopap; sleep 1; ndc softap startap");
    }

    private static void copyFileSimple(File src, File dst) {
        BufferedReader r = null;
        FileOutputStream fos = null;
        try {
            r = new BufferedReader(new FileReader(src));
            StringBuilder sb = new StringBuilder();
            String line;
            while ((line = r.readLine()) != null) {
                sb.append(line).append('\n');
            }
            fos = new FileOutputStream(dst);
            fos.write(sb.toString().getBytes());
        } catch (Exception ignored) {
        } finally {
            if (r != null) try { r.close(); } catch (Exception ignored) {}
            if (fos != null) try { fos.close(); } catch (Exception ignored) {}
        }
    }

    private static void replaceConfigLines(File f, String[] prefixes, String[] replacements) {
        BufferedReader r = null;
        FileOutputStream fos = null;
        try {
            r = new BufferedReader(new FileReader(f));
            StringBuilder sb = new StringBuilder();
            String line;
            boolean modified = false;
            while ((line = r.readLine()) != null) {
                String outLine = line;
                for (int i = 0; i < prefixes.length; i++) {
                    if (line.startsWith(prefixes[i])) {
                        outLine = replacements[i];
                        if (!outLine.equals(line)) {
                            modified = true;
                        }
                        break;
                    }
                }
                sb.append(outLine).append('\n');
            }
            r.close();
            r = null;
            if (modified) {
                File tmp = new File(f.getPath() + ".tmp");
                fos = new FileOutputStream(tmp, false);
                fos.write(sb.toString().getBytes());
                fos.flush();
                fos.close();
                fos = null;
                if (!tmp.renameTo(f)) {
                    fos = new FileOutputStream(f, false);
                    fos.write(sb.toString().getBytes());
                    tmp.delete();
                }
            }
        } catch (Exception ignored) {
        } finally {
            if (r != null) try { r.close(); } catch (Exception ignored) {}
            if (fos != null) try { fos.close(); } catch (Exception ignored) {}
        }
    }

    private static void applyLiveTelephonySignals(JSONObject out) {
        try {
            String dump = runRootCmdOut("dumpsys telephony.registry");
            if (dump == null || dump.length() == 0) {
                return;
            }
            int idx = dump.indexOf("mSignalStrength=SignalStrength:");
            if (idx >= 0) {
                int end = dump.indexOf('\n', idx);
                String line = end > idx ? dump.substring(idx, end).trim() : dump.substring(idx).trim();
                String[] parts = line.split("\\s+");
                if (parts.length >= 12) {
                    int rsrp = parseIntSafe(parts[9], 2147483647);
                    int rsrq = parseIntSafe(parts[10], 2147483647);
                    int rssnr = parseIntSafe(parts[11], 2147483647);
                    if (rsrp > -200 && rsrp < 0) {
                        out.put("rsrp", rsrp + " dBm");
                    }
                    if (rsrq > -50 && rsrq <= 0) {
                        out.put("rsrq", rsrq + " dB");
                    }
                    if (rssnr >= -200 && rssnr <= 300) {
                        out.put("sinr", (rssnr / 10.0) + " dB");
                    }
                }
            }
        } catch (Throwable ignored) {
        }
    }

    private static int parseIntSafe(String s, int def) {
        try {
            return Integer.parseInt(s.trim());
        } catch (Exception ignored) {
            return def;
        }
    }

    private static boolean runRootPing(String host) {
        Process p = null;
        try {
            p = Runtime.getRuntime().exec(new String[] { "su", "-c", "ping -c 1 -W 3 " + host + " >/dev/null 2>&1" });
            return p.waitFor() == 0;
        } catch (Exception ignored) {
            return false;
        } finally {
            if (p != null) {
                try { p.destroy(); } catch (Exception ignored) {}
            }
        }
    }

    private static String runRootCmdOut(String cmd) {
        Process p = null;
        BufferedReader r = null;
        StringBuilder sb = new StringBuilder();
        try {
            p = Runtime.getRuntime().exec(new String[] { "su", "-c", cmd });
            r = new BufferedReader(new java.io.InputStreamReader(p.getInputStream()));
            String line;
            while ((line = r.readLine()) != null) {
                sb.append(line).append('\n');
            }
            p.waitFor();
        } catch (Exception ignored) {
        } finally {
            if (r != null) try { r.close(); } catch (Exception ignored) {}
            if (p != null) try { p.destroy(); } catch (Exception ignored) {}
        }
        return sb.toString();
    }

    private static void restoreConfiguredCpu(JSONObject store) {
        JSONObject cz = store == null ? null : store.optJSONObject("cpuZram");
        String gov = cz == null ? "interactive" : cz.optString("governor", "interactive");
        int maxMhz = cz == null ? 800 : cz.optInt("maxFreqMhz", 800);
        applyCpuGovernor(gov);
        applyCpuMaxFreqKhz(maxMhz * 1000);
    }

    private static void applyCpuMaxFreqKhz(int khz) {
        if (khz < 200000) khz = 200000;
        if (khz > 1190400) khz = 1190400;
        String val = String.valueOf(khz);
        StringBuilder sb = new StringBuilder();
        for (int cpu = 0; cpu < 4; cpu++) {
            String path = "/sys/devices/system/cpu/cpu" + cpu + "/cpufreq/scaling_max_freq";
            if (!new File(path).exists()) continue;
            if (val.equals(readFirstLine(path, "").trim())) continue;
            if (!writeSysfsDirect(path, val)) {
                sb.append("echo ").append(val).append(" > ").append(path).append(" 2>/dev/null; ");
            }
        }
        if (sb.length() > 0) {
            runRootCmd(sb.toString());
        }
    }

    private static void applyCpuOnlineCores(int maxOnline) {
        if (maxOnline < 1) maxOnline = 1;
        if (maxOnline > 4) maxOnline = 4;
        StringBuilder sb = new StringBuilder();
        for (int cpu = 1; cpu < 4; cpu++) {
            String path = "/sys/devices/system/cpu/cpu" + cpu + "/online";
            if (!new File(path).exists()) continue;
            String val = (cpu < maxOnline) ? "1" : "0";
            if (val.equals(readFirstLine(path, "").trim())) continue;
            if (!writeSysfsDirect(path, val)) {
                sb.append("echo ").append(val).append(" > ").append(path).append(" 2>/dev/null; ");
            }
        }
        if (sb.length() > 0) {
            runRootCmd(sb.toString());
        }
    }

    private static void applyWifiTxPower(String level) {
        String dbm;
        if ("min".equals(level)) {
            dbm = "5";
        } else if ("low".equals(level)) {
            dbm = "10";
        } else if ("medium".equals(level)) {
            dbm = "14";
        } else {
            dbm = "auto";
        }
        runRootCmd("iwconfig wlan0 txpower " + dbm + " 2>/dev/null");
    }

    private static void applyCpuGovernor(String gov) {
        if (!"ondemand".equals(gov) && !"interactive".equals(gov) && !"powersave".equals(gov)) {
            return;
        }
        StringBuilder sb = new StringBuilder();
        for (int cpu = 0; cpu < 4; cpu++) {
            String path = "/sys/devices/system/cpu/cpu" + cpu + "/cpufreq/scaling_governor";
            if (!new File(path).exists()) continue;
            if (gov.equals(readFirstLine(path, "").trim())) continue;
            if (!writeSysfsDirect(path, gov)) {
                sb.append("echo ").append(gov).append(" > ").append(path).append(" 2>/dev/null; ");
            }
        }
        if (sb.length() > 0) {
            runRootCmd(sb.toString());
        }
    }

    private static boolean writeSysfsDirect(String path, String value) {
        File f = new File(path);
        if (!f.isFile() || !f.canWrite()) {
            return false;
        }
        FileOutputStream fos = null;
        try {
            fos = new FileOutputStream(f);
            fos.write((value + "\n").getBytes());
            return true;
        } catch (Exception ignored) {
            return false;
        } finally {
            if (fos != null) try { fos.close(); } catch (Exception ignored) {}
        }
    }

    private static void runRootCmd(String cmd) {
        String[] argv = new File("/system/xbin/su").exists() || new File("/system/bin/su").exists()
                ? new String[] { "su", "-c", cmd }
                : new String[] { "sh", "-c", cmd };
        Process p = null;
        try {
            p = Runtime.getRuntime().exec(argv);
            waitWithTimeout(p, 2000L);
        } catch (Exception ignored) {
        } finally {
            if (p != null) {
                try { p.destroy(); } catch (Exception ignored) {}
            }
        }
    }

    private static boolean waitWithTimeout(Process p, long timeoutMs) {
        long deadline = System.currentTimeMillis() + timeoutMs;
        while (System.currentTimeMillis() < deadline) {
            try {
                p.exitValue();
                return true;
            } catch (IllegalThreadStateException running) {
                try { Thread.sleep(50L); } catch (InterruptedException ie) { break; }
            }
        }
        try { p.destroy(); } catch (Exception ignored) {}
        return false;
    }
}
