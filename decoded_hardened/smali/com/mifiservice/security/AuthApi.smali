.class public final Lcom/mifiservice/security/AuthApi;
.super Ljava/lang/Object;
.source "AuthApi.java"


# static fields
.field public static final GET_PREFS:I = 0x428

.field public static final LIST:I = 0x426

.field public static final LOGOUT:I = 0x425

.field public static final NEW_RECOVERY_CODE:I = 0x42b

.field public static final RECOVER:I = 0x42a

.field public static final REVOKE:I = 0x427

.field public static final SET_PREFS:I = 0x429

.field public static final USAGE:I = 0x42c

.field public static final WHOAMI:I = 0x424

.field public static final WIFI_SHARE:I = 0x42d

.field public static final DEVICE_HEALTH:I = 0x42e

.field public static final TELEMETRY:I = 0x42f

.field public static final HW_CONTROL:I = 0x430

.field public static final WATCHDOG:I = 0x431

.field public static final SMS_INBOX:I = 0x432

.field public static final REPEATER:I = 0x433

.field public static final TTL_MANGLE:I = 0x434

.field public static final CPU_ZRAM:I = 0x435

.field public static final NTP_SCHEDULE:I = 0x436

.field public static final USB_GADGET:I = 0x437

.field public static final WOL:I = 0x438


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    return-void
.end method

.method static currentPasswordMatches(Ljava/lang/String;)Z
    .locals 2

    .line 198
    invoke-static {}, Lcom/mifiservice/config/MifiConfiguration;->getInstance()Lcom/mifiservice/config/MifiConfiguration;

    move-result-object v0

    .line 199
    if-eqz v0, :cond_0

    iget-object v1, v0, Lcom/mifiservice/config/MifiConfiguration;->loginPassword:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcom/mifiservice/config/MifiConfiguration;->loginPassword:Ljava/lang/String;

    .line 200
    invoke-static {v0, p0}, Lcom/mifiservice/security/Crypto;->constantTimeEquals(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 199
    :goto_0
    return p0
.end method

.method public static handle(ILjavax/servlet/http/HttpServletRequest;Ljavax/servlet/http/HttpServletResponse;Lorg/json/JSONObject;)V
    .locals 1

    .line 36
    const-string v0, "Cookie"

    invoke-interface {p1, v0}, Ljavax/servlet/http/HttpServletRequest;->getHeader(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mifiservice/security/SessionManager;->cookieToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1, p2, p3, v0}, Lcom/mifiservice/security/AuthApi;->handle(ILjavax/servlet/http/HttpServletRequest;Ljavax/servlet/http/HttpServletResponse;Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 37
    return-void
.end method

.method public static handle(ILjavax/servlet/http/HttpServletRequest;Ljavax/servlet/http/HttpServletResponse;Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 19

    .line 43
    move-object/from16 v0, p2

    move-object/from16 v1, p3

    :try_start_0
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 44
    nop

    .line 45
    nop

    .line 46
    const-string v4, "INVALID_INPUT:password"

    const-string v5, "RATE_LIMITED"

    const/16 v6, 0x1ad

    const-string v7, "NOT_FOUND"

    const-string v8, "STORAGE"

    const-string v9, "Retry-After"

    const-string v10, "password"

    const-string v11, "admin"

    const-string v12, "prefs"

    const-string v13, "id"

    const/4 v15, 0x0

    const/16 v16, 0x2

    const-string v3, "1"

    const/16 v17, 0x1

    const-string v14, ""

    const-string v18, "0"

    packed-switch p0, :pswitch_data_0

    .line 157
    goto/16 :goto_4

    .line 128
    :pswitch_0
    nop

    .line 129
    :try_start_1
    invoke-interface/range {p1 .. p1}, Ljavax/servlet/http/HttpServletRequest;->getRemoteAddr()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v11}, Lcom/mifiservice/security/SessionManager;->loginAllowed(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_0

    .line 130
    nop

    .line 131
    invoke-interface/range {p1 .. p1}, Ljavax/servlet/http/HttpServletRequest;->getRemoteAddr()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v11}, Lcom/mifiservice/security/SessionManager;->retryAfterSeconds(Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v1

    .line 130
    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v9, v1}, Ljavax/servlet/http/HttpServletResponse;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 132
    invoke-static {v0, v6, v5}, Lcom/mifiservice/security/AuthApi;->writeStatus(Ljavax/servlet/http/HttpServletResponse;ILjava/lang/String;)V

    .line 133
    return-void

    .line 135
    :cond_0
    invoke-virtual {v1, v10, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mifiservice/security/AuthApi;->currentPasswordMatches(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 136
    invoke-interface/range {p1 .. p1}, Ljavax/servlet/http/HttpServletRequest;->getRemoteAddr()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v11}, Lcom/mifiservice/security/SessionManager;->recordLoginFailure(Ljava/lang/String;Ljava/lang/String;)V

    .line 137
    nop

    .line 138
    nop

    .line 139
    move-object/from16 v1, v18

    goto/16 :goto_5

    .line 141
    :cond_1
    invoke-static {}, Lcom/mifiservice/security/WifiShare;->read()[Ljava/lang/String;

    move-result-object v1

    .line 142
    if-nez v1, :cond_2

    .line 143
    nop

    .line 144
    const-string v4, "UNAVAILABLE"

    .line 145
    move-object/from16 v1, v18

    goto/16 :goto_5

    .line 147
    :cond_2
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 148
    const-string v5, "ssid"

    aget-object v6, v1, v15

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 149
    const-string v5, "security"

    aget-object v6, v1, v17

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 150
    const-string v5, "wifiKey"

    aget-object v1, v1, v16

    invoke-virtual {v4, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 151
    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 152
    const-string v1, "Cache-Control"

    const-string v4, "no-store"

    invoke-interface {v0, v1, v4}, Ljavax/servlet/http/HttpServletResponse;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    const-string v1, "Pragma"

    const-string v4, "no-cache"

    invoke-interface {v0, v1, v4}, Ljavax/servlet/http/HttpServletResponse;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    goto/16 :goto_3

    .line 127
    :pswitch_a
    invoke-static {}, Lcom/mifiservice/security/DeviceHealth;->snapshot()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto/16 :goto_3

    :pswitch_b
    invoke-static {v1}, Lcom/mifiservice/security/HardwareFeatures;->handleTelemetry(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto/16 :goto_3

    :pswitch_c
    invoke-static {v1}, Lcom/mifiservice/security/HardwareFeatures;->handleControl(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto/16 :goto_3

    :pswitch_d
    invoke-static {v1}, Lcom/mifiservice/security/HardwareFeatures;->handleWatchdog(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto/16 :goto_3

    :pswitch_e
    invoke-static {v1}, Lcom/mifiservice/security/HardwareFeatures;->handleSms(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto/16 :goto_3

    :pswitch_f
    invoke-static {v1}, Lcom/mifiservice/security/HardwareFeatures;->handleRepeater(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto/16 :goto_3

    :pswitch_10
    invoke-static {v1}, Lcom/mifiservice/security/HardwareFeatures;->handleTtl(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto/16 :goto_3

    :pswitch_11
    invoke-static {v1}, Lcom/mifiservice/security/HardwareFeatures;->handleCpuZram(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto/16 :goto_3

    :pswitch_12
    invoke-static {v1}, Lcom/mifiservice/security/HardwareFeatures;->handleNtpSchedule(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto/16 :goto_3

    :pswitch_13
    invoke-static {v1}, Lcom/mifiservice/security/HardwareFeatures;->handleUsbGadget(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto/16 :goto_3

    :pswitch_14
    invoke-static {v1}, Lcom/mifiservice/security/HardwareFeatures;->handleWol(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto/16 :goto_3

    .line 125
    :pswitch_1
    invoke-static {}, Lcom/mifiservice/security/UsageTracker;->snapshot()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 126
    goto/16 :goto_3

    .line 100
    :pswitch_2
    nop

    .line 101
    invoke-interface/range {p1 .. p1}, Ljavax/servlet/http/HttpServletRequest;->getRemoteAddr()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v11}, Lcom/mifiservice/security/SessionManager;->loginAllowed(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_3

    .line 102
    nop

    .line 103
    invoke-interface/range {p1 .. p1}, Ljavax/servlet/http/HttpServletRequest;->getRemoteAddr()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v11}, Lcom/mifiservice/security/SessionManager;->retryAfterSeconds(Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide v1

    .line 102
    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v9, v1}, Ljavax/servlet/http/HttpServletResponse;->addHeader(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    invoke-static {v0, v6, v5}, Lcom/mifiservice/security/AuthApi;->writeStatus(Ljavax/servlet/http/HttpServletResponse;ILjava/lang/String;)V

    .line 105
    return-void

    .line 107
    :cond_3
    invoke-virtual {v1, v10, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mifiservice/security/AuthApi;->currentPasswordMatches(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 108
    invoke-interface/range {p1 .. p1}, Ljavax/servlet/http/HttpServletRequest;->getRemoteAddr()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v11}, Lcom/mifiservice/security/SessionManager;->recordLoginFailure(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    nop

    .line 110
    nop

    .line 111
    move-object/from16 v1, v18

    goto/16 :goto_5

    .line 113
    :cond_4
    invoke-static {}, Lcom/mifiservice/security/Recovery;->generate()Ljava/lang/String;

    move-result-object v1

    .line 114
    if-nez v1, :cond_5

    .line 115
    nop

    .line 116
    move-object v4, v8

    move-object/from16 v1, v18

    goto/16 :goto_5

    .line 118
    :cond_5
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 119
    const-string v5, "recoveryCode"

    invoke-virtual {v4, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 120
    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 122
    goto/16 :goto_3

    .line 92
    :pswitch_3
    invoke-static {v1}, Lcom/mifiservice/security/AuthApi;->recover(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v4

    .line 93
    if-eqz v4, :cond_9

    .line 94
    nop

    .line 95
    move-object/from16 v1, v18

    goto/16 :goto_5

    .line 86
    :pswitch_4
    invoke-virtual {v1, v12}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v1}, Lcom/mifiservice/security/Prefs;->merge(Lorg/json/JSONObject;)Z

    move-result v1

    if-nez v1, :cond_9

    .line 87
    nop

    .line 88
    move-object v4, v8

    move-object/from16 v1, v18

    goto/16 :goto_5

    .line 79
    :pswitch_5
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 80
    invoke-static {}, Lcom/mifiservice/security/Prefs;->get()Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v1, v12, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 81
    const-string v4, "recoveryConfigured"

    invoke-static {}, Lcom/mifiservice/security/Recovery;->exists()Z

    move-result v5

    if-eqz v5, :cond_6

    move-object v5, v3

    goto :goto_0

    :cond_6
    move-object/from16 v5, v18

    :goto_0
    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 82
    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 83
    goto/16 :goto_3

    .line 73
    :pswitch_6
    invoke-virtual {v1, v13, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v4, p4

    invoke-static {v1, v4}, Lcom/mifiservice/security/SessionManager;->revoke(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_9

    .line 74
    nop

    .line 75
    move-object v4, v7

    move-object/from16 v1, v18

    goto/16 :goto_5

    .line 59
    :pswitch_7
    move-object/from16 v4, p4

    invoke-static {v4}, Lcom/mifiservice/security/SessionManager;->list(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 60
    const/4 v4, 0x0

    :goto_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_7

    .line 61
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/String;

    .line 62
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 63
    aget-object v8, v5, v15

    invoke-virtual {v6, v13, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 64
    const-string v8, "address"

    aget-object v9, v5, v17

    invoke-virtual {v6, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 65
    const-string v8, "ageSeconds"

    aget-object v9, v5, v16

    invoke-virtual {v6, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 66
    const-string v8, "idleSeconds"

    const/4 v9, 0x3

    aget-object v9, v5, v9

    invoke-virtual {v6, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 67
    const-string v8, "current"

    const/4 v9, 0x4

    aget-object v5, v5, v9

    invoke-virtual {v6, v8, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 68
    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 60
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 70
    :cond_7
    goto :goto_3

    .line 56
    :pswitch_8
    invoke-static/range {p1 .. p2}, Lcom/mifiservice/security/Guard;->logout(Ljavax/servlet/http/HttpServletRequest;Ljavax/servlet/http/HttpServletResponse;)V

    .line 57
    goto :goto_3

    .line 48
    :pswitch_9
    move-object/from16 v4, p4

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 49
    const-string v5, "sessionId"

    invoke-static {v4}, Lcom/mifiservice/security/SessionManager;->publicId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 50
    const-string v5, "needsPasswordChange"

    .line 51
    invoke-static {v4}, Lcom/mifiservice/security/SessionManager;->needsPasswordChange(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8

    move-object v4, v3

    goto :goto_2

    :cond_8
    move-object/from16 v4, v18

    .line 50
    :goto_2
    invoke-virtual {v1, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "role"

    invoke-static/range {p4 .. p4}, Lcom/mifiservice/security/SessionManager;->role(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 52
    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 53
    nop

    .line 161
    :cond_9
    :goto_3
    move-object v1, v3

    move-object v4, v14

    goto :goto_5

    .line 158
    :goto_4
    const-string v4, "FORBIDDEN"

    move-object/from16 v1, v18

    .line 161
    :goto_5
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 162
    const-string v6, "flag"

    invoke-virtual {v5, v6, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 163
    const-string v6, "error_info"

    invoke-virtual {v5, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 164
    const-string v6, "results"

    invoke-virtual {v5, v6, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 165
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    const/16 v1, 0xc8

    goto :goto_6

    :cond_a
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    const/16 v1, 0x194

    goto :goto_6

    :cond_b
    const/16 v1, 0x190

    :goto_6
    invoke-interface {v0, v1}, Ljavax/servlet/http/HttpServletResponse;->setStatus(I)V

    .line 166
    const-string v1, "text/json"

    invoke-interface {v0, v1}, Ljavax/servlet/http/HttpServletResponse;->setContentType(Ljava/lang/String;)V

    .line 167
    invoke-interface {v0}, Ljavax/servlet/http/HttpServletResponse;->getWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 168
    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_7

    .line 171
    :catch_0
    move-exception v0

    goto :goto_8

    .line 169
    :catch_1
    move-exception v0

    .line 173
    :goto_7
    nop

    .line 174
    :goto_8
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x424
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_a
        :pswitch_b
        :pswitch_c
        :pswitch_d
        :pswitch_e
        :pswitch_f
        :pswitch_10
        :pswitch_11
        :pswitch_12
        :pswitch_13
        :pswitch_14
    .end packed-switch
.end method

.method public static owns(I)Z
    .locals 1

    .line 30
    const/16 v0, 0x424

    if-lt p0, v0, :cond_0

    const/16 v0, 0x438

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static recover(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 4

    .line 178
    invoke-static {}, Lcom/mifiservice/config/MifiConfiguration;->getInstance()Lcom/mifiservice/config/MifiConfiguration;

    move-result-object v0

    .line 179
    if-nez v0, :cond_0

    .line 180
    const-string p0, "STORAGE"

    return-object p0

    .line 182
    :cond_0
    const-string v1, "newpwd"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 183
    iget-object v3, v0, Lcom/mifiservice/config/MifiConfiguration;->loginPassword:Ljava/lang/String;

    invoke-static {v1, v3}, Lcom/mifiservice/security/PasswordPolicy;->check(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 184
    if-eqz v3, :cond_1

    .line 185
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "INVALID_INPUT:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 187
    :cond_1
    const-string v3, "code"

    invoke-virtual {p0, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/mifiservice/security/Recovery;->verifyAndConsume(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2

    .line 188
    const-string p0, "RECOVERY_FAILED"

    return-object p0

    .line 190
    :cond_2
    iput-object v1, v0, Lcom/mifiservice/config/MifiConfiguration;->loginPassword:Ljava/lang/String;

    .line 191
    invoke-virtual {v0}, Lcom/mifiservice/config/MifiConfiguration;->saveToFile()V

    .line 192
    invoke-static {}, Lcom/mifiservice/security/SessionManager;->destroyAll()V

    .line 193
    invoke-static {}, Lcom/mifiservice/security/RememberMe;->wipeAll()V

    .line 194
    const/4 p0, 0x0

    return-object p0
.end method

.method static writeStatus(Ljavax/servlet/http/HttpServletResponse;ILjava/lang/String;)V
    .locals 2

    .line 205
    :try_start_0
    invoke-interface {p0, p1}, Ljavax/servlet/http/HttpServletResponse;->setStatus(I)V

    .line 206
    const-string p1, "text/json"

    invoke-interface {p0, p1}, Ljavax/servlet/http/HttpServletResponse;->setContentType(Ljava/lang/String;)V

    .line 207
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 208
    const-string v0, "flag"

    const-string v1, "0"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 209
    const-string v0, "error_info"

    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 210
    const-string p2, "results"

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 211
    invoke-interface {p0}, Ljavax/servlet/http/HttpServletResponse;->getWriter()Ljava/io/PrintWriter;

    move-result-object p0

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 214
    goto :goto_0

    .line 212
    :catch_0
    move-exception p0

    .line 215
    :goto_0
    return-void
.end method
