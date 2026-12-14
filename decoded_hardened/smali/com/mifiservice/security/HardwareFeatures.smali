.class public final Lcom/mifiservice/security/HardwareFeatures;
.super Ljava/lang/Object;
.source "HardwareFeatures.java"


# static fields
.field private static final BANDS:[Ljava/lang/String;

.field private static final RECOVER_TEMP_C:I = 0x37

.field private static final THROTTLE_FREQ_KHZ:I = 0x82355

.field private static final THROTTLE_TEMP_C:I = 0x3c

.field private static volatile autoChannelDone:Z

.field private static volatile consecutiveDataFails:I

.field private static volatile lastThermalCheckMs:J

.field private static volatile lastWatchdogCheckMs:J

.field private static volatile pendingApBonding:I

.field private static volatile pendingApChannel:I

.field private static volatile wcnssTuned:Z


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 20
    const-string v0, "auto"

    const-string v1, "B1"

    const-string v2, "B3"

    const-string v3, "B5"

    const-string v4, "B8"

    const-string v5, "B40"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mifiservice/security/HardwareFeatures;->BANDS:[Ljava/lang/String;

    .line 24
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/mifiservice/security/HardwareFeatures;->lastThermalCheckMs:J

    .line 25
    sput-wide v0, Lcom/mifiservice/security/HardwareFeatures;->lastWatchdogCheckMs:J

    .line 26
    const/4 v0, 0x0

    sput v0, Lcom/mifiservice/security/HardwareFeatures;->consecutiveDataFails:I

    .line 27
    sput-boolean v0, Lcom/mifiservice/security/HardwareFeatures;->wcnssTuned:Z

    .line 28
    sput-boolean v0, Lcom/mifiservice/security/HardwareFeatures;->autoChannelDone:Z

    .line 29
    const/4 v0, -0x1

    sput v0, Lcom/mifiservice/security/HardwareFeatures;->pendingApChannel:I

    .line 30
    sput v0, Lcom/mifiservice/security/HardwareFeatures;->pendingApBonding:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    return-void
.end method

.method private static applyCpuGovernor(Ljava/lang/String;)V
    .locals 3

    .line 1067
    const-string v0, "ondemand"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "interactive"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "powersave"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1068
    return-void

    .line 1070
    :cond_0
    nop

    .line 1071
    const-string v0, "/sys/devices/system/cpu/cpu0/cpufreq/scaling_governor"

    invoke-static {v0, p0}, Lcom/mifiservice/security/HardwareFeatures;->writeSysfsDirect(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1072
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "echo "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " > "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/mifiservice/security/HardwareFeatures;->runRootCmd(Ljava/lang/String;)V

    .line 1074
    :cond_1
    return-void
.end method

.method private static applyCpuMaxFreqKhz(I)V
    .locals 3

    .line 1057
    const v0, 0x30d40

    if-ge p0, v0, :cond_0

    const p0, 0x30d40

    .line 1058
    :cond_0
    const v0, 0x122a00

    if-le p0, v0, :cond_1

    const p0, 0x122a00

    .line 1059
    :cond_1
    nop

    .line 1060
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    .line 1061
    const-string v0, "/sys/devices/system/cpu/cpu0/cpufreq/scaling_max_freq"

    invoke-static {v0, p0}, Lcom/mifiservice/security/HardwareFeatures;->writeSysfsDirect(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 1062
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "echo "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " > "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/mifiservice/security/HardwareFeatures;->runRootCmd(Ljava/lang/String;)V

    .line 1064
    :cond_2
    return-void
.end method

.method private static applyHostapdChannel(Ljava/lang/String;)V
    .locals 4

    .line 914
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/misc/wifi/hostapd.conf"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 915
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 916
    const-string v1, "channel="

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, v2, p0}, Lcom/mifiservice/security/HardwareFeatures;->replaceConfigLines(Ljava/io/File;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 920
    :cond_0
    const-string p0, "ndc softap stopap; sleep 1; ndc softap startap"

    invoke-static {p0}, Lcom/mifiservice/security/HardwareFeatures;->runRootCmd(Ljava/lang/String;)V

    .line 921
    return-void
.end method

.method private static applyHostapdChannelAndHt(II)V
    .locals 5

    .line 776
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/misc/wifi/hostapd.conf"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 777
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    .line 780
    :cond_0
    nop

    .line 781
    const/4 v1, 0x1

    if-ne p1, v1, :cond_2

    .line 782
    const/4 p1, 0x7

    if-lt p0, p1, :cond_1

    const-string p1, "[HT40-]"

    goto :goto_0

    :cond_1
    const-string p1, "[HT40+]"

    .line 783
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "[SHORT-GI-20][SHORT-GI-40][DSSS_CCK-40][LSIG-TXOP-PROT]"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 781
    :cond_2
    const-string p1, "[SHORT-GI-20][GF][DSSS_CCK-40][LSIG-TXOP-PROT]"

    .line 785
    :goto_1
    const-string v1, "channel="

    const-string v2, "ht_capab="

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, v3, p0}, Lcom/mifiservice/security/HardwareFeatures;->replaceConfigLines(Ljava/io/File;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 788
    return-void

    .line 778
    :cond_3
    :goto_2
    return-void
.end method

.method private static applyLedNightMode(Z)V
    .locals 5

    .line 626
    new-instance v0, Ljava/io/File;

    const-string v1, "/sys/class/leds"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 627
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 628
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 629
    if-nez v0, :cond_1

    return-void

    .line 630
    :cond_1
    if-eqz p0, :cond_2

    const-string p0, "0\n"

    goto :goto_0

    :cond_2
    const-string p0, "255\n"

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    .line 631
    const/4 v1, 0x0

    :goto_1
    array-length v2, v0

    if-ge v1, v2, :cond_5

    .line 632
    new-instance v2, Ljava/io/File;

    aget-object v3, v0, v1

    const-string v4, "brightness"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 633
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {v2}, Ljava/io/File;->canWrite()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 634
    nop

    .line 636
    const/4 v3, 0x0

    :try_start_0
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 637
    :try_start_1
    invoke-virtual {v4, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 640
    :try_start_2
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_5

    :catch_0
    move-exception v2

    goto :goto_5

    :catchall_0
    move-exception p0

    move-object v3, v4

    goto :goto_2

    .line 638
    :catch_1
    move-exception v2

    move-object v3, v4

    goto :goto_4

    .line 640
    :catchall_1
    move-exception p0

    :goto_2
    if-eqz v3, :cond_3

    :try_start_3
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_3

    :catch_2
    move-exception v0

    .line 641
    :cond_3
    :goto_3
    throw p0

    .line 638
    :catch_3
    move-exception v2

    .line 640
    :goto_4
    if-eqz v3, :cond_4

    :try_start_4
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 631
    :cond_4
    :goto_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 644
    :cond_5
    return-void
.end method

.method private static applyLiveTelephonySignals(Lorg/json/JSONObject;)V
    .locals 9

    .line 978
    :try_start_0
    const-string v0, "dumpsys telephony.registry"

    invoke-static {v0}, Lcom/mifiservice/security/HardwareFeatures;->runRootCmdOut(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 979
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 982
    :cond_0
    const-string v1, "mSignalStrength=SignalStrength:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 983
    if-ltz v1, :cond_4

    .line 984
    const/16 v2, 0xa

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    .line 985
    if-le v3, v1, :cond_1

    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 986
    const-string v1, "\\s+"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 987
    array-length v1, v0

    const/16 v3, 0xc

    if-lt v1, v3, :cond_4

    .line 988
    const/16 v1, 0x9

    aget-object v1, v0, v1

    const v3, 0x7fffffff

    invoke-static {v1, v3}, Lcom/mifiservice/security/HardwareFeatures;->parseIntSafe(Ljava/lang/String;I)I

    move-result v1

    .line 989
    aget-object v2, v0, v2

    invoke-static {v2, v3}, Lcom/mifiservice/security/HardwareFeatures;->parseIntSafe(Ljava/lang/String;I)I

    move-result v2

    .line 990
    const/16 v4, 0xb

    aget-object v0, v0, v4

    invoke-static {v0, v3}, Lcom/mifiservice/security/HardwareFeatures;->parseIntSafe(Ljava/lang/String;I)I

    move-result v0

    .line 991
    const/16 v3, -0xc8

    if-le v1, v3, :cond_2

    if-gez v1, :cond_2

    .line 992
    const-string v4, "rsrp"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " dBm"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 994
    :cond_2
    const/16 v1, -0x32

    const-string v4, " dB"

    if-le v2, v1, :cond_3

    if-gtz v2, :cond_3

    .line 995
    :try_start_1
    const-string v1, "rsrq"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 997
    :cond_3
    if-lt v0, v3, :cond_4

    const/16 v1, 0x12c

    if-gt v0, v1, :cond_4

    .line 998
    const-string v1, "sinr"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    int-to-double v5, v0

    const-wide/high16 v7, 0x4024000000000000L    # 10.0

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v5, v7

    :try_start_2
    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1003
    :cond_4
    goto :goto_2

    .line 980
    :cond_5
    :goto_1
    return-void

    .line 1002
    :catchall_0
    move-exception p0

    .line 1004
    :goto_2
    return-void
.end method

.method private static applyWcnssBonding(I)V
    .locals 7

    .line 756
    const-string v0, "/data/misc/wifi/WCNSS_qcom_cfg.ini"

    const-string v1, "/system/etc/wifi/WCNSS_qcom_cfg.ini"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 760
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "gChannelBondingMode24GHz="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 761
    const/4 v1, 0x0

    :goto_0
    const/4 v3, 0x2

    if-ge v1, v3, :cond_3

    .line 762
    new-instance v3, Ljava/io/File;

    aget-object v4, v0, v1

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 763
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v3}, Ljava/io/File;->canRead()Z

    move-result v4

    if-nez v4, :cond_0

    .line 764
    goto :goto_1

    .line 766
    :cond_0
    invoke-static {v3, v2}, Lcom/mifiservice/security/HardwareFeatures;->readMatchingLine(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 767
    if-eqz v4, :cond_1

    .line 768
    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v4

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lcom/mifiservice/security/HardwareFeatures;->replaceConfigLines(Ljava/io/File;[Ljava/lang/String;[Ljava/lang/String;)V

    goto :goto_1

    .line 770
    :cond_1
    const-string v4, "END"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\n\nEND"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lcom/mifiservice/security/HardwareFeatures;->replaceConfigLines(Ljava/io/File;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 761
    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 773
    :cond_3
    return-void
.end method

.method private static applyWifiSta(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 7

    .line 549
    const-string v0, "\""

    const/4 v1, 0x0

    :try_start_0
    invoke-static {}, Lcom/mifiservice/security/HardwareFeatures;->getWifiManager()Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 550
    if-nez v2, :cond_0

    return v1

    .line 551
    :cond_0
    const-string v3, "setWifiEnabled"

    const/4 v4, 0x1

    if-nez p0, :cond_1

    .line 552
    :try_start_1
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    new-array p1, v4, [Ljava/lang/Class;

    sget-object p2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object p2, p1, v1

    invoke-virtual {p0, v3, p1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-array p1, v4, [Ljava/lang/Object;

    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object p2, p1, v1

    invoke-virtual {p0, v2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 553
    invoke-static {v4}, Lcom/mifiservice/security/HardwareFeatures;->setApEnabledSafe(Z)V

    .line 554
    return v4

    .line 556
    :cond_1
    if-eqz p1, :cond_6

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_2

    goto/16 :goto_1

    .line 557
    :cond_2
    invoke-static {v1}, Lcom/mifiservice/security/HardwareFeatures;->setApEnabledSafe(Z)V

    .line 558
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    new-array v5, v4, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v1

    invoke-virtual {p0, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-array v3, v4, [Ljava/lang/Object;

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v5, v3, v1

    invoke-virtual {p0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 559
    new-instance p0, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {p0}, Landroid/net/wifi/WifiConfiguration;-><init>()V

    .line 560
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 561
    const-string p1, "OPEN"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 562
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string p2, "allowedKeyManagement"

    invoke-virtual {p1, p2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/BitSet;

    .line 563
    if-eqz p1, :cond_3

    invoke-virtual {p1, v1}, Ljava/util/BitSet;->set(I)V

    .line 564
    :cond_3
    goto :goto_0

    .line 565
    :cond_4
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    .line 567
    :goto_0
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string p2, "addNetwork"

    new-array p3, v4, [Ljava/lang/Class;

    const-class v0, Landroid/net/wifi/WifiConfiguration;

    aput-object v0, p3, v1

    invoke-virtual {p1, p2, p3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array p2, v4, [Ljava/lang/Object;

    aput-object p0, p2, v1

    .line 568
    invoke-virtual {p1, v2, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    .line 569
    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ltz p1, :cond_5

    .line 570
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string p2, "enableNetwork"

    const/4 p3, 0x2

    new-array v0, p3, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v3, v0, v1

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v3, v0, v4

    invoke-virtual {p1, p2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array p2, p3, [Ljava/lang/Object;

    aput-object p0, p2, v1

    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object p0, p2, v4

    .line 571
    invoke-virtual {p1, v2, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 572
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "saveConfiguration"

    new-array p2, v1, [Ljava/lang/Class;

    invoke-virtual {p0, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-array p1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 573
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "reconnect"

    new-array p2, v1, [Ljava/lang/Class;

    invoke-virtual {p0, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-array p1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 574
    return v4

    .line 577
    :cond_5
    goto :goto_2

    .line 556
    :cond_6
    :goto_1
    return v1

    .line 576
    :catchall_0
    move-exception p0

    .line 578
    :goto_2
    return v1
.end method

.method private static asBool(Lorg/json/JSONObject;Ljava/lang/String;Z)Z
    .locals 2

    .line 36
    if-eqz p0, :cond_8

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 37
    :cond_0
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 38
    instance-of p1, p0, Ljava/lang/Boolean;

    if-eqz p1, :cond_1

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    .line 39
    :cond_1
    instance-of p1, p0, Ljava/lang/Number;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_3

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0

    .line 40
    :cond_3
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_7

    .line 41
    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 42
    const-string p1, "true"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    const-string p1, "1"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_1

    .line 43
    :cond_4
    const-string p1, "false"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    const-string p1, "0"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    :cond_5
    return v1

    .line 42
    :cond_6
    :goto_1
    return v0

    .line 45
    :cond_7
    return p2

    .line 36
    :cond_8
    :goto_2
    return p2
.end method

.method private static copyFileSimple(Ljava/io/File;Ljava/io/File;)V
    .locals 4

    .line 924
    nop

    .line 925
    nop

    .line 927
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, p0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_6
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 928
    :try_start_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 930
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 931
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 933
    :cond_0
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 934
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 937
    :try_start_3
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 938
    :goto_1
    :try_start_4
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_9

    :catch_1
    move-exception p0

    goto :goto_9

    .line 937
    :catchall_0
    move-exception p0

    goto :goto_2

    .line 935
    :catch_2
    move-exception p0

    goto :goto_3

    .line 937
    :catchall_1
    move-exception p0

    move-object v2, v0

    :goto_2
    move-object v0, v1

    goto :goto_4

    .line 935
    :catch_3
    move-exception p0

    move-object v2, v0

    :goto_3
    move-object v0, v1

    goto :goto_7

    .line 937
    :catchall_2
    move-exception p0

    move-object v2, v0

    :goto_4
    if-eqz v0, :cond_1

    :try_start_5
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_4

    goto :goto_5

    :catch_4
    move-exception p1

    .line 938
    :cond_1
    :goto_5
    if-eqz v2, :cond_2

    :try_start_6
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_5

    goto :goto_6

    :catch_5
    move-exception p1

    .line 939
    :cond_2
    :goto_6
    throw p0

    .line 935
    :catch_6
    move-exception p0

    move-object v2, v0

    .line 937
    :goto_7
    if-eqz v0, :cond_3

    :try_start_7
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_7

    goto :goto_8

    :catch_7
    move-exception p0

    .line 938
    :cond_3
    :goto_8
    if-eqz v2, :cond_4

    :try_start_8
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1

    .line 940
    :cond_4
    :goto_9
    return-void
.end method

.method public static enforceBackgroundTasks()V
    .locals 0

    .line 647
    invoke-static {}, Lcom/mifiservice/security/HardwareFeatures;->ensureWcnssStabilityTuning()V

    .line 648
    invoke-static {}, Lcom/mifiservice/security/HardwareFeatures;->ensurePendingAutoChannelApplied()V

    .line 649
    invoke-static {}, Lcom/mifiservice/security/HardwareFeatures;->enforceThermalLimit()V

    .line 650
    invoke-static {}, Lcom/mifiservice/security/HardwareFeatures;->enforceWatchdog()V

    .line 651
    return-void
.end method

.method public static enforceThermalLimit()V
    .locals 7

    .line 808
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 809
    sget-wide v2, Lcom/mifiservice/security/HardwareFeatures;->lastThermalCheckMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x2710

    cmp-long v6, v2, v4

    if-gez v6, :cond_0

    .line 810
    return-void

    .line 812
    :cond_0
    sput-wide v0, Lcom/mifiservice/security/HardwareFeatures;->lastThermalCheckMs:J

    .line 814
    const/4 v0, 0x0

    :try_start_0
    invoke-static {v0}, Lcom/mifiservice/security/HardwareFeatures;->handleControl(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 816
    goto :goto_0

    .line 815
    :catchall_0
    move-exception v0

    .line 817
    :goto_0
    return-void
.end method

.method public static enforceWatchdog()V
    .locals 8

    .line 820
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 821
    nop

    .line 823
    const-wide/32 v2, 0x1d4c0

    :try_start_0
    const-class v4, Lcom/mifiservice/security/AuthStore;

    monitor-enter v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 824
    :try_start_1
    invoke-static {}, Lcom/mifiservice/security/AuthStore;->read()Lorg/json/JSONObject;

    move-result-object v5

    .line 825
    const-string v6, "watchdog"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 826
    if-eqz v5, :cond_3

    .line 827
    const-string v6, "enabled"

    const/4 v7, 0x1

    invoke-static {v5, v6, v7}, Lcom/mifiservice/security/HardwareFeatures;->asBool(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result v6

    if-nez v6, :cond_0

    .line 828
    monitor-exit v4

    return-void

    .line 830
    :cond_0
    const-string v6, "intervalSec"

    const/16 v7, 0x78

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    .line 831
    const/16 v3, 0x1e

    if-ge v2, v3, :cond_1

    const/16 v2, 0x1e

    .line 832
    :cond_1
    const/16 v3, 0x258

    if-le v2, v3, :cond_2

    const/16 v2, 0x258

    .line 833
    :cond_2
    int-to-long v2, v2

    const-wide/16 v5, 0x3e8

    mul-long v2, v2, v5

    .line 835
    :cond_3
    monitor-exit v4

    .line 837
    goto :goto_0

    .line 835
    :catchall_0
    move-exception v5

    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 836
    :catchall_1
    move-exception v4

    .line 838
    :goto_0
    sget-wide v4, Lcom/mifiservice/security/HardwareFeatures;->lastWatchdogCheckMs:J

    sub-long v4, v0, v4

    cmp-long v6, v4, v2

    if-gez v6, :cond_4

    .line 839
    return-void

    .line 841
    :cond_4
    sput-wide v0, Lcom/mifiservice/security/HardwareFeatures;->lastWatchdogCheckMs:J

    .line 843
    :try_start_3
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 844
    const-string v1, "action"

    const-string v2, "probe"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 845
    invoke-static {v0}, Lcom/mifiservice/security/HardwareFeatures;->handleWatchdog(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 847
    goto :goto_1

    .line 846
    :catchall_2
    move-exception v0

    .line 848
    :goto_1
    return-void
.end method

.method private static ensureBridgeAndApHealth()V
    .locals 2

    .line 888
    const-string v0, "/sys/class/net/br0/operstate"

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/mifiservice/security/HardwareFeatures;->readFirstLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 889
    const-string v1, "down"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 890
    const-string v0, "ifconfig br0 up"

    invoke-static {v0}, Lcom/mifiservice/security/HardwareFeatures;->runRootCmd(Ljava/lang/String;)V

    .line 892
    :cond_0
    return-void
.end method

.method private static ensurePendingAutoChannelApplied()V
    .locals 4

    .line 736
    sget v0, Lcom/mifiservice/security/HardwareFeatures;->pendingApChannel:I

    if-gtz v0, :cond_0

    .line 737
    return-void

    .line 739
    :cond_0
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/misc/wifi/hostapd.conf"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 740
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    .line 743
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "channel="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v3, Lcom/mifiservice/security/HardwareFeatures;->pendingApChannel:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 744
    invoke-static {v0, v2}, Lcom/mifiservice/security/HardwareFeatures;->readMatchingLine(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 745
    if-nez v0, :cond_2

    .line 746
    return-void

    .line 748
    :cond_2
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 749
    sget v0, Lcom/mifiservice/security/HardwareFeatures;->pendingApChannel:I

    sget v1, Lcom/mifiservice/security/HardwareFeatures;->pendingApBonding:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_3

    goto :goto_0

    :cond_3
    const/4 v2, 0x0

    :goto_0
    invoke-static {v0, v2}, Lcom/mifiservice/security/HardwareFeatures;->applyHostapdChannelAndHt(II)V

    .line 750
    const-string v0, "ndc softap stopap; sleep 1; ndc softap startap"

    invoke-static {v0}, Lcom/mifiservice/security/HardwareFeatures;->runRootCmd(Ljava/lang/String;)V

    .line 752
    :cond_4
    const/4 v0, -0x1

    sput v0, Lcom/mifiservice/security/HardwareFeatures;->pendingApChannel:I

    .line 753
    return-void

    .line 741
    :cond_5
    :goto_1
    return-void
.end method

.method private static ensureWcnssStabilityTuning()V
    .locals 5

    .line 895
    sget-boolean v0, Lcom/mifiservice/security/HardwareFeatures;->wcnssTuned:Z

    if-eqz v0, :cond_0

    .line 896
    return-void

    .line 898
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mifiservice/security/HardwareFeatures;->wcnssTuned:Z

    .line 899
    nop

    .line 900
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/misc/wifi/WCNSS_qcom_cfg.ini"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 901
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 904
    :cond_1
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ".bak"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 905
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_2

    .line 906
    invoke-static {v0, v2}, Lcom/mifiservice/security/HardwareFeatures;->copyFileSimple(Ljava/io/File;Ljava/io/File;)V

    .line 908
    :cond_2
    const-string v1, "gEnableBmps=1"

    const-string v2, "gEnableIdleScan=1"

    const-string v3, "gEnableImps=1"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "gEnableBmps=0"

    const-string v3, "gEnableIdleScan=0"

    const-string v4, "gEnableImps=0"

    filled-new-array {v4, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/mifiservice/security/HardwareFeatures;->replaceConfigLines(Ljava/io/File;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 911
    return-void

    .line 902
    :cond_3
    :goto_0
    return-void
.end method

.method private static getWifiManager()Ljava/lang/Object;
    .locals 4

    .line 493
    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lcom/mifiservice/device/WifiApController;->getInstance()Lcom/mifiservice/device/WifiApController;

    move-result-object v1

    .line 494
    if-nez v1, :cond_0

    return-object v0

    .line 495
    :cond_0
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "mWifiManager"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 496
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 497
    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 498
    :catchall_0
    move-exception v1

    .line 499
    return-object v0
.end method

.method public static handleControl(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 81
    const-class v0, Lcom/mifiservice/security/AuthStore;

    monitor-enter v0

    .line 82
    :try_start_0
    invoke-static {}, Lcom/mifiservice/security/AuthStore;->read()Lorg/json/JSONObject;

    move-result-object v1

    .line 83
    const-string v2, "hardware"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 84
    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v2, :cond_0

    .line 85
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 86
    const-string v5, "txPower"

    const-string v6, "high"

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 87
    const-string v5, "ledNightMode"

    invoke-virtual {v2, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 88
    const-string v5, "adbEnabled"

    invoke-virtual {v2, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 89
    const-string v5, "thermalAutoThrottle"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 91
    :cond_0
    nop

    .line 92
    if-eqz p0, :cond_7

    .line 93
    const-string v5, "txPower"

    invoke-virtual {p0, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 94
    const-string v5, "txPower"

    const-string v6, "high"

    invoke-virtual {p0, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 95
    const-string v6, "low"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    const-string v6, "medium"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    const-string v6, "high"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 96
    :cond_1
    const-string v6, "txPower"

    invoke-virtual {v2, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 97
    const-string v5, "prevTxPower"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 98
    const/4 v5, 0x1

    goto :goto_0

    .line 101
    :cond_2
    const/4 v5, 0x0

    :goto_0
    const-string v6, "ledNightMode"

    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 102
    const-string v5, "ledNightMode"

    invoke-static {p0, v5, v3}, Lcom/mifiservice/security/HardwareFeatures;->asBool(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result v5

    .line 103
    const-string v6, "ledNightMode"

    invoke-virtual {v2, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 104
    invoke-static {v5}, Lcom/mifiservice/security/HardwareFeatures;->applyLedNightMode(Z)V

    .line 105
    const/4 v5, 0x1

    .line 107
    :cond_3
    const-string v6, "adbEnabled"

    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 108
    const-string v5, "adbEnabled"

    const-string v6, "adbEnabled"

    invoke-static {p0, v6, v3}, Lcom/mifiservice/security/HardwareFeatures;->asBool(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result v6

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 109
    const/4 v5, 0x1

    .line 111
    :cond_4
    const-string v6, "thermalAutoThrottle"

    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 112
    const-string v5, "thermalAutoThrottle"

    const-string v6, "thermalAutoThrottle"

    invoke-static {p0, v6, v4}, Lcom/mifiservice/security/HardwareFeatures;->asBool(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result v6

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 113
    const/4 v5, 0x1

    .line 115
    :cond_5
    const-string v6, "wifiChannel"

    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 116
    const-string v6, "wifiChannel"

    const-string v7, "6"

    invoke-virtual {p0, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 117
    const-string v6, "1"

    invoke-virtual {v6, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    const-string v6, "6"

    invoke-virtual {v6, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    const-string v6, "11"

    invoke-virtual {v6, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    const-string v6, "0"

    invoke-virtual {v6, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 118
    :cond_6
    const-string v5, "wifiChannel"

    invoke-virtual {v2, v5, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 119
    invoke-static {p0}, Lcom/mifiservice/security/HardwareFeatures;->applyHostapdChannel(Ljava/lang/String;)V

    .line 120
    const/4 v5, 0x1

    goto :goto_1

    .line 92
    :cond_7
    const/4 v5, 0x0

    .line 124
    :cond_8
    :goto_1
    const-string p0, "throttled"

    invoke-static {v2, p0, v3}, Lcom/mifiservice/security/HardwareFeatures;->asBool(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result p0

    .line 125
    const-string v6, "thermalAutoThrottle"

    invoke-static {v2, v6, v4}, Lcom/mifiservice/security/HardwareFeatures;->asBool(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result v6

    .line 126
    invoke-static {}, Lcom/mifiservice/security/HardwareFeatures;->readThermalSummary()[I

    move-result-object v7

    .line 127
    aget v7, v7, v4

    .line 128
    const/16 v8, 0x3c

    if-eqz v6, :cond_c

    if-lt v7, v8, :cond_c

    .line 129
    const-string p0, "prevTxPower"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_b

    .line 130
    const-string p0, "txPower"

    const-string v3, "high"

    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 131
    const-string v3, "prevTxPower"

    const-string v5, "low"

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_9

    const-string v5, "medium"

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a

    :cond_9
    const-string p0, "high"

    :cond_a
    invoke-virtual {v2, v3, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 133
    :cond_b
    const-string p0, "txPower"

    const-string v3, "low"

    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 134
    const-string p0, "throttled"

    invoke-virtual {v2, p0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 135
    const p0, 0x82355

    invoke-static {p0}, Lcom/mifiservice/security/HardwareFeatures;->applyCpuMaxFreqKhz(I)V

    .line 136
    const-string p0, "powersave"

    invoke-static {p0}, Lcom/mifiservice/security/HardwareFeatures;->applyCpuGovernor(Ljava/lang/String;)V

    .line 137
    goto/16 :goto_3

    .line 138
    :cond_c
    if-eqz v6, :cond_12

    const/16 v6, 0x37

    if-lt v7, v6, :cond_12

    if-ge v7, v8, :cond_12

    .line 139
    const-string v6, "prevTxPower"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_f

    .line 140
    const-string v6, "txPower"

    const-string v7, "high"

    invoke-virtual {v2, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 141
    const-string v7, "prevTxPower"

    const-string v8, "low"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_d

    const-string v8, "medium"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_e

    :cond_d
    const-string v6, "high"

    :cond_e
    invoke-virtual {v2, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 143
    :cond_f
    const-string v6, "medium"

    const-string v7, "txPower"

    const-string v8, ""

    invoke-virtual {v2, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_10

    .line 144
    const-string v5, "txPower"

    const-string v6, "medium"

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 145
    const/4 v5, 0x1

    .line 147
    :cond_10
    if-eqz p0, :cond_11

    .line 148
    const-string p0, "throttled"

    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 149
    invoke-static {v1}, Lcom/mifiservice/security/HardwareFeatures;->restoreConfiguredCpu(Lorg/json/JSONObject;)V

    .line 150
    goto :goto_3

    .line 147
    :cond_11
    move v4, v5

    goto :goto_3

    .line 153
    :cond_12
    const-string v6, "prevTxPower"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_13

    .line 154
    const-string v5, "prevTxPower"

    const-string v6, "high"

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 155
    const-string v6, "txPower"

    invoke-virtual {v2, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 156
    const-string v5, "prevTxPower"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 157
    nop

    .line 158
    const/4 v5, 0x1

    goto :goto_2

    :cond_13
    if-eqz p0, :cond_14

    .line 159
    const-string v5, "txPower"

    const-string v6, "high"

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 160
    const/4 v5, 0x1

    .line 162
    :cond_14
    :goto_2
    if-eqz p0, :cond_15

    .line 163
    const-string p0, "throttled"

    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 164
    invoke-static {v1}, Lcom/mifiservice/security/HardwareFeatures;->restoreConfiguredCpu(Lorg/json/JSONObject;)V

    .line 165
    goto :goto_3

    .line 162
    :cond_15
    move v4, v5

    .line 168
    :goto_3
    if-eqz v4, :cond_16

    .line 169
    const-string p0, "hardware"

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 170
    invoke-static {v1}, Lcom/mifiservice/security/AuthStore;->write(Lorg/json/JSONObject;)Z

    .line 172
    :cond_16
    new-instance p0, Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    monitor-exit v0

    return-object p0

    .line 173
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static handleCpuZram(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 320
    const-class v0, Lcom/mifiservice/security/AuthStore;

    monitor-enter v0

    .line 321
    :try_start_0
    invoke-static {}, Lcom/mifiservice/security/AuthStore;->read()Lorg/json/JSONObject;

    move-result-object v1

    .line 322
    const-string v2, "cpuZram"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 323
    const/16 v3, 0x80

    const/16 v4, 0x3e8

    if-nez v2, :cond_0

    .line 324
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 325
    const-string v5, "governor"

    const-string v6, "ondemand"

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 326
    const-string v5, "maxFreqMhz"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 327
    const-string v5, "zramLimitMB"

    invoke-virtual {v2, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 329
    :cond_0
    if-eqz p0, :cond_a

    const-string v5, "set"

    const-string v6, "action"

    const-string v7, ""

    invoke-virtual {p0, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a

    .line 330
    const-string v5, "governor"

    const-string v6, "ondemand"

    invoke-virtual {p0, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 331
    const-string v6, "ondemand"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    const-string v6, "interactive"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    const-string v6, "powersave"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 332
    :cond_1
    const-string v6, "governor"

    invoke-virtual {v2, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 334
    :cond_2
    const-string v5, "maxFreqMhz"

    invoke-virtual {p0, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 335
    const-string v5, "maxFreqMhz"

    invoke-virtual {p0, v5, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    .line 336
    const/16 v6, 0x190

    if-ge v5, v6, :cond_3

    const/16 v5, 0x190

    .line 337
    :cond_3
    const/16 v6, 0x4b0

    if-le v5, v6, :cond_4

    const/16 v5, 0x4b0

    .line 338
    :cond_4
    const-string v6, "maxFreqMhz"

    invoke-virtual {v2, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 340
    :cond_5
    const-string v5, "zramLimitMB"

    invoke-virtual {p0, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_8

    .line 341
    const-string v5, "zramLimitMB"

    invoke-virtual {p0, v5, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    .line 342
    if-gez p0, :cond_6

    const/4 p0, 0x0

    .line 343
    :cond_6
    const/16 v3, 0x100

    if-le p0, v3, :cond_7

    const/16 p0, 0x100

    .line 344
    :cond_7
    const-string v3, "zramLimitMB"

    invoke-virtual {v2, v3, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 346
    :cond_8
    const-string p0, "cpuZram"

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 347
    invoke-static {v1}, Lcom/mifiservice/security/AuthStore;->write(Lorg/json/JSONObject;)Z

    .line 348
    const-string p0, "hardware"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 349
    if-eqz p0, :cond_9

    const-string v1, "throttled"

    invoke-static {p0, v1, v6}, Lcom/mifiservice/security/HardwareFeatures;->asBool(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_a

    .line 350
    :cond_9
    const-string p0, "governor"

    const-string v1, "interactive"

    invoke-virtual {v2, p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/mifiservice/security/HardwareFeatures;->applyCpuGovernor(Ljava/lang/String;)V

    .line 351
    const-string p0, "maxFreqMhz"

    invoke-virtual {v2, p0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    mul-int/lit16 p0, p0, 0x3e8

    invoke-static {p0}, Lcom/mifiservice/security/HardwareFeatures;->applyCpuMaxFreqKhz(I)V

    .line 354
    :cond_a
    new-instance p0, Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 355
    const-string v1, "sysGovernor"

    const-string v3, "/sys/devices/system/cpu/cpu0/cpufreq/scaling_governor"

    const-string v4, "governor"

    const-string v5, "ondemand"

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/mifiservice/security/HardwareFeatures;->readFirstLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 356
    monitor-exit v0

    return-object p0

    .line 357
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static handleNtpSchedule(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 361
    const-class v0, Lcom/mifiservice/security/AuthStore;

    monitor-enter v0

    .line 362
    :try_start_0
    invoke-static {}, Lcom/mifiservice/security/AuthStore;->read()Lorg/json/JSONObject;

    move-result-object v1

    .line 363
    const-string v2, "ntpSchedule"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 364
    const/4 v3, 0x4

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v2, :cond_0

    .line 365
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 366
    const-string v6, "ntpEnabled"

    invoke-virtual {v2, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 367
    const-string v6, "ntpServer"

    const-string v7, "pool.ntp.org"

    invoke-virtual {v2, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 368
    const-string v6, "autoRebootEnabled"

    invoke-virtual {v2, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 369
    const-string v6, "rebootHour"

    invoke-virtual {v2, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 370
    const-string v6, "lastSyncEpoch"

    const-wide/16 v7, 0x0

    invoke-virtual {v2, v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 372
    :cond_0
    if-nez p0, :cond_1

    const-string v6, "get"

    goto :goto_0

    :cond_1
    const-string v6, "action"

    const-string v7, "get"

    invoke-virtual {p0, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 373
    :goto_0
    const-string v7, "set"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const-wide/16 v8, 0x3e8

    if-eqz v7, :cond_8

    .line 374
    const-string v6, "ntpEnabled"

    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    const-string v6, "ntpEnabled"

    const-string v7, "ntpEnabled"

    invoke-static {p0, v7, v4}, Lcom/mifiservice/security/HardwareFeatures;->asBool(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result v4

    invoke-virtual {v2, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 375
    :cond_2
    const-string v4, "ntpServer"

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 376
    const-string v4, "ntpServer"

    const-string v6, "pool.ntp.org"

    invoke-virtual {p0, v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 377
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_3

    const-string v6, "ntpServer"

    invoke-virtual {v2, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 379
    :cond_3
    const-string v4, "autoRebootEnabled"

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    const-string v4, "autoRebootEnabled"

    const-string v6, "autoRebootEnabled"

    invoke-static {p0, v6, v5}, Lcom/mifiservice/security/HardwareFeatures;->asBool(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result v6

    invoke-virtual {v2, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 380
    :cond_4
    const-string v4, "rebootHour"

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 381
    const-string v4, "rebootHour"

    invoke-virtual {p0, v4, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    .line 382
    if-gez p0, :cond_5

    goto :goto_1

    :cond_5
    move v5, p0

    .line 383
    :goto_1
    const/16 p0, 0x17

    if-le v5, p0, :cond_6

    const/16 v5, 0x17

    .line 384
    :cond_6
    const-string p0, "rebootHour"

    invoke-virtual {v2, p0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 386
    :cond_7
    const-string p0, "ntpSchedule"

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 387
    invoke-static {v1}, Lcom/mifiservice/security/AuthStore;->write(Lorg/json/JSONObject;)Z

    goto :goto_2

    .line 388
    :cond_8
    const-string p0, "sync"

    invoke-virtual {p0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    .line 389
    const-string p0, "lastSyncEpoch"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    div-long/2addr v3, v8

    invoke-virtual {v2, p0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 390
    const-string p0, "ntpSchedule"

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 391
    invoke-static {v1}, Lcom/mifiservice/security/AuthStore;->write(Lorg/json/JSONObject;)Z

    .line 393
    :cond_9
    :goto_2
    new-instance p0, Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 394
    const-string v1, "deviceEpoch"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    div-long/2addr v2, v8

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 395
    monitor-exit v0

    return-object p0

    .line 396
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static handleRepeater(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 252
    const-class v0, Lcom/mifiservice/security/AuthStore;

    monitor-enter v0

    .line 253
    :try_start_0
    invoke-static {}, Lcom/mifiservice/security/AuthStore;->read()Lorg/json/JSONObject;

    move-result-object v1

    .line 254
    const-string v2, "repeater"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 255
    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v2, :cond_0

    .line 256
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 257
    const-string v5, "enabled"

    invoke-virtual {v2, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 258
    const-string v5, "ssid"

    const-string v6, ""

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 259
    const-string v5, "security"

    const-string v6, "WPA2"

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 260
    const-string v5, "configured"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 261
    const-string v5, "apPausedBySta"

    invoke-virtual {v2, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 263
    :cond_0
    if-nez p0, :cond_1

    const-string v5, "get"

    goto :goto_0

    :cond_1
    const-string v5, "action"

    const-string v6, "get"

    invoke-virtual {p0, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 264
    :goto_0
    const-string v6, "scan"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 265
    new-instance p0, Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 266
    const-string v1, "scanResults"

    invoke-static {}, Lcom/mifiservice/security/HardwareFeatures;->scanWifiSta()Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 267
    monitor-exit v0

    return-object p0

    .line 269
    :cond_2
    nop

    .line 270
    const-string v6, "set"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    const-string v6, "connect"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 271
    :cond_3
    const-string v5, "enabled"

    invoke-static {p0, v5, v4}, Lcom/mifiservice/security/HardwareFeatures;->asBool(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result v5

    .line 272
    const-string v6, "ssid"

    const-string v7, ""

    invoke-virtual {p0, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 273
    const-string v7, "security"

    const-string v8, "WPA2"

    invoke-virtual {p0, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 274
    const-string v8, "pwd"

    const-string v9, ""

    invoke-virtual {p0, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 275
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_5

    const-string v8, "OPEN"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v8

    const/16 v9, 0x8

    if-lt v8, v9, :cond_5

    :cond_4
    goto :goto_1

    :cond_5
    const/4 v3, 0x0

    .line 276
    :goto_1
    const-string v4, "enabled"

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 277
    const-string v4, "ssid"

    invoke-virtual {v2, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 278
    const-string v4, "security"

    const-string v8, "OPEN"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    const-string v8, "OPEN"

    goto :goto_2

    :cond_6
    const-string v8, "WPA2"

    :goto_2
    invoke-virtual {v2, v4, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 279
    const-string v4, "configured"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 280
    const-string v3, "apPausedBySta"

    invoke-virtual {v2, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 281
    const-string v3, "repeater"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 282
    invoke-static {v1}, Lcom/mifiservice/security/AuthStore;->write(Lorg/json/JSONObject;)Z

    .line 283
    const-string v1, "OPEN"

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    const-string v1, "OPEN"

    goto :goto_3

    :cond_7
    const-string v1, "WPA2"

    :goto_3
    invoke-static {v5, v6, v1, p0}, Lcom/mifiservice/security/HardwareFeatures;->applyWifiSta(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    .line 285
    :cond_8
    new-instance p0, Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 286
    const-string v1, "wifiApplied"

    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 287
    monitor-exit v0

    return-object p0

    .line 288
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static handleSms(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 210
    const-class v0, Lcom/mifiservice/security/AuthStore;

    monitor-enter v0

    .line 211
    :try_start_0
    invoke-static {}, Lcom/mifiservice/security/AuthStore;->read()Lorg/json/JSONObject;

    move-result-object v1

    .line 212
    const-string v2, "smsInbox"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 213
    if-nez v2, :cond_0

    .line 214
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 216
    :cond_0
    if-nez p0, :cond_1

    const-string v3, "list"

    goto :goto_0

    :cond_1
    const-string v3, "action"

    const-string v4, "list"

    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 217
    :goto_0
    const-string v4, "delete"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_4

    .line 218
    const-string v3, "id"

    const-string v4, ""

    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 219
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 220
    nop

    :goto_1
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v5, v4, :cond_3

    .line 221
    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 222
    if-eqz v4, :cond_2

    const-string v6, "id"

    const-string v7, ""

    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 223
    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 220
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 226
    :cond_3
    nop

    .line 227
    const-string p0, "smsInbox"

    invoke-virtual {v1, p0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 228
    invoke-static {v1}, Lcom/mifiservice/security/AuthStore;->write(Lorg/json/JSONObject;)Z

    .line 229
    move-object v2, v3

    goto :goto_3

    :cond_4
    const-string v4, "seed"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 230
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 231
    const-string v4, "id"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 232
    const-string v4, "sender"

    const-string v6, "sender"

    const-string v7, "Operator"

    invoke-virtual {p0, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 233
    const-string v4, "body"

    const-string v6, "text"

    const-string v7, ""

    invoke-virtual {p0, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, v4, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 234
    const-string p0, "ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const-wide/16 v8, 0x3e8

    div-long/2addr v6, v8

    invoke-virtual {v3, p0, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 235
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    .line 236
    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 237
    nop

    :goto_2
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v5, v3, :cond_6

    const/16 v3, 0x13

    if-ge v5, v3, :cond_6

    .line 238
    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_5

    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 237
    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 240
    :cond_6
    nop

    .line 241
    const-string v2, "smsInbox"

    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 242
    invoke-static {v1}, Lcom/mifiservice/security/AuthStore;->write(Lorg/json/JSONObject;)Z

    move-object v2, p0

    .line 244
    :cond_7
    :goto_3
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 245
    const-string v1, "messages"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 246
    const-string v1, "count"

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 247
    monitor-exit v0

    return-object p0

    .line 248
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_5

    :goto_4
    throw p0

    :goto_5
    goto :goto_4
.end method

.method public static handleTelemetry(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 49
    const-class v0, Lcom/mifiservice/security/AuthStore;

    monitor-enter v0

    .line 50
    :try_start_0
    invoke-static {}, Lcom/mifiservice/security/AuthStore;->read()Lorg/json/JSONObject;

    move-result-object v1

    .line 51
    const-string v2, "telemetry"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 52
    if-nez v2, :cond_0

    .line 53
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 55
    :cond_0
    if-nez p0, :cond_1

    const-string v3, ""

    goto :goto_0

    :cond_1
    const-string v3, "action"

    const-string v4, ""

    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 56
    :goto_0
    const-string v4, "setBand"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 57
    const-string v3, "band"

    const-string v4, "auto"

    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 58
    invoke-static {p0}, Lcom/mifiservice/security/HardwareFeatures;->isAllowedBand(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 59
    const-string p0, "auto"

    .line 61
    :cond_2
    const-string v3, "band"

    invoke-virtual {v2, v3, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 62
    const-string p0, "telemetry"

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 63
    invoke-static {v1}, Lcom/mifiservice/security/AuthStore;->write(Lorg/json/JSONObject;)Z

    .line 65
    :cond_3
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 66
    const-string v1, "band"

    const-string v3, "band"

    const-string v4, "auto"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 67
    const-string v1, "iface"

    invoke-static {}, Lcom/mifiservice/security/HardwareFeatures;->readIfaceState()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 68
    invoke-static {}, Lcom/mifiservice/security/HardwareFeatures;->readThermalSummary()[I

    move-result-object v1

    .line 69
    const-string v3, "thermalZones"

    const/4 v4, 0x0

    aget v4, v1, v4

    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 70
    const-string v3, "maxTempC"

    const/4 v4, 0x1

    aget v1, v1, v4

    invoke-virtual {p0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 71
    const-string v1, "sinr"

    const-string v3, "sinr"

    const-string v4, "--"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 72
    const-string v1, "rsrp"

    const-string v3, "rsrp"

    const-string v4, "--"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 73
    const-string v1, "rsrq"

    const-string v3, "rsrq"

    const-string v4, "--"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 74
    const-string v1, "pci"

    const-string v3, "pci"

    const-string v4, "--"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 75
    invoke-static {p0}, Lcom/mifiservice/security/HardwareFeatures;->applyLiveTelephonySignals(Lorg/json/JSONObject;)V

    .line 76
    monitor-exit v0

    return-object p0

    .line 77
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static handleTtl(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 293
    const-class v0, Lcom/mifiservice/security/AuthStore;

    monitor-enter v0

    .line 294
    :try_start_0
    invoke-static {}, Lcom/mifiservice/security/AuthStore;->read()Lorg/json/JSONObject;

    move-result-object v1

    .line 295
    const-string v2, "ttl"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 296
    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 297
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 298
    const-string v4, "mode"

    const-string v5, "off"

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 299
    const-string v4, "ipv6Hl"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 301
    :cond_0
    if-eqz p0, :cond_4

    const-string v4, "set"

    const-string v5, "action"

    const-string v6, ""

    invoke-virtual {p0, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 302
    const-string v4, "mode"

    const-string v5, "off"

    invoke-virtual {p0, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 303
    const-string v5, "off"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, "64"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, "65"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, "66"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 304
    :cond_1
    const-string v5, "mode"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 306
    :cond_2
    const-string v4, "ipv6Hl"

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 307
    const-string v4, "ipv6Hl"

    const-string v5, "ipv6Hl"

    invoke-static {p0, v5, v3}, Lcom/mifiservice/security/HardwareFeatures;->asBool(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result p0

    invoke-virtual {v2, v4, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 309
    :cond_3
    const-string p0, "ttl"

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 310
    invoke-static {v1}, Lcom/mifiservice/security/AuthStore;->write(Lorg/json/JSONObject;)Z

    .line 312
    :cond_4
    const-string p0, "mode"

    const-string v1, "off"

    invoke-virtual {v2, p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 313
    new-instance v1, Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 314
    const-string v2, "rulePreview"

    const-string v3, "off"

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    const-string p0, ""

    goto :goto_0

    :cond_5
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "iptables -t mangle -I POSTROUTING 1 -j TTL --ttl-set "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 315
    monitor-exit v0

    return-object v1

    .line 316
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static handleUsbGadget(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 400
    const-class v0, Lcom/mifiservice/security/AuthStore;

    monitor-enter v0

    .line 401
    :try_start_0
    invoke-static {}, Lcom/mifiservice/security/AuthStore;->read()Lorg/json/JSONObject;

    move-result-object v1

    .line 402
    const-string v2, "usbGadget"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 403
    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 404
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 405
    const-string v4, "usbMode"

    const-string v5, "rndis"

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 406
    const-string v4, "usbOnlyLowHeat"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 408
    :cond_0
    if-eqz p0, :cond_4

    const-string v4, "set"

    const-string v5, "action"

    const-string v6, ""

    invoke-virtual {p0, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 409
    const-string v4, "usbMode"

    const-string v5, "rndis"

    invoke-virtual {p0, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 410
    const-string v5, "rndis"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, "ecm"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 411
    :cond_1
    const-string v5, "usbMode"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 413
    :cond_2
    const-string v4, "usbOnlyLowHeat"

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 414
    const-string v4, "usbOnlyLowHeat"

    const-string v5, "usbOnlyLowHeat"

    invoke-static {p0, v5, v3}, Lcom/mifiservice/security/HardwareFeatures;->asBool(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result p0

    invoke-virtual {v2, v4, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 416
    :cond_3
    const-string p0, "usbGadget"

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 417
    invoke-static {v1}, Lcom/mifiservice/security/AuthStore;->write(Lorg/json/JSONObject;)Z

    .line 419
    :cond_4
    new-instance p0, Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 420
    const-string v1, "/sys/class/net/usb0/operstate"

    const-string v2, ""

    invoke-static {v1, v2}, Lcom/mifiservice/security/HardwareFeatures;->readFirstLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 421
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_5

    const-string v1, "/sys/class/net/rndis0/operstate"

    const-string v2, "standby"

    invoke-static {v1, v2}, Lcom/mifiservice/security/HardwareFeatures;->readFirstLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 422
    :cond_5
    const-string v2, "usbIfaceState"

    invoke-virtual {p0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 423
    monitor-exit v0

    return-object p0

    .line 424
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static handleWatchdog(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 177
    const-class v0, Lcom/mifiservice/security/AuthStore;

    monitor-enter v0

    .line 178
    :try_start_0
    invoke-static {}, Lcom/mifiservice/security/AuthStore;->read()Lorg/json/JSONObject;

    move-result-object v1

    .line 179
    const-string v2, "watchdog"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 180
    const/16 v3, 0x78

    const/4 v4, 0x1

    if-nez v2, :cond_0

    .line 181
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 182
    const-string v5, "enabled"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 183
    const-string v5, "intervalSec"

    invoke-virtual {v2, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 184
    const-string v5, "stallCount"

    const/4 v6, 0x0

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 185
    const-string v5, "lastCheckEpoch"

    const-wide/16 v6, 0x0

    invoke-virtual {v2, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 186
    const-string v5, "lastRecoveryEpoch"

    invoke-virtual {v2, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 187
    const-string v5, "status"

    const-string v6, "ready"

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 189
    :cond_0
    if-nez p0, :cond_1

    const-string v5, ""

    goto :goto_0

    :cond_1
    const-string v5, "action"

    const-string v6, ""

    invoke-virtual {p0, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 190
    :goto_0
    const-string v6, "set"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 191
    const-string v5, "enabled"

    invoke-virtual {p0, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 192
    const-string v5, "enabled"

    const-string v6, "enabled"

    invoke-static {p0, v6, v4}, Lcom/mifiservice/security/HardwareFeatures;->asBool(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result v4

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 194
    :cond_2
    const-string v4, "intervalSec"

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 195
    const-string v4, "intervalSec"

    invoke-virtual {p0, v4, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    .line 196
    const/16 v3, 0x1e

    if-ge p0, v3, :cond_3

    const/16 p0, 0x1e

    .line 197
    :cond_3
    const/16 v3, 0x258

    if-le p0, v3, :cond_4

    const/16 p0, 0x258

    .line 198
    :cond_4
    const-string v3, "intervalSec"

    invoke-virtual {v2, v3, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 199
    goto :goto_1

    .line 200
    :cond_5
    const-string p0, "probe"

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    .line 201
    invoke-static {v2}, Lcom/mifiservice/security/HardwareFeatures;->runWatchdogProbe(Lorg/json/JSONObject;)V

    .line 203
    :cond_6
    :goto_1
    const-string p0, "watchdog"

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 204
    invoke-static {v1}, Lcom/mifiservice/security/AuthStore;->write(Lorg/json/JSONObject;)Z

    .line 205
    new-instance p0, Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    monitor-exit v0

    return-object p0

    .line 206
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static handleWol(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 428
    const-class v0, Lcom/mifiservice/security/AuthStore;

    monitor-enter v0

    .line 429
    :try_start_0
    invoke-static {}, Lcom/mifiservice/security/AuthStore;->read()Lorg/json/JSONObject;

    move-result-object v1

    .line 430
    const-string v2, "wol"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 431
    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 432
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 433
    const-string v4, "lastMac"

    const-string v5, ""

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 434
    const-string v4, "sentCount"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 435
    const-string v4, "lastSentEpoch"

    const-wide/16 v5, 0x0

    invoke-virtual {v2, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 437
    :cond_0
    if-eqz p0, :cond_1

    const-string v4, "send"

    const-string v5, "action"

    const-string v6, ""

    invoke-virtual {p0, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 438
    const-string v4, "mac"

    const-string v5, ""

    invoke-virtual {p0, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    .line 439
    invoke-static {p0}, Lcom/mifiservice/security/Validator;->isMac(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 440
    invoke-static {p0}, Lcom/mifiservice/security/HardwareFeatures;->sendMagicPacket(Ljava/lang/String;)V

    .line 441
    const-string v4, "lastMac"

    invoke-virtual {v2, v4, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 442
    const-string p0, "sentCount"

    const-string v4, "sentCount"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 443
    const-string p0, "lastSentEpoch"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5

    invoke-virtual {v2, p0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 444
    const-string p0, "wol"

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 445
    invoke-static {v1}, Lcom/mifiservice/security/AuthStore;->write(Lorg/json/JSONObject;)Z

    .line 448
    :cond_1
    new-instance p0, Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    monitor-exit v0

    return-object p0

    .line 449
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static isAllowedBand(Ljava/lang/String;)Z
    .locals 4

    .line 582
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    sget-object v2, Lcom/mifiservice/security/HardwareFeatures;->BANDS:[Ljava/lang/String;

    array-length v3, v2

    if-ge v1, v3, :cond_1

    .line 583
    aget-object v2, v2, v1

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p0, 0x1

    return p0

    .line 582
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 585
    :cond_1
    return v0
.end method

.method private static parseIntSafe(Ljava/lang/String;I)I
    .locals 0

    .line 1008
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 1009
    :catch_0
    move-exception p0

    .line 1010
    return p1
.end method

.method public static prepareAutoChannel(Landroid/net/wifi/WifiManager;)V
    .locals 15

    .line 654
    sget-boolean v0, Lcom/mifiservice/security/HardwareFeatures;->autoChannelDone:Z

    if-nez v0, :cond_f

    if-nez p0, :cond_0

    goto/16 :goto_b

    .line 657
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mifiservice/security/HardwareFeatures;->autoChannelDone:Z

    .line 659
    :try_start_0
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v1

    .line 660
    const/4 v2, 0x0

    if-nez v1, :cond_2

    .line 661
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    .line 662
    const/4 v1, 0x0

    :goto_0
    const/16 v3, 0xc

    if-ge v1, v3, :cond_2

    .line 663
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    .line 664
    :cond_1
    const-wide/16 v3, 0xfa

    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    .line 662
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 667
    :cond_2
    :goto_1
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->startScan()Z

    .line 668
    nop

    .line 669
    const/4 v1, 0x0

    const/4 v3, 0x0

    :goto_2
    const/16 v4, 0xe

    if-ge v3, v4, :cond_4

    .line 670
    const-wide/16 v4, 0x12c

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    .line 671
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getScanResults()Ljava/util/List;

    move-result-object v1

    .line 672
    if-eqz v1, :cond_3

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    .line 673
    goto :goto_3

    .line 669
    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 677
    :cond_4
    :goto_3
    const/4 p0, 0x6

    const/16 v3, 0xb

    filled-new-array {v0, p0, v3}, [I

    move-result-object p0

    .line 678
    filled-new-array {v2, v2, v2}, [I

    move-result-object v3

    .line 679
    filled-new-array {v2, v2, v2}, [I

    move-result-object v4

    .line 680
    nop

    .line 682
    const/4 v5, 0x4

    const/4 v6, 0x3

    if-eqz v1, :cond_8

    .line 683
    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_4
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v9

    if-ge v7, v9, :cond_9

    .line 684
    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/net/wifi/ScanResult;

    .line 685
    if-eqz v9, :cond_7

    iget v10, v9, Landroid/net/wifi/ScanResult;->frequency:I

    const/16 v11, 0x960

    if-lt v10, v11, :cond_7

    iget v10, v9, Landroid/net/wifi/ScanResult;->frequency:I

    const/16 v11, 0x9b5

    if-le v10, v11, :cond_5

    .line 686
    goto :goto_6

    .line 688
    :cond_5
    add-int/lit8 v8, v8, 0x1

    .line 689
    iget v10, v9, Landroid/net/wifi/ScanResult;->frequency:I

    add-int/lit16 v10, v10, -0x967

    const/4 v11, 0x5

    div-int/2addr v10, v11

    .line 690
    iget v12, v9, Landroid/net/wifi/ScanResult;->level:I

    add-int/lit8 v12, v12, 0x64

    invoke-static {v11, v12}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 691
    const/4 v12, 0x0

    :goto_5
    if-ge v12, v6, :cond_7

    .line 692
    aget v13, p0, v12

    sub-int v13, v10, v13

    invoke-static {v13}, Ljava/lang/Math;->abs(I)I

    move-result v13

    .line 693
    if-gt v13, v5, :cond_6

    .line 694
    aget v14, v3, v12

    rsub-int/lit8 v13, v13, 0x5

    mul-int v13, v13, v11

    add-int/2addr v14, v13

    aput v14, v3, v12

    .line 695
    iget v13, v9, Landroid/net/wifi/ScanResult;->level:I

    const/16 v14, -0x4b

    if-lt v13, v14, :cond_6

    .line 696
    aget v13, v4, v12

    add-int/2addr v13, v0

    aput v13, v4, v12

    .line 691
    :cond_6
    add-int/lit8 v12, v12, 0x1

    goto :goto_5

    .line 683
    :cond_7
    :goto_6
    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    .line 682
    :cond_8
    const/4 v8, 0x0

    .line 703
    :cond_9
    nop

    .line 704
    const/4 v1, 0x1

    const/4 v7, 0x0

    :goto_7
    if-ge v1, v6, :cond_b

    .line 705
    aget v9, v3, v1

    aget v10, v3, v7

    if-ge v9, v10, :cond_a

    .line 706
    move v7, v1

    .line 704
    :cond_a
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 709
    :cond_b
    aget p0, p0, v7

    .line 710
    if-gt v8, v5, :cond_c

    aget v1, v4, v7

    if-nez v1, :cond_c

    const/4 v1, 0x1

    goto :goto_8

    :cond_c
    const/4 v1, 0x0

    .line 712
    :goto_8
    sput p0, Lcom/mifiservice/security/HardwareFeatures;->pendingApChannel:I

    .line 713
    sput v1, Lcom/mifiservice/security/HardwareFeatures;->pendingApBonding:I

    .line 714
    invoke-static {v1}, Lcom/mifiservice/security/HardwareFeatures;->applyWcnssBonding(I)V

    .line 715
    invoke-static {p0, v1}, Lcom/mifiservice/security/HardwareFeatures;->applyHostapdChannelAndHt(II)V

    .line 717
    const-class v3, Lcom/mifiservice/security/AuthStore;

    monitor-enter v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 718
    :try_start_1
    invoke-static {}, Lcom/mifiservice/security/AuthStore;->read()Lorg/json/JSONObject;

    move-result-object v4

    .line 719
    const-string v5, "hardware"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 720
    if-nez v5, :cond_d

    .line 721
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 723
    :cond_d
    const-string v6, "wifiChannel"

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 724
    const-string v6, "channelBonding"

    if-ne v1, v0, :cond_e

    goto :goto_9

    :cond_e
    const/4 v0, 0x0

    :goto_9
    invoke-virtual {v5, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 725
    const-string v0, "nearbyWifiCount"

    invoke-virtual {v5, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 726
    const-string v0, "hardware"

    invoke-virtual {v4, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 727
    invoke-static {v4}, Lcom/mifiservice/security/AuthStore;->write(Lorg/json/JSONObject;)Z

    .line 728
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 729
    :try_start_2
    const-string v0, "HardwareFeatures"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AutoChannel selected ch="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " bonding="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " nearby24="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 732
    goto :goto_a

    .line 728
    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 730
    :catchall_1
    move-exception p0

    .line 731
    const-string v0, "HardwareFeatures"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AutoChannel scan failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 733
    :goto_a
    return-void

    .line 655
    :cond_f
    :goto_b
    return-void
.end method

.method private static readFirstLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 476
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 477
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_4

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_5

    .line 478
    :cond_0
    nop

    .line 480
    const/4 p0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 481
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    .line 482
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 486
    :cond_1
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 482
    :goto_0
    return-object p1

    .line 486
    :catchall_0
    move-exception p0

    goto :goto_1

    .line 483
    :catch_1
    move-exception p0

    move-object p0, v1

    goto :goto_3

    .line 486
    :catchall_1
    move-exception p1

    move-object v1, p0

    move-object p0, p1

    :goto_1
    if-eqz v1, :cond_2

    :try_start_3
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_2

    :catch_2
    move-exception p1

    .line 487
    :cond_2
    :goto_2
    throw p0

    .line 483
    :catch_3
    move-exception v0

    .line 484
    :goto_3
    nop

    .line 486
    if-eqz p0, :cond_3

    :try_start_4
    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_4

    :catch_4
    move-exception p0

    .line 484
    :cond_3
    :goto_4
    return-object p1

    .line 477
    :cond_4
    :goto_5
    return-object p1
.end method

.method private static readIfaceState()Ljava/lang/String;
    .locals 6

    .line 589
    const-string v0, "eth0"

    const-string v1, "wlan0"

    const-string v2, "rmnet0"

    const-string v3, "rmnet_data0"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 590
    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_3

    .line 591
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "/sys/class/net/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-object v4, v0, v1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/operstate"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 592
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->canRead()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 593
    nop

    .line 595
    const/4 v3, 0x0

    :try_start_0
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/FileReader;

    invoke-direct {v5, v2}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 596
    :try_start_1
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    .line 597
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_0

    .line 598
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v5, v0, v1

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ":"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 602
    :try_start_2
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 598
    :goto_1
    return-object v0

    .line 602
    :cond_0
    :try_start_3
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_5

    :catch_1
    move-exception v2

    goto :goto_5

    :catchall_0
    move-exception v0

    move-object v3, v4

    goto :goto_2

    .line 600
    :catch_2
    move-exception v2

    move-object v3, v4

    goto :goto_4

    .line 602
    :catchall_1
    move-exception v0

    :goto_2
    if-eqz v3, :cond_1

    :try_start_4
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_3

    :catch_3
    move-exception v1

    .line 603
    :cond_1
    :goto_3
    throw v0

    .line 600
    :catch_4
    move-exception v2

    .line 602
    :goto_4
    if-eqz v3, :cond_2

    :try_start_5
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    .line 590
    :cond_2
    :goto_5
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 606
    :cond_3
    const-string v0, "unknown"

    return-object v0
.end method

.method private static readMatchingLine(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 791
    nop

    .line 793
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, p0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 795
    :cond_0
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 796
    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_0

    .line 797
    nop

    .line 802
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 797
    :goto_0
    return-object p0

    .line 802
    :cond_1
    :try_start_3
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_4

    :catch_1
    move-exception p0

    goto :goto_4

    :catchall_0
    move-exception p0

    move-object v0, v1

    goto :goto_1

    .line 800
    :catch_2
    move-exception p0

    goto :goto_3

    .line 802
    :catchall_1
    move-exception p0

    :goto_1
    if-eqz v0, :cond_2

    :try_start_4
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_2

    :catch_3
    move-exception p1

    .line 803
    :cond_2
    :goto_2
    throw p0

    .line 800
    :catch_4
    move-exception p0

    move-object v1, v0

    .line 802
    :goto_3
    if-eqz v1, :cond_3

    :try_start_5
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    .line 804
    :cond_3
    :goto_4
    return-object v0
.end method

.method private static readThermalSummary()[I
    .locals 6

    .line 610
    nop

    .line 611
    nop

    .line 612
    const/4 v0, 0x0

    const/4 v1, -0x1

    const/4 v1, 0x0

    const/4 v2, -0x1

    :goto_0
    const/16 v3, 0xa

    if-ge v0, v3, :cond_1

    .line 613
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "/sys/class/thermal/thermal_zone"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/temp"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 614
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Ljava/io/File;->canRead()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 615
    invoke-static {v3}, Lcom/mifiservice/security/DeviceHealth;->readTempC(Ljava/io/File;)I

    move-result v3

    .line 616
    if-ltz v3, :cond_0

    .line 617
    add-int/lit8 v1, v1, 0x1

    .line 618
    if-le v3, v2, :cond_0

    move v2, v3

    .line 612
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 622
    :cond_1
    filled-new-array {v1, v2}, [I

    move-result-object v0

    return-object v0
.end method

.method private static replaceConfigLines(Ljava/io/File;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 8

    .line 943
    nop

    .line 944
    nop

    .line 946
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, p0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_5
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 947
    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 949
    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 950
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_3

    .line 951
    nop

    .line 952
    const/4 v6, 0x0

    :goto_1
    array-length v7, p1

    if-ge v6, v7, :cond_2

    .line 953
    aget-object v7, p1, v6

    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 954
    aget-object v6, p2, v6

    .line 955
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 956
    const/4 v4, 0x1

    move-object v5, v6

    goto :goto_2

    .line 955
    :cond_0
    move-object v5, v6

    goto :goto_2

    .line 952
    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 961
    :cond_2
    :goto_2
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v6, 0xa

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 962
    goto :goto_0

    .line 963
    :cond_3
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 964
    nop

    .line 965
    if-eqz v4, :cond_4

    .line 966
    :try_start_2
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, p0, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_5
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 967
    :try_start_3
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-object v0, p1

    goto :goto_3

    .line 971
    :catchall_0
    move-exception p0

    goto :goto_4

    .line 969
    :catch_0
    move-exception p0

    goto :goto_7

    .line 971
    :cond_4
    :goto_3
    nop

    .line 972
    if-eqz v0, :cond_8

    :try_start_4
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_9

    :catch_1
    move-exception p0

    goto :goto_9

    .line 971
    :catchall_1
    move-exception p0

    move-object p1, v0

    move-object v0, v1

    goto :goto_4

    .line 969
    :catch_2
    move-exception p0

    move-object p1, v0

    move-object v0, v1

    goto :goto_7

    .line 971
    :catchall_2
    move-exception p0

    move-object p1, v0

    :goto_4
    if-eqz v0, :cond_5

    :try_start_5
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_5

    :catch_3
    move-exception p2

    .line 972
    :cond_5
    :goto_5
    if-eqz p1, :cond_6

    :try_start_6
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4

    goto :goto_6

    :catch_4
    move-exception p1

    .line 973
    :cond_6
    :goto_6
    throw p0

    .line 969
    :catch_5
    move-exception p0

    move-object p1, v0

    .line 971
    :goto_7
    if-eqz v0, :cond_7

    :try_start_7
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_6

    goto :goto_8

    :catch_6
    move-exception p0

    .line 972
    :cond_7
    :goto_8
    if-eqz p1, :cond_8

    :try_start_8
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1

    .line 974
    :cond_8
    :goto_9
    return-void
.end method

.method private static restoreConfiguredCpu(Lorg/json/JSONObject;)V
    .locals 3

    .line 1049
    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const-string v0, "cpuZram"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 1050
    :goto_0
    const-string v0, "interactive"

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    const-string v1, "governor"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1051
    :goto_1
    const/16 v1, 0x320

    if-nez p0, :cond_2

    goto :goto_2

    :cond_2
    const-string v2, "maxFreqMhz"

    invoke-virtual {p0, v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    .line 1052
    :goto_2
    invoke-static {v0}, Lcom/mifiservice/security/HardwareFeatures;->applyCpuGovernor(Ljava/lang/String;)V

    .line 1053
    mul-int/lit16 v1, v1, 0x3e8

    invoke-static {v1}, Lcom/mifiservice/security/HardwareFeatures;->applyCpuMaxFreqKhz(I)V

    .line 1054
    return-void
.end method

.method private static runRootCmd(Ljava/lang/String;)V
    .locals 5

    .line 1094
    nop

    .line 1096
    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "su"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "-c"

    const/4 v4, 0x1

    aput-object v3, v2, v4

    const/4 v3, 0x2

    aput-object p0, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v0

    .line 1097
    invoke-virtual {v0}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1100
    if-eqz v0, :cond_1

    .line 1101
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    goto :goto_1

    .line 1100
    :catchall_0
    move-exception p0

    if-eqz v0, :cond_0

    .line 1101
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    .line 1103
    :cond_0
    :goto_0
    throw p0

    .line 1098
    :catch_2
    move-exception p0

    .line 1100
    if-eqz v0, :cond_1

    .line 1101
    :try_start_3
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 1104
    :cond_1
    :goto_1
    return-void
.end method

.method private static runRootCmdOut(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 1029
    nop

    .line 1030
    nop

    .line 1031
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1033
    const/4 v1, 0x0

    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/String;

    const-string v4, "su"

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v4, "-c"

    const/4 v5, 0x1

    aput-object v4, v3, v5

    const/4 v4, 0x2

    aput-object p0, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_6
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1034
    :try_start_1
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1036
    :goto_0
    :try_start_2
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1037
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v3, 0xa

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1039
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1042
    :try_start_3
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 1043
    :goto_1
    if-eqz p0, :cond_4

    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Process;->destroy()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_7

    :catch_1
    move-exception p0

    goto :goto_7

    .line 1042
    :catchall_0
    move-exception v0

    move-object v1, v2

    goto :goto_2

    .line 1040
    :catch_2
    move-exception v1

    move-object v1, v2

    goto :goto_5

    .line 1042
    :catchall_1
    move-exception v0

    goto :goto_2

    .line 1040
    :catch_3
    move-exception v2

    goto :goto_5

    .line 1042
    :catchall_2
    move-exception v0

    move-object p0, v1

    :goto_2
    if-eqz v1, :cond_1

    :try_start_5
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_4

    goto :goto_3

    :catch_4
    move-exception v1

    .line 1043
    :cond_1
    :goto_3
    if-eqz p0, :cond_2

    :try_start_6
    invoke-virtual {p0}, Ljava/lang/Process;->destroy()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_5

    goto :goto_4

    :catch_5
    move-exception p0

    .line 1044
    :cond_2
    :goto_4
    throw v0

    .line 1040
    :catch_6
    move-exception p0

    move-object p0, v1

    .line 1042
    :goto_5
    if-eqz v1, :cond_3

    :try_start_7
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_7

    goto :goto_6

    :catch_7
    move-exception v1

    .line 1043
    :cond_3
    :goto_6
    if-eqz p0, :cond_4

    :try_start_8
    invoke-virtual {p0}, Ljava/lang/Process;->destroy()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1

    .line 1045
    :cond_4
    :goto_7
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static runRootPing(Ljava/lang/String;)Z
    .locals 7

    .line 1015
    nop

    .line 1017
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/String;

    const-string v4, "su"

    aput-object v4, v3, v0

    const-string v4, "-c"

    const/4 v5, 0x1

    aput-object v4, v3, v5

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ping -c 1 -W 3 "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, " >/dev/null 2>&1"

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v4, 0x2

    aput-object p0, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v1

    .line 1018
    invoke-virtual {v1}, Ljava/lang/Process;->waitFor()I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_0

    const/4 v0, 0x1

    .line 1022
    :cond_0
    if-eqz v1, :cond_1

    .line 1023
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 1018
    :cond_1
    :goto_0
    return v0

    .line 1022
    :catchall_0
    move-exception p0

    if-eqz v1, :cond_2

    .line 1023
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 1025
    :cond_2
    :goto_1
    throw p0

    .line 1019
    :catch_2
    move-exception p0

    .line 1020
    nop

    .line 1022
    if-eqz v1, :cond_3

    .line 1023
    :try_start_3
    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_2

    :catch_3
    move-exception p0

    .line 1020
    :cond_3
    :goto_2
    return v0
.end method

.method private static runWatchdogProbe(Lorg/json/JSONObject;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 851
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    .line 852
    const-string v2, "lastCheckEpoch"

    invoke-virtual {p0, v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 853
    const-string v2, "enabled"

    const/4 v3, 0x1

    invoke-static {p0, v2, v3}, Lcom/mifiservice/security/HardwareFeatures;->asBool(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result v2

    .line 854
    invoke-static {}, Lcom/mifiservice/security/HardwareFeatures;->ensureBridgeAndApHealth()V

    .line 855
    const-string v4, "dumpsys telephony.registry"

    invoke-static {v4}, Lcom/mifiservice/security/HardwareFeatures;->runRootCmdOut(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 856
    const-string v5, "mDataConnectionPossible=true"

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    const/4 v6, 0x0

    if-ltz v5, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    .line 857
    :goto_0
    const-string v7, "mDataConnectionState=2"

    invoke-virtual {v4, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    if-ltz v4, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    .line 858
    :goto_1
    invoke-static {}, Lcom/mifiservice/security/HardwareFeatures;->readIfaceState()Ljava/lang/String;

    move-result-object v7

    .line 859
    const-string v8, "status"

    if-nez v5, :cond_2

    if-nez v4, :cond_2

    const-string v4, ":up"

    invoke-virtual {v7, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    if-gez v4, :cond_2

    .line 860
    sput v6, Lcom/mifiservice/security/HardwareFeatures;->consecutiveDataFails:I

    .line 861
    const-string v0, "standby-no-sim"

    invoke-virtual {p0, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 862
    return-void

    .line 864
    :cond_2
    const-string v4, "8.8.8.8"

    invoke-static {v4}, Lcom/mifiservice/security/HardwareFeatures;->runRootPing(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    const-string v4, "1.1.1.1"

    invoke-static {v4}, Lcom/mifiservice/security/HardwareFeatures;->runRootPing(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_2

    :cond_3
    const/4 v4, 0x0

    goto :goto_3

    :cond_4
    :goto_2
    const/4 v4, 0x1

    .line 865
    :goto_3
    if-eqz v4, :cond_5

    .line 866
    sput v6, Lcom/mifiservice/security/HardwareFeatures;->consecutiveDataFails:I

    .line 867
    const-string v0, "healthy"

    invoke-virtual {p0, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 868
    return-void

    .line 870
    :cond_5
    sget v4, Lcom/mifiservice/security/HardwareFeatures;->consecutiveDataFails:I

    add-int/2addr v4, v3

    sput v4, Lcom/mifiservice/security/HardwareFeatures;->consecutiveDataFails:I

    .line 871
    if-nez v2, :cond_6

    .line 872
    const-string v0, "stalled"

    invoke-virtual {p0, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 873
    return-void

    .line 875
    :cond_6
    const-string v2, "stallCount"

    invoke-virtual {p0, v2, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    add-int/2addr v4, v3

    invoke-virtual {p0, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 876
    const-string v2, "lastRecoveryEpoch"

    invoke-virtual {p0, v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 877
    sget v0, Lcom/mifiservice/security/HardwareFeatures;->consecutiveDataFails:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_7

    .line 878
    const-string v0, "killall rild"

    invoke-static {v0}, Lcom/mifiservice/security/HardwareFeatures;->runRootCmd(Ljava/lang/String;)V

    .line 879
    sput v6, Lcom/mifiservice/security/HardwareFeatures;->consecutiveDataFails:I

    .line 880
    const-string v0, "recovered-rild"

    invoke-virtual {p0, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_4

    .line 882
    :cond_7
    const-string v0, "svc data disable; sleep 2; svc data enable"

    invoke-static {v0}, Lcom/mifiservice/security/HardwareFeatures;->runRootCmd(Ljava/lang/String;)V

    .line 883
    const-string v0, "recovered-data"

    invoke-virtual {p0, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 885
    :goto_4
    return-void
.end method

.method private static scanWifiSta()Lorg/json/JSONArray;
    .locals 10

    .line 516
    const-string v0, "level"

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 518
    :try_start_0
    invoke-static {}, Lcom/mifiservice/security/HardwareFeatures;->getWifiManager()Ljava/lang/Object;

    move-result-object v2

    .line 519
    if-nez v2, :cond_0

    return-object v1

    .line 520
    :cond_0
    const/4 v3, 0x0

    invoke-static {v3}, Lcom/mifiservice/security/HardwareFeatures;->setApEnabledSafe(Z)V

    .line 521
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "setWifiEnabled"

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Class;

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v3

    invoke-virtual {v4, v5, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v5, v6, [Ljava/lang/Object;

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v6, v5, v3

    invoke-virtual {v4, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 522
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "startScan"

    new-array v6, v3, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v5, v3, [Ljava/lang/Object;

    invoke-virtual {v4, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 523
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "getScanResults"

    new-array v6, v3, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v5, v3, [Ljava/lang/Object;

    invoke-virtual {v4, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 524
    instance-of v4, v2, Ljava/util/List;

    if-eqz v4, :cond_6

    .line 525
    check-cast v2, Ljava/util/List;

    .line 526
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 527
    nop

    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :cond_6

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    const/16 v6, 0x14

    if-ge v5, v6, :cond_6

    .line 528
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    .line 529
    if-nez v5, :cond_1

    goto :goto_2

    .line 530
    :cond_1
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v7, "SSID"

    invoke-virtual {v6, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 531
    if-eqz v6, :cond_5

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-eqz v7, :cond_5

    invoke-virtual {v4, v6}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_2

    .line 532
    :cond_2
    invoke-virtual {v4, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 533
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v7

    .line 534
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    const-string v9, "capabilities"

    invoke-virtual {v8, v9}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 535
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 536
    const-string v9, "ssid"

    invoke-virtual {v8, v9, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 537
    invoke-virtual {v8, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 538
    const-string v6, "security"

    if-eqz v5, :cond_4

    const-string v7, "WPA"

    invoke-virtual {v5, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_3

    const-string v7, "WEP"

    invoke-virtual {v5, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_4

    :cond_3
    const-string v5, "WPA2"

    goto :goto_1

    :cond_4
    const-string v5, "OPEN"

    :goto_1
    invoke-virtual {v8, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 539
    invoke-virtual {v1, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 527
    :cond_5
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 543
    :cond_6
    goto :goto_3

    .line 542
    :catchall_0
    move-exception v0

    .line 544
    :goto_3
    return-object v1
.end method

.method private static sendMagicPacket(Ljava/lang/String;)V
    .locals 7

    .line 453
    nop

    .line 455
    const/4 v0, 0x0

    :try_start_0
    const-string v1, ":"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 456
    const/4 v1, 0x6

    new-array v2, v1, [B

    .line 457
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_0

    .line 458
    aget-object v5, p0, v4

    const/16 v6, 0x10

    invoke-static {v5, v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v5

    int-to-byte v5, v5

    aput-byte v5, v2, v4

    .line 457
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 460
    :cond_0
    const/16 p0, 0x66

    new-array v4, p0, [B

    .line 461
    const/4 v5, 0x0

    :goto_1
    if-ge v5, v1, :cond_1

    const/4 v6, -0x1

    aput-byte v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 462
    :cond_1
    const/4 v5, 0x6

    :goto_2
    if-ge v5, p0, :cond_2

    .line 463
    invoke-static {v2, v3, v4, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 462
    add-int/lit8 v5, v5, 0x6

    goto :goto_2

    .line 465
    :cond_2
    new-instance v1, Ljava/net/DatagramSocket;

    invoke-direct {v1}, Ljava/net/DatagramSocket;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 466
    const/4 v0, 0x1

    :try_start_1
    invoke-virtual {v1, v0}, Ljava/net/DatagramSocket;->setBroadcast(Z)V

    .line 467
    new-instance v0, Ljava/net/DatagramPacket;

    const-string v2, "255.255.255.255"

    invoke-static {v2}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v2

    const/16 v3, 0x9

    invoke-direct {v0, v4, p0, v2, v3}, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V

    .line 468
    invoke-virtual {v1, v0}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 471
    :try_start_2
    invoke-virtual {v1}, Ljava/net/DatagramSocket;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_6

    :catch_0
    move-exception p0

    goto :goto_6

    :catchall_0
    move-exception p0

    move-object v0, v1

    goto :goto_3

    .line 469
    :catch_1
    move-exception p0

    move-object v0, v1

    goto :goto_5

    .line 471
    :catchall_1
    move-exception p0

    :goto_3
    if-eqz v0, :cond_3

    :try_start_3
    invoke-virtual {v0}, Ljava/net/DatagramSocket;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_4

    :catch_2
    move-exception v0

    .line 472
    :cond_3
    :goto_4
    throw p0

    .line 469
    :catch_3
    move-exception p0

    .line 471
    :goto_5
    if-eqz v0, :cond_4

    :try_start_4
    invoke-virtual {v0}, Ljava/net/DatagramSocket;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 473
    :cond_4
    :goto_6
    return-void
.end method

.method private static setApEnabledSafe(Z)V
    .locals 9

    .line 505
    :try_start_0
    invoke-static {}, Lcom/mifiservice/device/WifiApController;->getInstance()Lcom/mifiservice/device/WifiApController;

    move-result-object v0

    .line 506
    if-nez v0, :cond_0

    return-void

    .line 507
    :cond_0
    if-eqz p0, :cond_1

    invoke-virtual {v0}, Lcom/mifiservice/device/WifiApController;->getWifiApConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 508
    :goto_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "setWifiApEnabled"

    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Landroid/net/wifi/WifiConfiguration;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x1

    aput-object v6, v5, v8

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 510
    new-array v3, v4, [Ljava/lang/Object;

    aput-object v1, v3, v7

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    aput-object p0, v3, v8

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 512
    goto :goto_1

    .line 511
    :catchall_0
    move-exception p0

    .line 513
    :goto_1
    return-void
.end method

.method private static writeSysfsDirect(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    .line 1077
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1078
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    const/4 v1, 0x0

    if-eqz p0, :cond_3

    invoke-virtual {v0}, Ljava/io/File;->canWrite()Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_5

    .line 1081
    :cond_0
    nop

    .line 1083
    const/4 p0, 0x0

    :try_start_0
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1084
    :try_start_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1085
    nop

    .line 1089
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 1085
    :goto_0
    const/4 p0, 0x1

    return p0

    .line 1089
    :catchall_0
    move-exception p0

    goto :goto_1

    .line 1086
    :catch_1
    move-exception p0

    move-object p0, v2

    goto :goto_3

    .line 1089
    :catchall_1
    move-exception p1

    move-object v2, p0

    move-object p0, p1

    :goto_1
    if-eqz v2, :cond_1

    :try_start_3
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_2

    :catch_2
    move-exception p1

    .line 1090
    :cond_1
    :goto_2
    throw p0

    .line 1086
    :catch_3
    move-exception p1

    .line 1087
    :goto_3
    nop

    .line 1089
    if-eqz p0, :cond_2

    :try_start_4
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_4

    :catch_4
    move-exception p0

    .line 1087
    :cond_2
    :goto_4
    return v1

    .line 1079
    :cond_3
    :goto_5
    return v1
.end method
