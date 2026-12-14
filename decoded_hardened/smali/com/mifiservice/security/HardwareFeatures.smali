.class public final Lcom/mifiservice/security/HardwareFeatures;
.super Ljava/lang/Object;
.source "HardwareFeatures.java"


# static fields
.field private static final BANDS:[Ljava/lang/String;

.field private static final CRITICAL_FREQ_KHZ:I = 0x30d40

.field private static final CRITICAL_TEMP_C:I = 0x3f

.field private static final RECOVER_TEMP_C:I = 0x37

.field private static final THROTTLE_FREQ_KHZ:I = 0x61a80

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

    .line 26
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/mifiservice/security/HardwareFeatures;->lastThermalCheckMs:J

    .line 27
    sput-wide v0, Lcom/mifiservice/security/HardwareFeatures;->lastWatchdogCheckMs:J

    .line 28
    const/4 v0, 0x0

    sput v0, Lcom/mifiservice/security/HardwareFeatures;->consecutiveDataFails:I

    .line 29
    sput-boolean v0, Lcom/mifiservice/security/HardwareFeatures;->wcnssTuned:Z

    .line 30
    sput-boolean v0, Lcom/mifiservice/security/HardwareFeatures;->autoChannelDone:Z

    .line 31
    const/4 v0, -0x1

    sput v0, Lcom/mifiservice/security/HardwareFeatures;->pendingApChannel:I

    .line 32
    sput v0, Lcom/mifiservice/security/HardwareFeatures;->pendingApBonding:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    return-void
.end method

.method private static applyCpuGovernor(Ljava/lang/String;)V
    .locals 5

    .line 1143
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

    .line 1144
    return-void

    .line 1146
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1147
    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_4

    .line 1148
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "/sys/devices/system/cpu/cpu"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/cpufreq/scaling_governor"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1149
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_1

    .line 1150
    :cond_1
    const-string v3, ""

    invoke-static {v2, v3}, Lcom/mifiservice/security/HardwareFeatures;->readFirstLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_1

    .line 1151
    :cond_2
    invoke-static {v2, p0}, Lcom/mifiservice/security/HardwareFeatures;->writeSysfsDirect(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 1152
    const-string v3, "echo "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " > "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " 2>/dev/null; "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1147
    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1155
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_5

    .line 1156
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/mifiservice/security/HardwareFeatures;->runRootCmd(Ljava/lang/String;)V

    .line 1158
    :cond_5
    return-void
.end method

.method private static applyCpuMaxFreqKhz(I)V
    .locals 5

    .line 1093
    const v0, 0x30d40

    if-ge p0, v0, :cond_0

    const p0, 0x30d40

    .line 1094
    :cond_0
    const v0, 0x122a00

    if-le p0, v0, :cond_1

    const p0, 0x122a00

    .line 1095
    :cond_1
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    .line 1096
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1097
    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_5

    .line 1098
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "/sys/devices/system/cpu/cpu"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/cpufreq/scaling_max_freq"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1099
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_1

    .line 1100
    :cond_2
    const-string v3, ""

    invoke-static {v2, v3}, Lcom/mifiservice/security/HardwareFeatures;->readFirstLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_1

    .line 1101
    :cond_3
    invoke-static {v2, p0}, Lcom/mifiservice/security/HardwareFeatures;->writeSysfsDirect(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 1102
    const-string v3, "echo "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " > "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " 2>/dev/null; "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1097
    :cond_4
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1105
    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_6

    .line 1106
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/mifiservice/security/HardwareFeatures;->runRootCmd(Ljava/lang/String;)V

    .line 1108
    :cond_6
    return-void
.end method

.method private static applyCpuOnlineCores(I)V
    .locals 6

    .line 1111
    const/4 v0, 0x1

    if-ge p0, v0, :cond_0

    const/4 p0, 0x1

    .line 1112
    :cond_0
    const/4 v1, 0x4

    if-le p0, v1, :cond_1

    const/4 p0, 0x4

    .line 1113
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 1114
    nop

    :goto_0
    if-ge v0, v1, :cond_6

    .line 1115
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "/sys/devices/system/cpu/cpu"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/online"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1116
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_2

    .line 1117
    :cond_2
    if-ge v0, p0, :cond_3

    const-string v4, "1"

    goto :goto_1

    :cond_3
    const-string v4, "0"

    .line 1118
    :goto_1
    const-string v5, ""

    invoke-static {v3, v5}, Lcom/mifiservice/security/HardwareFeatures;->readFirstLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    goto :goto_2

    .line 1119
    :cond_4
    invoke-static {v3, v4}, Lcom/mifiservice/security/HardwareFeatures;->writeSysfsDirect(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_5

    .line 1120
    const-string v5, "echo "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " > "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " 2>/dev/null; "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1114
    :cond_5
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1123
    :cond_6
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_7

    .line 1124
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/mifiservice/security/HardwareFeatures;->runRootCmd(Ljava/lang/String;)V

    .line 1126
    :cond_7
    return-void
.end method

.method private static applyHostapdChannel(Ljava/lang/String;)V
    .locals 4

    .line 941
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/misc/wifi/hostapd.conf"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 942
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 943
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

    .line 947
    :cond_0
    const-string p0, "ndc softap stopap; sleep 1; ndc softap startap"

    invoke-static {p0}, Lcom/mifiservice/security/HardwareFeatures;->runRootCmd(Ljava/lang/String;)V

    .line 948
    return-void
.end method

.method private static applyHostapdChannelAndHt(II)V
    .locals 5

    .line 803
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/misc/wifi/hostapd.conf"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 804
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    .line 807
    :cond_0
    nop

    .line 808
    const/4 v1, 0x1

    if-ne p1, v1, :cond_2

    .line 809
    const/4 p1, 0x7

    if-lt p0, p1, :cond_1

    const-string p1, "[HT40-]"

    goto :goto_0

    :cond_1
    const-string p1, "[HT40+]"

    .line 810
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

    .line 808
    :cond_2
    const-string p1, "[SHORT-GI-20][GF][DSSS_CCK-40][LSIG-TXOP-PROT]"

    .line 812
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

    .line 815
    return-void

    .line 805
    :cond_3
    :goto_2
    return-void
.end method

.method private static applyLedNightMode(Z)V
    .locals 5

    .line 653
    new-instance v0, Ljava/io/File;

    const-string v1, "/sys/class/leds"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 654
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 655
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 656
    if-nez v0, :cond_1

    return-void

    .line 657
    :cond_1
    if-eqz p0, :cond_2

    const-string p0, "0\n"

    goto :goto_0

    :cond_2
    const-string p0, "255\n"

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    .line 658
    const/4 v1, 0x0

    :goto_1
    array-length v2, v0

    if-ge v1, v2, :cond_5

    .line 659
    new-instance v2, Ljava/io/File;

    aget-object v3, v0, v1

    const-string v4, "brightness"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 660
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {v2}, Ljava/io/File;->canWrite()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 661
    nop

    .line 663
    const/4 v3, 0x0

    :try_start_0
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 664
    :try_start_1
    invoke-virtual {v4, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 667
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

    .line 665
    :catch_1
    move-exception v2

    move-object v3, v4

    goto :goto_4

    .line 667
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

    .line 668
    :cond_3
    :goto_3
    throw p0

    .line 665
    :catch_3
    move-exception v2

    .line 667
    :goto_4
    if-eqz v3, :cond_4

    :try_start_4
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 658
    :cond_4
    :goto_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 671
    :cond_5
    return-void
.end method

.method private static applyLiveTelephonySignals(Lorg/json/JSONObject;)V
    .locals 9

    .line 1014
    :try_start_0
    const-string v0, "dumpsys telephony.registry"

    invoke-static {v0}, Lcom/mifiservice/security/HardwareFeatures;->runRootCmdOut(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1015
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 1018
    :cond_0
    const-string v1, "mSignalStrength=SignalStrength:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 1019
    if-ltz v1, :cond_4

    .line 1020
    const/16 v2, 0xa

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    .line 1021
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

    .line 1022
    const-string v1, "\\s+"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1023
    array-length v1, v0

    const/16 v3, 0xc

    if-lt v1, v3, :cond_4

    .line 1024
    const/16 v1, 0x9

    aget-object v1, v0, v1

    const v3, 0x7fffffff

    invoke-static {v1, v3}, Lcom/mifiservice/security/HardwareFeatures;->parseIntSafe(Ljava/lang/String;I)I

    move-result v1

    .line 1025
    aget-object v2, v0, v2

    invoke-static {v2, v3}, Lcom/mifiservice/security/HardwareFeatures;->parseIntSafe(Ljava/lang/String;I)I

    move-result v2

    .line 1026
    const/16 v4, 0xb

    aget-object v0, v0, v4

    invoke-static {v0, v3}, Lcom/mifiservice/security/HardwareFeatures;->parseIntSafe(Ljava/lang/String;I)I

    move-result v0

    .line 1027
    const/16 v3, -0xc8

    if-le v1, v3, :cond_2

    if-gez v1, :cond_2

    .line 1028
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

    .line 1030
    :cond_2
    const/16 v1, -0x32

    const-string v4, " dB"

    if-le v2, v1, :cond_3

    if-gtz v2, :cond_3

    .line 1031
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

    .line 1033
    :cond_3
    if-lt v0, v3, :cond_4

    const/16 v1, 0x12c

    if-gt v0, v1, :cond_4

    .line 1034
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

    .line 1039
    :cond_4
    goto :goto_2

    .line 1016
    :cond_5
    :goto_1
    return-void

    .line 1038
    :catchall_0
    move-exception p0

    .line 1040
    :goto_2
    return-void
.end method

.method private static applyWcnssBonding(I)V
    .locals 7

    .line 783
    const-string v0, "/data/misc/wifi/WCNSS_qcom_cfg.ini"

    const-string v1, "/system/etc/wifi/WCNSS_qcom_cfg.ini"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 787
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "gChannelBondingMode24GHz="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 788
    const/4 v1, 0x0

    :goto_0
    const/4 v3, 0x2

    if-ge v1, v3, :cond_3

    .line 789
    new-instance v3, Ljava/io/File;

    aget-object v4, v0, v1

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 790
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v3}, Ljava/io/File;->canRead()Z

    move-result v4

    if-nez v4, :cond_0

    .line 791
    goto :goto_1

    .line 793
    :cond_0
    invoke-static {v3, v2}, Lcom/mifiservice/security/HardwareFeatures;->readMatchingLine(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 794
    if-eqz v4, :cond_1

    .line 795
    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v4

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lcom/mifiservice/security/HardwareFeatures;->replaceConfigLines(Ljava/io/File;[Ljava/lang/String;[Ljava/lang/String;)V

    goto :goto_1

    .line 797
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

    .line 788
    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 800
    :cond_3
    return-void
.end method

.method private static applyWifiSta(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 7

    .line 565
    const-string v0, "\""

    const/4 v1, 0x0

    :try_start_0
    invoke-static {}, Lcom/mifiservice/security/HardwareFeatures;->getWifiManager()Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 566
    if-nez v2, :cond_0

    return v1

    .line 567
    :cond_0
    const-string v3, "setWifiEnabled"

    const/4 v4, 0x1

    if-nez p0, :cond_1

    .line 568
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

    .line 569
    invoke-static {v4}, Lcom/mifiservice/security/HardwareFeatures;->setApEnabledSafe(Z)V

    .line 570
    return v4

    .line 572
    :cond_1
    if-eqz p1, :cond_6

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_2

    goto/16 :goto_1

    .line 573
    :cond_2
    invoke-static {v1}, Lcom/mifiservice/security/HardwareFeatures;->setApEnabledSafe(Z)V

    .line 574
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

    .line 575
    new-instance p0, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {p0}, Landroid/net/wifi/WifiConfiguration;-><init>()V

    .line 576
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

    .line 577
    const-string p1, "OPEN"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 578
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string p2, "allowedKeyManagement"

    invoke-virtual {p1, p2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/BitSet;

    .line 579
    if-eqz p1, :cond_3

    invoke-virtual {p1, v1}, Ljava/util/BitSet;->set(I)V

    .line 580
    :cond_3
    goto :goto_0

    .line 581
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

    .line 583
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

    .line 584
    invoke-virtual {p1, v2, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    .line 585
    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ltz p1, :cond_5

    .line 586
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

    .line 587
    invoke-virtual {p1, v2, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 588
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "saveConfiguration"

    new-array p2, v1, [Ljava/lang/Class;

    invoke-virtual {p0, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    new-array p1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 589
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

    .line 590
    return v4

    .line 593
    :cond_5
    goto :goto_2

    .line 572
    :cond_6
    :goto_1
    return v1

    .line 592
    :catchall_0
    move-exception p0

    .line 594
    :goto_2
    return v1
.end method

.method private static applyWifiTxPower(Ljava/lang/String;)V
    .locals 2

    .line 1130
    const-string v0, "min"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1131
    const-string p0, "5"

    goto :goto_0

    .line 1132
    :cond_0
    const-string v0, "low"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1133
    const-string p0, "10"

    goto :goto_0

    .line 1134
    :cond_1
    const-string v0, "medium"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 1135
    const-string p0, "14"

    goto :goto_0

    .line 1137
    :cond_2
    const-string p0, "auto"

    .line 1139
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "iwconfig wlan0 txpower "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " 2>/dev/null"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/mifiservice/security/HardwareFeatures;->runRootCmd(Ljava/lang/String;)V

    .line 1140
    return-void
.end method

.method private static asBool(Lorg/json/JSONObject;Ljava/lang/String;Z)Z
    .locals 2

    .line 38
    if-eqz p0, :cond_8

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 39
    :cond_0
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 40
    instance-of p1, p0, Ljava/lang/Boolean;

    if-eqz p1, :cond_1

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    .line 41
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

    .line 42
    :cond_3
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_7

    .line 43
    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 44
    const-string p1, "true"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    const-string p1, "1"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_1

    .line 45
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

    .line 44
    :cond_6
    :goto_1
    return v0

    .line 47
    :cond_7
    return p2

    .line 38
    :cond_8
    :goto_2
    return p2
.end method

.method private static copyFileSimple(Ljava/io/File;Ljava/io/File;)V
    .locals 4

    .line 951
    nop

    .line 952
    nop

    .line 954
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, p0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_6
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 955
    :try_start_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 957
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 958
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 960
    :cond_0
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 961
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 964
    :try_start_3
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 965
    :goto_1
    :try_start_4
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_9

    :catch_1
    move-exception p0

    goto :goto_9

    .line 964
    :catchall_0
    move-exception p0

    goto :goto_2

    .line 962
    :catch_2
    move-exception p0

    goto :goto_3

    .line 964
    :catchall_1
    move-exception p0

    move-object v2, v0

    :goto_2
    move-object v0, v1

    goto :goto_4

    .line 962
    :catch_3
    move-exception p0

    move-object v2, v0

    :goto_3
    move-object v0, v1

    goto :goto_7

    .line 964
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

    .line 965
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

    .line 966
    :cond_2
    :goto_6
    throw p0

    .line 962
    :catch_6
    move-exception p0

    move-object v2, v0

    .line 964
    :goto_7
    if-eqz v0, :cond_3

    :try_start_7
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_7

    goto :goto_8

    :catch_7
    move-exception p0

    .line 965
    :cond_3
    :goto_8
    if-eqz v2, :cond_4

    :try_start_8
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1

    .line 967
    :cond_4
    :goto_9
    return-void
.end method

.method public static enforceBackgroundTasks()V
    .locals 0

    .line 674
    invoke-static {}, Lcom/mifiservice/security/HardwareFeatures;->ensureWcnssStabilityTuning()V

    .line 675
    invoke-static {}, Lcom/mifiservice/security/HardwareFeatures;->ensurePendingAutoChannelApplied()V

    .line 676
    invoke-static {}, Lcom/mifiservice/security/HardwareFeatures;->enforceThermalLimit()V

    .line 677
    invoke-static {}, Lcom/mifiservice/security/HardwareFeatures;->enforceWatchdog()V

    .line 678
    return-void
.end method

.method public static declared-synchronized enforceThermalLimit()V
    .locals 8

    const-class v0, Lcom/mifiservice/security/HardwareFeatures;

    monitor-enter v0

    .line 835
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 836
    sget-wide v3, Lcom/mifiservice/security/HardwareFeatures;->lastThermalCheckMs:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    sub-long v3, v1, v3

    const-wide/16 v5, 0xbb8

    cmp-long v7, v3, v5

    if-gez v7, :cond_0

    .line 837
    monitor-exit v0

    return-void

    .line 839
    :cond_0
    :try_start_1
    sput-wide v1, Lcom/mifiservice/security/HardwareFeatures;->lastThermalCheckMs:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 841
    const/4 v1, 0x0

    :try_start_2
    invoke-static {v1}, Lcom/mifiservice/security/HardwareFeatures;->handleControl(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 843
    goto :goto_0

    .line 842
    :catchall_0
    move-exception v1

    .line 844
    :goto_0
    monitor-exit v0

    return-void

    .line 834
    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized enforceWatchdog()V
    .locals 9

    const-class v0, Lcom/mifiservice/security/HardwareFeatures;

    monitor-enter v0

    .line 847
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 848
    nop

    .line 850
    const-wide/32 v3, 0x1d4c0

    :try_start_1
    const-class v5, Lcom/mifiservice/security/AuthStore;

    monitor-enter v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 851
    :try_start_2
    invoke-static {}, Lcom/mifiservice/security/AuthStore;->read()Lorg/json/JSONObject;

    move-result-object v6

    .line 852
    const-string v7, "watchdog"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    .line 853
    if-eqz v6, :cond_3

    .line 854
    const-string v7, "enabled"

    const/4 v8, 0x1

    invoke-static {v6, v7, v8}, Lcom/mifiservice/security/HardwareFeatures;->asBool(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result v7

    if-nez v7, :cond_0

    .line 855
    monitor-exit v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return-void

    .line 857
    :cond_0
    :try_start_3
    const-string v7, "intervalSec"

    const/16 v8, 0x78

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    .line 858
    const/16 v4, 0x1e

    if-ge v3, v4, :cond_1

    const/16 v3, 0x1e

    .line 859
    :cond_1
    const/16 v4, 0x258

    if-le v3, v4, :cond_2

    const/16 v3, 0x258

    .line 860
    :cond_2
    int-to-long v3, v3

    const-wide/16 v6, 0x3e8

    mul-long v3, v3, v6

    .line 862
    :cond_3
    monitor-exit v5

    .line 864
    goto :goto_0

    .line 862
    :catchall_0
    move-exception v6

    monitor-exit v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 863
    :catchall_1
    move-exception v5

    .line 865
    :goto_0
    :try_start_5
    sget-wide v5, Lcom/mifiservice/security/HardwareFeatures;->lastWatchdogCheckMs:J
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    sub-long v5, v1, v5

    cmp-long v7, v5, v3

    if-gez v7, :cond_4

    .line 866
    monitor-exit v0

    return-void

    .line 868
    :cond_4
    :try_start_6
    sput-wide v1, Lcom/mifiservice/security/HardwareFeatures;->lastWatchdogCheckMs:J
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 870
    :try_start_7
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 871
    const-string v2, "action"

    const-string v3, "probe"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 872
    invoke-static {v1}, Lcom/mifiservice/security/HardwareFeatures;->handleWatchdog(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 874
    goto :goto_1

    .line 873
    :catchall_2
    move-exception v1

    .line 875
    :goto_1
    monitor-exit v0

    return-void

    .line 846
    :catchall_3
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static ensureBridgeAndApHealth()V
    .locals 2

    .line 915
    const-string v0, "/sys/class/net/br0/operstate"

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/mifiservice/security/HardwareFeatures;->readFirstLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 916
    const-string v1, "down"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 917
    const-string v0, "ifconfig br0 up"

    invoke-static {v0}, Lcom/mifiservice/security/HardwareFeatures;->runRootCmd(Ljava/lang/String;)V

    .line 919
    :cond_0
    return-void
.end method

.method private static declared-synchronized ensurePendingAutoChannelApplied()V
    .locals 4

    const-class v0, Lcom/mifiservice/security/HardwareFeatures;

    monitor-enter v0

    .line 763
    :try_start_0
    sget v1, Lcom/mifiservice/security/HardwareFeatures;->pendingApChannel:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-gtz v1, :cond_0

    .line 764
    monitor-exit v0

    return-void

    .line 766
    :cond_0
    :try_start_1
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/misc/wifi/hostapd.conf"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 767
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-virtual {v1}, Ljava/io/File;->canRead()Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_1

    .line 770
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "channel="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Lcom/mifiservice/security/HardwareFeatures;->pendingApChannel:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 771
    const-string v3, "channel="

    invoke-static {v1, v3}, Lcom/mifiservice/security/HardwareFeatures;->readMatchingLine(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 772
    if-nez v1, :cond_2

    .line 773
    monitor-exit v0

    return-void

    .line 775
    :cond_2
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 776
    sget v1, Lcom/mifiservice/security/HardwareFeatures;->pendingApChannel:I

    sget v2, Lcom/mifiservice/security/HardwareFeatures;->pendingApBonding:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_3

    goto :goto_0

    :cond_3
    const/4 v3, 0x0

    :goto_0
    invoke-static {v1, v3}, Lcom/mifiservice/security/HardwareFeatures;->applyHostapdChannelAndHt(II)V

    .line 777
    const-string v1, "ndc softap stopap; sleep 1; ndc softap startap"

    invoke-static {v1}, Lcom/mifiservice/security/HardwareFeatures;->runRootCmd(Ljava/lang/String;)V

    .line 779
    :cond_4
    const/4 v1, -0x1

    sput v1, Lcom/mifiservice/security/HardwareFeatures;->pendingApChannel:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 780
    monitor-exit v0

    return-void

    .line 768
    :cond_5
    :goto_1
    monitor-exit v0

    return-void

    .line 762
    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static ensureWcnssStabilityTuning()V
    .locals 5

    .line 922
    sget-boolean v0, Lcom/mifiservice/security/HardwareFeatures;->wcnssTuned:Z

    if-eqz v0, :cond_0

    .line 923
    return-void

    .line 925
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mifiservice/security/HardwareFeatures;->wcnssTuned:Z

    .line 926
    nop

    .line 927
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/misc/wifi/WCNSS_qcom_cfg.ini"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 928
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 931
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

    .line 932
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_2

    .line 933
    invoke-static {v0, v2}, Lcom/mifiservice/security/HardwareFeatures;->copyFileSimple(Ljava/io/File;Ljava/io/File;)V

    .line 935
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

    .line 938
    return-void

    .line 929
    :cond_3
    :goto_0
    return-void
.end method

.method private static getWifiManager()Ljava/lang/Object;
    .locals 4

    .line 509
    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lcom/mifiservice/device/WifiApController;->getInstance()Lcom/mifiservice/device/WifiApController;

    move-result-object v1

    .line 510
    if-nez v1, :cond_0

    return-object v0

    .line 511
    :cond_0
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "mWifiManager"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 512
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 513
    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 514
    :catchall_0
    move-exception v1

    .line 515
    return-object v0
.end method

.method public static handleControl(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 83
    const-class v0, Lcom/mifiservice/security/AuthStore;

    monitor-enter v0

    .line 84
    :try_start_0
    invoke-static {}, Lcom/mifiservice/security/AuthStore;->read()Lorg/json/JSONObject;

    move-result-object v1

    .line 85
    const-string v2, "hardware"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 86
    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v2, :cond_0

    .line 87
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 88
    const-string v5, "txPower"

    const-string v6, "high"

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 89
    const-string v5, "ledNightMode"

    invoke-virtual {v2, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 90
    const-string v5, "adbEnabled"

    invoke-virtual {v2, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 91
    const-string v5, "thermalAutoThrottle"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 93
    :cond_0
    nop

    .line 94
    if-eqz p0, :cond_7

    .line 95
    const-string v5, "txPower"

    invoke-virtual {p0, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 96
    const-string v5, "txPower"

    const-string v6, "high"

    invoke-virtual {p0, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 97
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

    .line 98
    :cond_1
    const-string v6, "txPower"

    invoke-virtual {v2, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 99
    const-string v6, "prevTxPower"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 100
    invoke-static {v5}, Lcom/mifiservice/security/HardwareFeatures;->applyWifiTxPower(Ljava/lang/String;)V

    .line 101
    const/4 v5, 0x1

    goto :goto_0

    .line 104
    :cond_2
    const/4 v5, 0x0

    :goto_0
    const-string v6, "ledNightMode"

    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 105
    const-string v5, "ledNightMode"

    invoke-static {p0, v5, v3}, Lcom/mifiservice/security/HardwareFeatures;->asBool(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result v5

    .line 106
    const-string v6, "ledNightMode"

    invoke-virtual {v2, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 107
    invoke-static {v5}, Lcom/mifiservice/security/HardwareFeatures;->applyLedNightMode(Z)V

    .line 108
    const/4 v5, 0x1

    .line 110
    :cond_3
    const-string v6, "adbEnabled"

    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 111
    const-string v5, "adbEnabled"

    const-string v6, "adbEnabled"

    invoke-static {p0, v6, v3}, Lcom/mifiservice/security/HardwareFeatures;->asBool(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result v6

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 112
    const/4 v5, 0x1

    .line 114
    :cond_4
    const-string v6, "thermalAutoThrottle"

    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 115
    const-string v5, "thermalAutoThrottle"

    const-string v6, "thermalAutoThrottle"

    invoke-static {p0, v6, v4}, Lcom/mifiservice/security/HardwareFeatures;->asBool(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result v6

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 116
    const/4 v5, 0x1

    .line 118
    :cond_5
    const-string v6, "wifiChannel"

    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 119
    const-string v6, "wifiChannel"

    const-string v7, "6"

    invoke-virtual {p0, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 120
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

    .line 121
    :cond_6
    const-string v5, "wifiChannel"

    invoke-virtual {v2, v5, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 122
    invoke-static {p0}, Lcom/mifiservice/security/HardwareFeatures;->applyHostapdChannel(Ljava/lang/String;)V

    .line 123
    const/4 v5, 0x1

    goto :goto_1

    .line 94
    :cond_7
    const/4 v5, 0x0

    .line 127
    :cond_8
    :goto_1
    const-string p0, "throttled"

    invoke-static {v2, p0, v3}, Lcom/mifiservice/security/HardwareFeatures;->asBool(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result p0

    .line 128
    const-string v6, "thermalAutoThrottle"

    invoke-static {v2, v6, v4}, Lcom/mifiservice/security/HardwareFeatures;->asBool(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result v6

    .line 129
    invoke-static {}, Lcom/mifiservice/security/HardwareFeatures;->readThermalSummary()[I

    move-result-object v7

    .line 130
    aget v7, v7, v4

    .line 131
    const/16 v8, 0x3c

    if-eqz v6, :cond_d

    if-lt v7, v8, :cond_d

    .line 132
    const-string p0, "prevTxPower"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_b

    .line 133
    const-string p0, "txPower"

    const-string v3, "high"

    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 134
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

    .line 136
    :cond_b
    const-string p0, "txPower"

    const-string v3, "low"

    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 137
    const-string p0, "throttled"

    invoke-virtual {v2, p0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 138
    const/16 p0, 0x3f

    if-lt v7, p0, :cond_c

    .line 139
    const-string p0, "min"

    invoke-static {p0}, Lcom/mifiservice/security/HardwareFeatures;->applyWifiTxPower(Ljava/lang/String;)V

    .line 140
    invoke-static {v4}, Lcom/mifiservice/security/HardwareFeatures;->applyCpuOnlineCores(I)V

    .line 141
    const p0, 0x30d40

    invoke-static {p0}, Lcom/mifiservice/security/HardwareFeatures;->applyCpuMaxFreqKhz(I)V

    goto :goto_2

    .line 143
    :cond_c
    const-string p0, "low"

    invoke-static {p0}, Lcom/mifiservice/security/HardwareFeatures;->applyWifiTxPower(Ljava/lang/String;)V

    .line 144
    const/4 p0, 0x2

    invoke-static {p0}, Lcom/mifiservice/security/HardwareFeatures;->applyCpuOnlineCores(I)V

    .line 145
    const p0, 0x61a80

    invoke-static {p0}, Lcom/mifiservice/security/HardwareFeatures;->applyCpuMaxFreqKhz(I)V

    .line 147
    :goto_2
    const-string p0, "powersave"

    invoke-static {p0}, Lcom/mifiservice/security/HardwareFeatures;->applyCpuGovernor(Ljava/lang/String;)V

    .line 148
    goto/16 :goto_4

    .line 149
    :cond_d
    const/4 v9, 0x4

    if-eqz v6, :cond_13

    const/16 v6, 0x37

    if-lt v7, v6, :cond_13

    if-ge v7, v8, :cond_13

    .line 150
    const-string v6, "prevTxPower"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_10

    .line 151
    const-string v6, "txPower"

    const-string v7, "high"

    invoke-virtual {v2, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 152
    const-string v7, "prevTxPower"

    const-string v8, "low"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_e

    const-string v8, "medium"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_f

    :cond_e
    const-string v6, "high"

    :cond_f
    invoke-virtual {v2, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 154
    :cond_10
    const-string v6, "medium"

    const-string v7, "txPower"

    const-string v8, ""

    invoke-virtual {v2, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_11

    .line 155
    const-string v5, "txPower"

    const-string v6, "medium"

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 156
    const-string v5, "medium"

    invoke-static {v5}, Lcom/mifiservice/security/HardwareFeatures;->applyWifiTxPower(Ljava/lang/String;)V

    .line 157
    const/4 v5, 0x1

    .line 159
    :cond_11
    if-eqz p0, :cond_12

    .line 160
    const-string p0, "throttled"

    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 161
    invoke-static {v9}, Lcom/mifiservice/security/HardwareFeatures;->applyCpuOnlineCores(I)V

    .line 162
    invoke-static {v1}, Lcom/mifiservice/security/HardwareFeatures;->restoreConfiguredCpu(Lorg/json/JSONObject;)V

    .line 163
    goto :goto_4

    .line 159
    :cond_12
    move v4, v5

    goto :goto_4

    .line 166
    :cond_13
    const-string v6, "prevTxPower"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_14

    .line 167
    const-string v5, "prevTxPower"

    const-string v6, "high"

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 168
    const-string v6, "txPower"

    invoke-virtual {v2, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 169
    const-string v6, "prevTxPower"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 170
    invoke-static {v5}, Lcom/mifiservice/security/HardwareFeatures;->applyWifiTxPower(Ljava/lang/String;)V

    .line 171
    nop

    .line 172
    const/4 v5, 0x1

    goto :goto_3

    :cond_14
    if-eqz p0, :cond_15

    .line 173
    const-string v5, "txPower"

    const-string v6, "high"

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 174
    const-string v5, "high"

    invoke-static {v5}, Lcom/mifiservice/security/HardwareFeatures;->applyWifiTxPower(Ljava/lang/String;)V

    .line 175
    const/4 v5, 0x1

    .line 177
    :cond_15
    :goto_3
    if-eqz p0, :cond_16

    .line 178
    const-string p0, "throttled"

    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 179
    invoke-static {v9}, Lcom/mifiservice/security/HardwareFeatures;->applyCpuOnlineCores(I)V

    .line 180
    invoke-static {v1}, Lcom/mifiservice/security/HardwareFeatures;->restoreConfiguredCpu(Lorg/json/JSONObject;)V

    .line 181
    goto :goto_4

    .line 177
    :cond_16
    move v4, v5

    .line 184
    :goto_4
    if-eqz v4, :cond_17

    .line 185
    const-string p0, "hardware"

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 186
    invoke-static {v1}, Lcom/mifiservice/security/AuthStore;->write(Lorg/json/JSONObject;)Z

    .line 188
    :cond_17
    new-instance p0, Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    monitor-exit v0

    return-object p0

    .line 189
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

    .line 336
    const-class v0, Lcom/mifiservice/security/AuthStore;

    monitor-enter v0

    .line 337
    :try_start_0
    invoke-static {}, Lcom/mifiservice/security/AuthStore;->read()Lorg/json/JSONObject;

    move-result-object v1

    .line 338
    const-string v2, "cpuZram"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 339
    const/16 v3, 0x80

    const/16 v4, 0x3e8

    if-nez v2, :cond_0

    .line 340
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 341
    const-string v5, "governor"

    const-string v6, "ondemand"

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 342
    const-string v5, "maxFreqMhz"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 343
    const-string v5, "zramLimitMB"

    invoke-virtual {v2, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 345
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

    .line 346
    const-string v5, "governor"

    const-string v6, "ondemand"

    invoke-virtual {p0, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 347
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

    .line 348
    :cond_1
    const-string v6, "governor"

    invoke-virtual {v2, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 350
    :cond_2
    const-string v5, "maxFreqMhz"

    invoke-virtual {p0, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 351
    const-string v5, "maxFreqMhz"

    invoke-virtual {p0, v5, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    .line 352
    const/16 v6, 0x190

    if-ge v5, v6, :cond_3

    const/16 v5, 0x190

    .line 353
    :cond_3
    const/16 v6, 0x4b0

    if-le v5, v6, :cond_4

    const/16 v5, 0x4b0

    .line 354
    :cond_4
    const-string v6, "maxFreqMhz"

    invoke-virtual {v2, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 356
    :cond_5
    const-string v5, "zramLimitMB"

    invoke-virtual {p0, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_8

    .line 357
    const-string v5, "zramLimitMB"

    invoke-virtual {p0, v5, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    .line 358
    if-gez p0, :cond_6

    const/4 p0, 0x0

    .line 359
    :cond_6
    const/16 v3, 0x100

    if-le p0, v3, :cond_7

    const/16 p0, 0x100

    .line 360
    :cond_7
    const-string v3, "zramLimitMB"

    invoke-virtual {v2, v3, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 362
    :cond_8
    const-string p0, "cpuZram"

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 363
    invoke-static {v1}, Lcom/mifiservice/security/AuthStore;->write(Lorg/json/JSONObject;)Z

    .line 364
    const-string p0, "hardware"

    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 365
    if-eqz p0, :cond_9

    const-string v1, "throttled"

    invoke-static {p0, v1, v6}, Lcom/mifiservice/security/HardwareFeatures;->asBool(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_a

    .line 366
    :cond_9
    const-string p0, "governor"

    const-string v1, "interactive"

    invoke-virtual {v2, p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/mifiservice/security/HardwareFeatures;->applyCpuGovernor(Ljava/lang/String;)V

    .line 367
    const-string p0, "maxFreqMhz"

    invoke-virtual {v2, p0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    mul-int/lit16 p0, p0, 0x3e8

    invoke-static {p0}, Lcom/mifiservice/security/HardwareFeatures;->applyCpuMaxFreqKhz(I)V

    .line 370
    :cond_a
    new-instance p0, Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 371
    const-string v1, "sysGovernor"

    const-string v3, "/sys/devices/system/cpu/cpu0/cpufreq/scaling_governor"

    const-string v4, "governor"

    const-string v5, "ondemand"

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/mifiservice/security/HardwareFeatures;->readFirstLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 372
    monitor-exit v0

    return-object p0

    .line 373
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

    .line 377
    const-class v0, Lcom/mifiservice/security/AuthStore;

    monitor-enter v0

    .line 378
    :try_start_0
    invoke-static {}, Lcom/mifiservice/security/AuthStore;->read()Lorg/json/JSONObject;

    move-result-object v1

    .line 379
    const-string v2, "ntpSchedule"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 380
    const/4 v3, 0x4

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v2, :cond_0

    .line 381
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 382
    const-string v6, "ntpEnabled"

    invoke-virtual {v2, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 383
    const-string v6, "ntpServer"

    const-string v7, "pool.ntp.org"

    invoke-virtual {v2, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 384
    const-string v6, "autoRebootEnabled"

    invoke-virtual {v2, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 385
    const-string v6, "rebootHour"

    invoke-virtual {v2, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 386
    const-string v6, "lastSyncEpoch"

    const-wide/16 v7, 0x0

    invoke-virtual {v2, v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 388
    :cond_0
    if-nez p0, :cond_1

    const-string v6, "get"

    goto :goto_0

    :cond_1
    const-string v6, "action"

    const-string v7, "get"

    invoke-virtual {p0, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 389
    :goto_0
    const-string v7, "set"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const-wide/16 v8, 0x3e8

    if-eqz v7, :cond_8

    .line 390
    const-string v6, "ntpEnabled"

    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    const-string v6, "ntpEnabled"

    const-string v7, "ntpEnabled"

    invoke-static {p0, v7, v4}, Lcom/mifiservice/security/HardwareFeatures;->asBool(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result v4

    invoke-virtual {v2, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 391
    :cond_2
    const-string v4, "ntpServer"

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 392
    const-string v4, "ntpServer"

    const-string v6, "pool.ntp.org"

    invoke-virtual {p0, v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 393
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_3

    const-string v6, "ntpServer"

    invoke-virtual {v2, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 395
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

    .line 396
    :cond_4
    const-string v4, "rebootHour"

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 397
    const-string v4, "rebootHour"

    invoke-virtual {p0, v4, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    .line 398
    if-gez p0, :cond_5

    goto :goto_1

    :cond_5
    move v5, p0

    .line 399
    :goto_1
    const/16 p0, 0x17

    if-le v5, p0, :cond_6

    const/16 v5, 0x17

    .line 400
    :cond_6
    const-string p0, "rebootHour"

    invoke-virtual {v2, p0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 402
    :cond_7
    const-string p0, "ntpSchedule"

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 403
    invoke-static {v1}, Lcom/mifiservice/security/AuthStore;->write(Lorg/json/JSONObject;)Z

    goto :goto_2

    .line 404
    :cond_8
    const-string p0, "sync"

    invoke-virtual {p0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    .line 405
    const-string p0, "lastSyncEpoch"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    div-long/2addr v3, v8

    invoke-virtual {v2, p0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 406
    const-string p0, "ntpSchedule"

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 407
    invoke-static {v1}, Lcom/mifiservice/security/AuthStore;->write(Lorg/json/JSONObject;)Z

    .line 409
    :cond_9
    :goto_2
    new-instance p0, Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 410
    const-string v1, "deviceEpoch"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    div-long/2addr v2, v8

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 411
    monitor-exit v0

    return-object p0

    .line 412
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

    .line 268
    const-class v0, Lcom/mifiservice/security/AuthStore;

    monitor-enter v0

    .line 269
    :try_start_0
    invoke-static {}, Lcom/mifiservice/security/AuthStore;->read()Lorg/json/JSONObject;

    move-result-object v1

    .line 270
    const-string v2, "repeater"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 271
    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v2, :cond_0

    .line 272
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 273
    const-string v5, "enabled"

    invoke-virtual {v2, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 274
    const-string v5, "ssid"

    const-string v6, ""

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 275
    const-string v5, "security"

    const-string v6, "WPA2"

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 276
    const-string v5, "configured"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 277
    const-string v5, "apPausedBySta"

    invoke-virtual {v2, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 279
    :cond_0
    if-nez p0, :cond_1

    const-string v5, "get"

    goto :goto_0

    :cond_1
    const-string v5, "action"

    const-string v6, "get"

    invoke-virtual {p0, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 280
    :goto_0
    const-string v6, "scan"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 281
    new-instance p0, Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 282
    const-string v1, "scanResults"

    invoke-static {}, Lcom/mifiservice/security/HardwareFeatures;->scanWifiSta()Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 283
    monitor-exit v0

    return-object p0

    .line 285
    :cond_2
    nop

    .line 286
    const-string v6, "set"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    const-string v6, "connect"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 287
    :cond_3
    const-string v5, "enabled"

    invoke-static {p0, v5, v4}, Lcom/mifiservice/security/HardwareFeatures;->asBool(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result v5

    .line 288
    const-string v6, "ssid"

    const-string v7, ""

    invoke-virtual {p0, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 289
    const-string v7, "security"

    const-string v8, "WPA2"

    invoke-virtual {p0, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 290
    const-string v8, "pwd"

    const-string v9, ""

    invoke-virtual {p0, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 291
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

    .line 292
    :goto_1
    const-string v4, "enabled"

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 293
    const-string v4, "ssid"

    invoke-virtual {v2, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 294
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

    .line 295
    const-string v4, "configured"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 296
    const-string v3, "apPausedBySta"

    invoke-virtual {v2, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 297
    const-string v3, "repeater"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 298
    invoke-static {v1}, Lcom/mifiservice/security/AuthStore;->write(Lorg/json/JSONObject;)Z

    .line 299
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

    .line 301
    :cond_8
    new-instance p0, Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 302
    const-string v1, "wifiApplied"

    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 303
    monitor-exit v0

    return-object p0

    .line 304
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

    .line 226
    const-class v0, Lcom/mifiservice/security/AuthStore;

    monitor-enter v0

    .line 227
    :try_start_0
    invoke-static {}, Lcom/mifiservice/security/AuthStore;->read()Lorg/json/JSONObject;

    move-result-object v1

    .line 228
    const-string v2, "smsInbox"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 229
    if-nez v2, :cond_0

    .line 230
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 232
    :cond_0
    if-nez p0, :cond_1

    const-string v3, "list"

    goto :goto_0

    :cond_1
    const-string v3, "action"

    const-string v4, "list"

    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 233
    :goto_0
    const-string v4, "delete"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_4

    .line 234
    const-string v3, "id"

    const-string v4, ""

    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 235
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 236
    nop

    :goto_1
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v5, v4, :cond_3

    .line 237
    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 238
    if-eqz v4, :cond_2

    const-string v6, "id"

    const-string v7, ""

    invoke-virtual {v4, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 239
    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 236
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 242
    :cond_3
    nop

    .line 243
    const-string p0, "smsInbox"

    invoke-virtual {v1, p0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 244
    invoke-static {v1}, Lcom/mifiservice/security/AuthStore;->write(Lorg/json/JSONObject;)Z

    .line 245
    move-object v2, v3

    goto :goto_3

    :cond_4
    const-string v4, "seed"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 246
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 247
    const-string v4, "id"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 248
    const-string v4, "sender"

    const-string v6, "sender"

    const-string v7, "Operator"

    invoke-virtual {p0, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 249
    const-string v4, "body"

    const-string v6, "text"

    const-string v7, ""

    invoke-virtual {p0, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, v4, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 250
    const-string p0, "ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const-wide/16 v8, 0x3e8

    div-long/2addr v6, v8

    invoke-virtual {v3, p0, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 251
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    .line 252
    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 253
    nop

    :goto_2
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v5, v3, :cond_6

    const/16 v3, 0x13

    if-ge v5, v3, :cond_6

    .line 254
    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_5

    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 253
    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 256
    :cond_6
    nop

    .line 257
    const-string v2, "smsInbox"

    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 258
    invoke-static {v1}, Lcom/mifiservice/security/AuthStore;->write(Lorg/json/JSONObject;)Z

    move-object v2, p0

    .line 260
    :cond_7
    :goto_3
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 261
    const-string v1, "messages"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 262
    const-string v1, "count"

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 263
    monitor-exit v0

    return-object p0

    .line 264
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

    .line 51
    const-class v0, Lcom/mifiservice/security/AuthStore;

    monitor-enter v0

    .line 52
    :try_start_0
    invoke-static {}, Lcom/mifiservice/security/AuthStore;->read()Lorg/json/JSONObject;

    move-result-object v1

    .line 53
    const-string v2, "telemetry"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 54
    if-nez v2, :cond_0

    .line 55
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 57
    :cond_0
    if-nez p0, :cond_1

    const-string v3, ""

    goto :goto_0

    :cond_1
    const-string v3, "action"

    const-string v4, ""

    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 58
    :goto_0
    const-string v4, "setBand"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 59
    const-string v3, "band"

    const-string v4, "auto"

    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 60
    invoke-static {p0}, Lcom/mifiservice/security/HardwareFeatures;->isAllowedBand(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 61
    const-string p0, "auto"

    .line 63
    :cond_2
    const-string v3, "band"

    invoke-virtual {v2, v3, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 64
    const-string p0, "telemetry"

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 65
    invoke-static {v1}, Lcom/mifiservice/security/AuthStore;->write(Lorg/json/JSONObject;)Z

    .line 67
    :cond_3
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 68
    const-string v1, "band"

    const-string v3, "band"

    const-string v4, "auto"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 69
    const-string v1, "iface"

    invoke-static {}, Lcom/mifiservice/security/HardwareFeatures;->readIfaceState()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 70
    invoke-static {}, Lcom/mifiservice/security/HardwareFeatures;->readThermalSummary()[I

    move-result-object v1

    .line 71
    const-string v3, "thermalZones"

    const/4 v4, 0x0

    aget v4, v1, v4

    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 72
    const-string v3, "maxTempC"

    const/4 v4, 0x1

    aget v1, v1, v4

    invoke-virtual {p0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 73
    const-string v1, "sinr"

    const-string v3, "sinr"

    const-string v4, "--"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 74
    const-string v1, "rsrp"

    const-string v3, "rsrp"

    const-string v4, "--"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 75
    const-string v1, "rsrq"

    const-string v3, "rsrq"

    const-string v4, "--"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 76
    const-string v1, "pci"

    const-string v3, "pci"

    const-string v4, "--"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 77
    invoke-static {p0}, Lcom/mifiservice/security/HardwareFeatures;->applyLiveTelephonySignals(Lorg/json/JSONObject;)V

    .line 78
    monitor-exit v0

    return-object p0

    .line 79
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

    .line 309
    const-class v0, Lcom/mifiservice/security/AuthStore;

    monitor-enter v0

    .line 310
    :try_start_0
    invoke-static {}, Lcom/mifiservice/security/AuthStore;->read()Lorg/json/JSONObject;

    move-result-object v1

    .line 311
    const-string v2, "ttl"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 312
    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 313
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 314
    const-string v4, "mode"

    const-string v5, "off"

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 315
    const-string v4, "ipv6Hl"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 317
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

    .line 318
    const-string v4, "mode"

    const-string v5, "off"

    invoke-virtual {p0, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 319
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

    .line 320
    :cond_1
    const-string v5, "mode"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 322
    :cond_2
    const-string v4, "ipv6Hl"

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 323
    const-string v4, "ipv6Hl"

    const-string v5, "ipv6Hl"

    invoke-static {p0, v5, v3}, Lcom/mifiservice/security/HardwareFeatures;->asBool(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result p0

    invoke-virtual {v2, v4, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 325
    :cond_3
    const-string p0, "ttl"

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 326
    invoke-static {v1}, Lcom/mifiservice/security/AuthStore;->write(Lorg/json/JSONObject;)Z

    .line 328
    :cond_4
    const-string p0, "mode"

    const-string v1, "off"

    invoke-virtual {v2, p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 329
    new-instance v1, Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 330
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

    .line 331
    monitor-exit v0

    return-object v1

    .line 332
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

    .line 416
    const-class v0, Lcom/mifiservice/security/AuthStore;

    monitor-enter v0

    .line 417
    :try_start_0
    invoke-static {}, Lcom/mifiservice/security/AuthStore;->read()Lorg/json/JSONObject;

    move-result-object v1

    .line 418
    const-string v2, "usbGadget"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 419
    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 420
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 421
    const-string v4, "usbMode"

    const-string v5, "rndis"

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 422
    const-string v4, "usbOnlyLowHeat"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 424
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

    .line 425
    const-string v4, "usbMode"

    const-string v5, "rndis"

    invoke-virtual {p0, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 426
    const-string v5, "rndis"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, "ecm"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 427
    :cond_1
    const-string v5, "usbMode"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 429
    :cond_2
    const-string v4, "usbOnlyLowHeat"

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 430
    const-string v4, "usbOnlyLowHeat"

    const-string v5, "usbOnlyLowHeat"

    invoke-static {p0, v5, v3}, Lcom/mifiservice/security/HardwareFeatures;->asBool(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result p0

    invoke-virtual {v2, v4, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 432
    :cond_3
    const-string p0, "usbGadget"

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 433
    invoke-static {v1}, Lcom/mifiservice/security/AuthStore;->write(Lorg/json/JSONObject;)Z

    .line 435
    :cond_4
    new-instance p0, Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 436
    const-string v1, "/sys/class/net/usb0/operstate"

    const-string v2, ""

    invoke-static {v1, v2}, Lcom/mifiservice/security/HardwareFeatures;->readFirstLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 437
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_5

    const-string v1, "/sys/class/net/rndis0/operstate"

    const-string v2, "standby"

    invoke-static {v1, v2}, Lcom/mifiservice/security/HardwareFeatures;->readFirstLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 438
    :cond_5
    const-string v2, "usbIfaceState"

    invoke-virtual {p0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 439
    monitor-exit v0

    return-object p0

    .line 440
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

    .line 193
    const-class v0, Lcom/mifiservice/security/AuthStore;

    monitor-enter v0

    .line 194
    :try_start_0
    invoke-static {}, Lcom/mifiservice/security/AuthStore;->read()Lorg/json/JSONObject;

    move-result-object v1

    .line 195
    const-string v2, "watchdog"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 196
    const/16 v3, 0x78

    const/4 v4, 0x1

    if-nez v2, :cond_0

    .line 197
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 198
    const-string v5, "enabled"

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 199
    const-string v5, "intervalSec"

    invoke-virtual {v2, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 200
    const-string v5, "stallCount"

    const/4 v6, 0x0

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 201
    const-string v5, "lastCheckEpoch"

    const-wide/16 v6, 0x0

    invoke-virtual {v2, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 202
    const-string v5, "lastRecoveryEpoch"

    invoke-virtual {v2, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 203
    const-string v5, "status"

    const-string v6, "ready"

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 205
    :cond_0
    if-nez p0, :cond_1

    const-string v5, ""

    goto :goto_0

    :cond_1
    const-string v5, "action"

    const-string v6, ""

    invoke-virtual {p0, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 206
    :goto_0
    const-string v6, "set"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 207
    const-string v5, "enabled"

    invoke-virtual {p0, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 208
    const-string v5, "enabled"

    const-string v6, "enabled"

    invoke-static {p0, v6, v4}, Lcom/mifiservice/security/HardwareFeatures;->asBool(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result v4

    invoke-virtual {v2, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 210
    :cond_2
    const-string v4, "intervalSec"

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 211
    const-string v4, "intervalSec"

    invoke-virtual {p0, v4, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    .line 212
    const/16 v3, 0x1e

    if-ge p0, v3, :cond_3

    const/16 p0, 0x1e

    .line 213
    :cond_3
    const/16 v3, 0x258

    if-le p0, v3, :cond_4

    const/16 p0, 0x258

    .line 214
    :cond_4
    const-string v3, "intervalSec"

    invoke-virtual {v2, v3, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 215
    goto :goto_1

    .line 216
    :cond_5
    const-string p0, "probe"

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    .line 217
    invoke-static {v2}, Lcom/mifiservice/security/HardwareFeatures;->runWatchdogProbe(Lorg/json/JSONObject;)V

    .line 219
    :cond_6
    :goto_1
    const-string p0, "watchdog"

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 220
    invoke-static {v1}, Lcom/mifiservice/security/AuthStore;->write(Lorg/json/JSONObject;)Z

    .line 221
    new-instance p0, Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    monitor-exit v0

    return-object p0

    .line 222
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

    .line 444
    const-class v0, Lcom/mifiservice/security/AuthStore;

    monitor-enter v0

    .line 445
    :try_start_0
    invoke-static {}, Lcom/mifiservice/security/AuthStore;->read()Lorg/json/JSONObject;

    move-result-object v1

    .line 446
    const-string v2, "wol"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 447
    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 448
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 449
    const-string v4, "lastMac"

    const-string v5, ""

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 450
    const-string v4, "sentCount"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 451
    const-string v4, "lastSentEpoch"

    const-wide/16 v5, 0x0

    invoke-virtual {v2, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 453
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

    .line 454
    const-string v4, "mac"

    const-string v5, ""

    invoke-virtual {p0, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    .line 455
    invoke-static {p0}, Lcom/mifiservice/security/Validator;->isMac(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 456
    invoke-static {p0}, Lcom/mifiservice/security/HardwareFeatures;->sendMagicPacket(Ljava/lang/String;)V

    .line 457
    const-string v4, "lastMac"

    invoke-virtual {v2, v4, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 458
    const-string p0, "sentCount"

    const-string v4, "sentCount"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 459
    const-string p0, "lastSentEpoch"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5

    invoke-virtual {v2, p0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 460
    const-string p0, "wol"

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 461
    invoke-static {v1}, Lcom/mifiservice/security/AuthStore;->write(Lorg/json/JSONObject;)Z

    .line 464
    :cond_1
    new-instance p0, Lorg/json/JSONObject;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    monitor-exit v0

    return-object p0

    .line 465
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static isAllowedBand(Ljava/lang/String;)Z
    .locals 4

    .line 598
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    sget-object v2, Lcom/mifiservice/security/HardwareFeatures;->BANDS:[Ljava/lang/String;

    array-length v3, v2

    if-ge v1, v3, :cond_1

    .line 599
    aget-object v2, v2, v1

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p0, 0x1

    return p0

    .line 598
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 601
    :cond_1
    return v0
.end method

.method private static parseIntSafe(Ljava/lang/String;I)I
    .locals 0

    .line 1044
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 1045
    :catch_0
    move-exception p0

    .line 1046
    return p1
.end method

.method public static prepareAutoChannel(Landroid/net/wifi/WifiManager;)V
    .locals 15

    .line 681
    sget-boolean v0, Lcom/mifiservice/security/HardwareFeatures;->autoChannelDone:Z

    if-nez v0, :cond_f

    if-nez p0, :cond_0

    goto/16 :goto_b

    .line 684
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mifiservice/security/HardwareFeatures;->autoChannelDone:Z

    .line 686
    :try_start_0
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v1

    .line 687
    const/4 v2, 0x0

    if-nez v1, :cond_2

    .line 688
    invoke-virtual {p0, v0}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    .line 689
    const/4 v1, 0x0

    :goto_0
    const/16 v3, 0xc

    if-ge v1, v3, :cond_2

    .line 690
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    .line 691
    :cond_1
    const-wide/16 v3, 0xfa

    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    .line 689
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 694
    :cond_2
    :goto_1
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->startScan()Z

    .line 695
    nop

    .line 696
    const/4 v1, 0x0

    const/4 v3, 0x0

    :goto_2
    const/16 v4, 0xe

    if-ge v3, v4, :cond_4

    .line 697
    const-wide/16 v4, 0x12c

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    .line 698
    invoke-virtual {p0}, Landroid/net/wifi/WifiManager;->getScanResults()Ljava/util/List;

    move-result-object v1

    .line 699
    if-eqz v1, :cond_3

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    .line 700
    goto :goto_3

    .line 696
    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 704
    :cond_4
    :goto_3
    const/4 p0, 0x6

    const/16 v3, 0xb

    filled-new-array {v0, p0, v3}, [I

    move-result-object p0

    .line 705
    filled-new-array {v2, v2, v2}, [I

    move-result-object v3

    .line 706
    filled-new-array {v2, v2, v2}, [I

    move-result-object v4

    .line 707
    nop

    .line 709
    const/4 v5, 0x4

    const/4 v6, 0x3

    if-eqz v1, :cond_8

    .line 710
    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_4
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v9

    if-ge v7, v9, :cond_9

    .line 711
    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/net/wifi/ScanResult;

    .line 712
    if-eqz v9, :cond_7

    iget v10, v9, Landroid/net/wifi/ScanResult;->frequency:I

    const/16 v11, 0x960

    if-lt v10, v11, :cond_7

    iget v10, v9, Landroid/net/wifi/ScanResult;->frequency:I

    const/16 v11, 0x9b5

    if-le v10, v11, :cond_5

    .line 713
    goto :goto_6

    .line 715
    :cond_5
    add-int/lit8 v8, v8, 0x1

    .line 716
    iget v10, v9, Landroid/net/wifi/ScanResult;->frequency:I

    add-int/lit16 v10, v10, -0x967

    const/4 v11, 0x5

    div-int/2addr v10, v11

    .line 717
    iget v12, v9, Landroid/net/wifi/ScanResult;->level:I

    add-int/lit8 v12, v12, 0x64

    invoke-static {v11, v12}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 718
    const/4 v12, 0x0

    :goto_5
    if-ge v12, v6, :cond_7

    .line 719
    aget v13, p0, v12

    sub-int v13, v10, v13

    invoke-static {v13}, Ljava/lang/Math;->abs(I)I

    move-result v13

    .line 720
    if-gt v13, v5, :cond_6

    .line 721
    aget v14, v3, v12

    rsub-int/lit8 v13, v13, 0x5

    mul-int v13, v13, v11

    add-int/2addr v14, v13

    aput v14, v3, v12

    .line 722
    iget v13, v9, Landroid/net/wifi/ScanResult;->level:I

    const/16 v14, -0x4b

    if-lt v13, v14, :cond_6

    .line 723
    aget v13, v4, v12

    add-int/2addr v13, v0

    aput v13, v4, v12

    .line 718
    :cond_6
    add-int/lit8 v12, v12, 0x1

    goto :goto_5

    .line 710
    :cond_7
    :goto_6
    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    .line 709
    :cond_8
    const/4 v8, 0x0

    .line 730
    :cond_9
    nop

    .line 731
    const/4 v1, 0x1

    const/4 v7, 0x0

    :goto_7
    if-ge v1, v6, :cond_b

    .line 732
    aget v9, v3, v1

    aget v10, v3, v7

    if-ge v9, v10, :cond_a

    .line 733
    move v7, v1

    .line 731
    :cond_a
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 736
    :cond_b
    aget p0, p0, v7

    .line 737
    if-gt v8, v5, :cond_c

    aget v1, v4, v7

    if-nez v1, :cond_c

    const/4 v1, 0x1

    goto :goto_8

    :cond_c
    const/4 v1, 0x0

    .line 739
    :goto_8
    sput p0, Lcom/mifiservice/security/HardwareFeatures;->pendingApChannel:I

    .line 740
    sput v1, Lcom/mifiservice/security/HardwareFeatures;->pendingApBonding:I

    .line 741
    invoke-static {v1}, Lcom/mifiservice/security/HardwareFeatures;->applyWcnssBonding(I)V

    .line 742
    invoke-static {p0, v1}, Lcom/mifiservice/security/HardwareFeatures;->applyHostapdChannelAndHt(II)V

    .line 744
    const-class v3, Lcom/mifiservice/security/AuthStore;

    monitor-enter v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 745
    :try_start_1
    invoke-static {}, Lcom/mifiservice/security/AuthStore;->read()Lorg/json/JSONObject;

    move-result-object v4

    .line 746
    const-string v5, "hardware"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 747
    if-nez v5, :cond_d

    .line 748
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 750
    :cond_d
    const-string v6, "wifiChannel"

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 751
    const-string v6, "channelBonding"

    if-ne v1, v0, :cond_e

    goto :goto_9

    :cond_e
    const/4 v0, 0x0

    :goto_9
    invoke-virtual {v5, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 752
    const-string v0, "nearbyWifiCount"

    invoke-virtual {v5, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 753
    const-string v0, "hardware"

    invoke-virtual {v4, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 754
    invoke-static {v4}, Lcom/mifiservice/security/AuthStore;->write(Lorg/json/JSONObject;)Z

    .line 755
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 756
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

    .line 759
    goto :goto_a

    .line 755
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

    .line 757
    :catchall_1
    move-exception p0

    .line 758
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

    .line 760
    :goto_a
    return-void

    .line 682
    :cond_f
    :goto_b
    return-void
.end method

.method private static readFirstLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 492
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 493
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_4

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_5

    .line 494
    :cond_0
    nop

    .line 496
    const/4 p0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 497
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    .line 498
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

    .line 502
    :cond_1
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 498
    :goto_0
    return-object p1

    .line 502
    :catchall_0
    move-exception p0

    goto :goto_1

    .line 499
    :catch_1
    move-exception p0

    move-object p0, v1

    goto :goto_3

    .line 502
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

    .line 503
    :cond_2
    :goto_2
    throw p0

    .line 499
    :catch_3
    move-exception v0

    .line 500
    :goto_3
    nop

    .line 502
    if-eqz p0, :cond_3

    :try_start_4
    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_4

    :catch_4
    move-exception p0

    .line 500
    :cond_3
    :goto_4
    return-object p1

    .line 493
    :cond_4
    :goto_5
    return-object p1
.end method

.method private static readIfaceState()Ljava/lang/String;
    .locals 6

    .line 605
    const-string v0, "eth0"

    const-string v1, "wlan0"

    const-string v2, "rmnet0"

    const-string v3, "rmnet_data0"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 606
    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_3

    .line 607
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

    .line 608
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->canRead()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 609
    nop

    .line 611
    const/4 v3, 0x0

    :try_start_0
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/FileReader;

    invoke-direct {v5, v2}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 612
    :try_start_1
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    .line 613
    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_0

    .line 614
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

    .line 618
    :try_start_2
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 614
    :goto_1
    return-object v0

    .line 618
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

    .line 616
    :catch_2
    move-exception v2

    move-object v3, v4

    goto :goto_4

    .line 618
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

    .line 619
    :cond_1
    :goto_3
    throw v0

    .line 616
    :catch_4
    move-exception v2

    .line 618
    :goto_4
    if-eqz v3, :cond_2

    :try_start_5
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    .line 606
    :cond_2
    :goto_5
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 622
    :cond_3
    const-string v0, "unknown"

    return-object v0
.end method

.method private static readMatchingLine(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 818
    nop

    .line 820
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, p0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 822
    :cond_0
    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 823
    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_0

    .line 824
    nop

    .line 829
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 824
    :goto_0
    return-object p0

    .line 829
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

    .line 827
    :catch_2
    move-exception p0

    goto :goto_3

    .line 829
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

    .line 830
    :cond_2
    :goto_2
    throw p0

    .line 827
    :catch_4
    move-exception p0

    move-object v1, v0

    .line 829
    :goto_3
    if-eqz v1, :cond_3

    :try_start_5
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    .line 831
    :cond_3
    :goto_4
    return-object v0
.end method

.method private static readTempC(Ljava/io/File;)I
    .locals 2

    .line 626
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    const-string v0, ""

    invoke-static {p0, v0}, Lcom/mifiservice/security/HardwareFeatures;->readFirstLine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 627
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    .line 629
    :cond_0
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    .line 630
    const/16 v0, 0x3e8

    if-le p0, v0, :cond_1

    div-int/lit16 p0, p0, 0x3e8
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return p0

    .line 631
    :catch_0
    move-exception p0

    .line 632
    return v1
.end method

.method private static readThermalSummary()[I
    .locals 6

    .line 637
    nop

    .line 638
    nop

    .line 639
    const/4 v0, 0x0

    const/4 v1, -0x1

    const/4 v1, 0x0

    const/4 v2, -0x1

    :goto_0
    const/16 v3, 0xa

    if-ge v0, v3, :cond_1

    .line 640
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

    .line 641
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Ljava/io/File;->canRead()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 642
    invoke-static {v3}, Lcom/mifiservice/security/HardwareFeatures;->readTempC(Ljava/io/File;)I

    move-result v3

    .line 643
    if-ltz v3, :cond_0

    .line 644
    add-int/lit8 v1, v1, 0x1

    .line 645
    if-le v3, v2, :cond_0

    move v2, v3

    .line 639
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 649
    :cond_1
    filled-new-array {v1, v2}, [I

    move-result-object v0

    return-object v0
.end method

.method private static replaceConfigLines(Ljava/io/File;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 8

    .line 970
    nop

    .line 971
    nop

    .line 973
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, p0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_5
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 974
    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 976
    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 977
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_3

    .line 978
    nop

    .line 979
    const/4 v6, 0x0

    :goto_1
    array-length v7, p1

    if-ge v6, v7, :cond_2

    .line 980
    aget-object v7, p1, v6

    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 981
    aget-object v6, p2, v6

    .line 982
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 983
    const/4 v4, 0x1

    move-object v5, v6

    goto :goto_2

    .line 982
    :cond_0
    move-object v5, v6

    goto :goto_2

    .line 979
    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 988
    :cond_2
    :goto_2
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v6, 0xa

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 989
    goto :goto_0

    .line 990
    :cond_3
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 991
    nop

    .line 992
    if-eqz v4, :cond_4

    .line 993
    :try_start_2
    new-instance p1, Ljava/io/File;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, ".tmp"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 994
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, p1, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_5
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 995
    :try_start_3
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/FileOutputStream;->write([B)V

    .line 996
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->flush()V

    .line 997
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 998
    nop

    .line 999
    :try_start_4
    invoke-virtual {p1, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p2

    if-nez p2, :cond_4

    .line 1000
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, p0, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_5
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 1001
    :try_start_5
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/FileOutputStream;->write([B)V

    .line 1002
    invoke-virtual {p1}, Ljava/io/File;->delete()Z
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    move-object v0, p2

    goto :goto_3

    .line 1007
    :catchall_0
    move-exception p0

    goto :goto_4

    .line 1005
    :catch_0
    move-exception p0

    goto :goto_7

    .line 1007
    :cond_4
    :goto_3
    nop

    .line 1008
    if-eqz v0, :cond_8

    :try_start_6
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    goto :goto_9

    :catch_1
    move-exception p0

    goto :goto_9

    .line 1007
    :catchall_1
    move-exception p0

    move-object p2, v0

    move-object v0, v1

    goto :goto_4

    .line 1005
    :catch_2
    move-exception p0

    move-object p2, v0

    move-object v0, v1

    goto :goto_7

    .line 1007
    :catchall_2
    move-exception p0

    move-object p2, v0

    :goto_4
    if-eqz v0, :cond_5

    :try_start_7
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3

    goto :goto_5

    :catch_3
    move-exception p1

    .line 1008
    :cond_5
    :goto_5
    if-eqz p2, :cond_6

    :try_start_8
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_4

    goto :goto_6

    :catch_4
    move-exception p1

    .line 1009
    :cond_6
    :goto_6
    throw p0

    .line 1005
    :catch_5
    move-exception p0

    move-object p2, v0

    .line 1007
    :goto_7
    if-eqz v0, :cond_7

    :try_start_9
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_6

    goto :goto_8

    :catch_6
    move-exception p0

    .line 1008
    :cond_7
    :goto_8
    if-eqz p2, :cond_8

    :try_start_a
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_1

    .line 1010
    :cond_8
    :goto_9
    return-void
.end method

.method private static restoreConfiguredCpu(Lorg/json/JSONObject;)V
    .locals 3

    .line 1085
    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const-string v0, "cpuZram"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 1086
    :goto_0
    const-string v0, "interactive"

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    const-string v1, "governor"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1087
    :goto_1
    const/16 v1, 0x320

    if-nez p0, :cond_2

    goto :goto_2

    :cond_2
    const-string v2, "maxFreqMhz"

    invoke-virtual {p0, v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    .line 1088
    :goto_2
    invoke-static {v0}, Lcom/mifiservice/security/HardwareFeatures;->applyCpuGovernor(Ljava/lang/String;)V

    .line 1089
    mul-int/lit16 v1, v1, 0x3e8

    invoke-static {v1}, Lcom/mifiservice/security/HardwareFeatures;->applyCpuMaxFreqKhz(I)V

    .line 1090
    return-void
.end method

.method private static runRootCmd(Ljava/lang/String;)V
    .locals 3

    .line 1178
    new-instance v0, Ljava/io/File;

    const-string v1, "/system/xbin/su"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const-string v1, "-c"

    if-nez v0, :cond_1

    new-instance v0, Ljava/io/File;

    const-string v2, "/system/bin/su"

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1180
    :cond_0
    const-string v0, "sh"

    filled-new-array {v0, v1, p0}, [Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 1179
    :cond_1
    :goto_0
    const-string v0, "su"

    filled-new-array {v0, v1, p0}, [Ljava/lang/String;

    move-result-object p0

    .line 1181
    :goto_1
    nop

    .line 1183
    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v0

    .line 1184
    const-wide/16 v1, 0x7d0

    invoke-static {v0, v1, v2}, Lcom/mifiservice/security/HardwareFeatures;->waitWithTimeout(Ljava/lang/Process;J)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1187
    if-eqz v0, :cond_3

    .line 1188
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    :catch_0
    move-exception p0

    goto :goto_3

    .line 1187
    :catchall_0
    move-exception p0

    if-eqz v0, :cond_2

    .line 1188
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    :catch_1
    move-exception v0

    .line 1190
    :cond_2
    :goto_2
    throw p0

    .line 1185
    :catch_2
    move-exception p0

    .line 1187
    if-eqz v0, :cond_3

    .line 1188
    :try_start_3
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 1191
    :cond_3
    :goto_3
    return-void
.end method

.method private static runRootCmdOut(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 1065
    nop

    .line 1066
    nop

    .line 1067
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1069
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

    .line 1070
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

    .line 1072
    :goto_0
    :try_start_2
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1073
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v3, 0xa

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1075
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1078
    :try_start_3
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 1079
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

    .line 1078
    :catchall_0
    move-exception v0

    move-object v1, v2

    goto :goto_2

    .line 1076
    :catch_2
    move-exception v1

    move-object v1, v2

    goto :goto_5

    .line 1078
    :catchall_1
    move-exception v0

    goto :goto_2

    .line 1076
    :catch_3
    move-exception v2

    goto :goto_5

    .line 1078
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

    .line 1079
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

    .line 1080
    :cond_2
    :goto_4
    throw v0

    .line 1076
    :catch_6
    move-exception p0

    move-object p0, v1

    .line 1078
    :goto_5
    if-eqz v1, :cond_3

    :try_start_7
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_7

    goto :goto_6

    :catch_7
    move-exception v1

    .line 1079
    :cond_3
    :goto_6
    if-eqz p0, :cond_4

    :try_start_8
    invoke-virtual {p0}, Ljava/lang/Process;->destroy()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1

    .line 1081
    :cond_4
    :goto_7
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static runRootPing(Ljava/lang/String;)Z
    .locals 7

    .line 1051
    nop

    .line 1053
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

    .line 1054
    invoke-virtual {v1}, Ljava/lang/Process;->waitFor()I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_0

    const/4 v0, 0x1

    .line 1058
    :cond_0
    if-eqz v1, :cond_1

    .line 1059
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 1054
    :cond_1
    :goto_0
    return v0

    .line 1058
    :catchall_0
    move-exception p0

    if-eqz v1, :cond_2

    .line 1059
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 1061
    :cond_2
    :goto_1
    throw p0

    .line 1055
    :catch_2
    move-exception p0

    .line 1056
    nop

    .line 1058
    if-eqz v1, :cond_3

    .line 1059
    :try_start_3
    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_2

    :catch_3
    move-exception p0

    .line 1056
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

    .line 878
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    .line 879
    const-string v2, "lastCheckEpoch"

    invoke-virtual {p0, v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 880
    const-string v2, "enabled"

    const/4 v3, 0x1

    invoke-static {p0, v2, v3}, Lcom/mifiservice/security/HardwareFeatures;->asBool(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    move-result v2

    .line 881
    invoke-static {}, Lcom/mifiservice/security/HardwareFeatures;->ensureBridgeAndApHealth()V

    .line 882
    const-string v4, "dumpsys telephony.registry"

    invoke-static {v4}, Lcom/mifiservice/security/HardwareFeatures;->runRootCmdOut(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 883
    const-string v5, "mDataConnectionPossible=true"

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    const/4 v6, 0x0

    if-ltz v5, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    .line 884
    :goto_0
    const-string v7, "mDataConnectionState=2"

    invoke-virtual {v4, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    if-ltz v4, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    .line 885
    :goto_1
    invoke-static {}, Lcom/mifiservice/security/HardwareFeatures;->readIfaceState()Ljava/lang/String;

    move-result-object v7

    .line 886
    const-string v8, "status"

    if-nez v5, :cond_2

    if-nez v4, :cond_2

    const-string v4, ":up"

    invoke-virtual {v7, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    if-gez v4, :cond_2

    .line 887
    sput v6, Lcom/mifiservice/security/HardwareFeatures;->consecutiveDataFails:I

    .line 888
    const-string v0, "standby-no-sim"

    invoke-virtual {p0, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 889
    return-void

    .line 891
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

    .line 892
    :goto_3
    if-eqz v4, :cond_5

    .line 893
    sput v6, Lcom/mifiservice/security/HardwareFeatures;->consecutiveDataFails:I

    .line 894
    const-string v0, "healthy"

    invoke-virtual {p0, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 895
    return-void

    .line 897
    :cond_5
    sget v4, Lcom/mifiservice/security/HardwareFeatures;->consecutiveDataFails:I

    add-int/2addr v4, v3

    sput v4, Lcom/mifiservice/security/HardwareFeatures;->consecutiveDataFails:I

    .line 898
    if-nez v2, :cond_6

    .line 899
    const-string v0, "stalled"

    invoke-virtual {p0, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 900
    return-void

    .line 902
    :cond_6
    const-string v2, "stallCount"

    invoke-virtual {p0, v2, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    add-int/2addr v4, v3

    invoke-virtual {p0, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 903
    const-string v2, "lastRecoveryEpoch"

    invoke-virtual {p0, v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 904
    sget v0, Lcom/mifiservice/security/HardwareFeatures;->consecutiveDataFails:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_7

    .line 905
    const-string v0, "killall rild"

    invoke-static {v0}, Lcom/mifiservice/security/HardwareFeatures;->runRootCmd(Ljava/lang/String;)V

    .line 906
    sput v6, Lcom/mifiservice/security/HardwareFeatures;->consecutiveDataFails:I

    .line 907
    const-string v0, "recovered-rild"

    invoke-virtual {p0, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_4

    .line 909
    :cond_7
    const-string v0, "svc data disable; sleep 2; svc data enable"

    invoke-static {v0}, Lcom/mifiservice/security/HardwareFeatures;->runRootCmd(Ljava/lang/String;)V

    .line 910
    const-string v0, "recovered-data"

    invoke-virtual {p0, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 912
    :goto_4
    return-void
.end method

.method private static scanWifiSta()Lorg/json/JSONArray;
    .locals 10

    .line 532
    const-string v0, "level"

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 534
    :try_start_0
    invoke-static {}, Lcom/mifiservice/security/HardwareFeatures;->getWifiManager()Ljava/lang/Object;

    move-result-object v2

    .line 535
    if-nez v2, :cond_0

    return-object v1

    .line 536
    :cond_0
    const/4 v3, 0x0

    invoke-static {v3}, Lcom/mifiservice/security/HardwareFeatures;->setApEnabledSafe(Z)V

    .line 537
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

    .line 538
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "startScan"

    new-array v6, v3, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v5, v3, [Ljava/lang/Object;

    invoke-virtual {v4, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 539
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "getScanResults"

    new-array v6, v3, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v5, v3, [Ljava/lang/Object;

    invoke-virtual {v4, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 540
    instance-of v4, v2, Ljava/util/List;

    if-eqz v4, :cond_6

    .line 541
    check-cast v2, Ljava/util/List;

    .line 542
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 543
    nop

    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :cond_6

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    const/16 v6, 0x14

    if-ge v5, v6, :cond_6

    .line 544
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    .line 545
    if-nez v5, :cond_1

    goto :goto_2

    .line 546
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

    .line 547
    if-eqz v6, :cond_5

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-eqz v7, :cond_5

    invoke-virtual {v4, v6}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_2

    .line 548
    :cond_2
    invoke-virtual {v4, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 549
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v7

    .line 550
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    const-string v9, "capabilities"

    invoke-virtual {v8, v9}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 551
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 552
    const-string v9, "ssid"

    invoke-virtual {v8, v9, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 553
    invoke-virtual {v8, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 554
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

    .line 555
    invoke-virtual {v1, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 543
    :cond_5
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 559
    :cond_6
    goto :goto_3

    .line 558
    :catchall_0
    move-exception v0

    .line 560
    :goto_3
    return-object v1
.end method

.method private static sendMagicPacket(Ljava/lang/String;)V
    .locals 7

    .line 469
    nop

    .line 471
    const/4 v0, 0x0

    :try_start_0
    const-string v1, ":"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 472
    const/4 v1, 0x6

    new-array v2, v1, [B

    .line 473
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_0

    .line 474
    aget-object v5, p0, v4

    const/16 v6, 0x10

    invoke-static {v5, v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v5

    int-to-byte v5, v5

    aput-byte v5, v2, v4

    .line 473
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 476
    :cond_0
    const/16 p0, 0x66

    new-array v4, p0, [B

    .line 477
    const/4 v5, 0x0

    :goto_1
    if-ge v5, v1, :cond_1

    const/4 v6, -0x1

    aput-byte v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 478
    :cond_1
    const/4 v5, 0x6

    :goto_2
    if-ge v5, p0, :cond_2

    .line 479
    invoke-static {v2, v3, v4, v5, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 478
    add-int/lit8 v5, v5, 0x6

    goto :goto_2

    .line 481
    :cond_2
    new-instance v1, Ljava/net/DatagramSocket;

    invoke-direct {v1}, Ljava/net/DatagramSocket;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 482
    const/4 v0, 0x1

    :try_start_1
    invoke-virtual {v1, v0}, Ljava/net/DatagramSocket;->setBroadcast(Z)V

    .line 483
    new-instance v0, Ljava/net/DatagramPacket;

    const-string v2, "255.255.255.255"

    invoke-static {v2}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v2

    const/16 v3, 0x9

    invoke-direct {v0, v4, p0, v2, v3}, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V

    .line 484
    invoke-virtual {v1, v0}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 487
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

    .line 485
    :catch_1
    move-exception p0

    move-object v0, v1

    goto :goto_5

    .line 487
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

    .line 488
    :cond_3
    :goto_4
    throw p0

    .line 485
    :catch_3
    move-exception p0

    .line 487
    :goto_5
    if-eqz v0, :cond_4

    :try_start_4
    invoke-virtual {v0}, Ljava/net/DatagramSocket;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 489
    :cond_4
    :goto_6
    return-void
.end method

.method private static setApEnabledSafe(Z)V
    .locals 9

    .line 521
    :try_start_0
    invoke-static {}, Lcom/mifiservice/device/WifiApController;->getInstance()Lcom/mifiservice/device/WifiApController;

    move-result-object v0

    .line 522
    if-nez v0, :cond_0

    return-void

    .line 523
    :cond_0
    if-eqz p0, :cond_1

    invoke-virtual {v0}, Lcom/mifiservice/device/WifiApController;->getWifiApConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 524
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

    .line 526
    new-array v3, v4, [Ljava/lang/Object;

    aput-object v1, v3, v7

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    aput-object p0, v3, v8

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 528
    goto :goto_1

    .line 527
    :catchall_0
    move-exception p0

    .line 529
    :goto_1
    return-void
.end method

.method private static waitWithTimeout(Ljava/lang/Process;J)Z
    .locals 3

    .line 1194
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p1

    .line 1195
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    cmp-long v2, p1, v0

    if-gez v2, :cond_0

    .line 1197
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Process;->exitValue()I
    :try_end_0
    .catch Ljava/lang/IllegalThreadStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1198
    const/4 p0, 0x1

    return p0

    .line 1199
    :catch_0
    move-exception p1

    .line 1200
    const-wide/16 p1, 0x32

    :try_start_1
    invoke-static {p1, p2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    .line 1201
    goto :goto_0

    .line 1200
    :catch_1
    move-exception p1

    .line 1203
    :cond_0
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Process;->destroy()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_1

    :catch_2
    move-exception p0

    .line 1204
    :goto_1
    const/4 p0, 0x0

    return p0
.end method

.method private static writeSysfsDirect(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    .line 1161
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1162
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    const/4 v1, 0x0

    if-eqz p0, :cond_3

    invoke-virtual {v0}, Ljava/io/File;->canWrite()Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_5

    .line 1165
    :cond_0
    nop

    .line 1167
    const/4 p0, 0x0

    :try_start_0
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1168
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

    .line 1169
    nop

    .line 1173
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 1169
    :goto_0
    const/4 p0, 0x1

    return p0

    .line 1173
    :catchall_0
    move-exception p0

    goto :goto_1

    .line 1170
    :catch_1
    move-exception p0

    move-object p0, v2

    goto :goto_3

    .line 1173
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

    .line 1174
    :cond_1
    :goto_2
    throw p0

    .line 1170
    :catch_3
    move-exception p1

    .line 1171
    :goto_3
    nop

    .line 1173
    if-eqz p0, :cond_2

    :try_start_4
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_4

    :catch_4
    move-exception p0

    .line 1171
    :cond_2
    :goto_4
    return v1

    .line 1163
    :cond_3
    :goto_5
    return v1
.end method
