.class public final Lcom/mifiservice/security/DeviceHealth;
.super Ljava/lang/Object;
.source "DeviceHealth.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static close(Ljava/io/BufferedReader;)V
    .locals 0
    .param p0, "reader"    # Ljava/io/BufferedReader;

    .line 170
    if-eqz p0, :cond_0

    .line 172
    :try_start_0
    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 175
    goto :goto_0

    .line 173
    :catch_0
    move-exception p0

    .line 177
    :cond_0
    :goto_0
    return-void
.end method

.method private static findThermalFile()Ljava/io/File;
    .locals 4

    .line 45
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    const/16 v1, 0xa

    if-ge v0, v1, :cond_1

    .line 46
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "/sys/class/thermal/thermal_zone"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "/temp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 47
    .local v1, "candidate":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->canRead()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 48
    return-object v1

    .line 45
    .end local v1    # "candidate":Ljava/io/File;
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 51
    .end local v0    # "i":I
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private static parseKb(Ljava/lang/String;)J
    .locals 4
    .param p0, "line"    # Ljava/lang/String;

    .line 146
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\\s+"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 147
    .local v0, "tokens":[Ljava/lang/String;
    array-length v1, v0

    const/4 v2, 0x2

    const-wide/16 v3, 0x0

    if-ge v1, v2, :cond_0

    .line 148
    return-wide v3

    .line 151
    :cond_0
    const/4 v1, 0x1

    :try_start_0
    aget-object v1, v0, v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v1

    .line 152
    :catch_0
    move-exception v1

    .line 153
    .local v1, "ignored":Ljava/lang/NumberFormatException;
    return-wide v3
.end method

.method private static readFirstLine(Ljava/io/File;)Ljava/lang/String;
    .locals 3
    .param p0, "file"    # Ljava/io/File;

    .line 158
    const/4 v0, 0x0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 161
    :cond_0
    const/4 v1, 0x0

    .line 163
    .local v1, "reader":Ljava/io/BufferedReader;
    :try_start_0
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/FileReader;

    invoke-direct {v0, p0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    move-object v1, v2

    .line 164
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 168
    invoke-static {v1}, Lcom/mifiservice/security/DeviceHealth;->close(Ljava/io/BufferedReader;)V

    .line 164
    return-object v0

    .line 168
    :catchall_0
    move-exception v0

    invoke-static {v1}, Lcom/mifiservice/security/DeviceHealth;->close(Ljava/io/BufferedReader;)V

    .line 169
    throw v0

    .line 165
    :catch_0
    move-exception v0

    .line 166
    .local v0, "ignored":Ljava/io/IOException;
    const/4 v2, 0x0

    .line 168
    invoke-static {v1}, Lcom/mifiservice/security/DeviceHealth;->close(Ljava/io/BufferedReader;)V

    .line 166
    return-object v2

    .line 159
    .end local v0    # "ignored":Ljava/io/IOException;
    .end local v1    # "reader":Ljava/io/BufferedReader;
    :cond_1
    :goto_1
    return-object v0
.end method

.method static readMemInfoMB(Ljava/io/File;)[J
    .locals 14
    .param p0, "file"    # Ljava/io/File;

    .line 72
    const-wide/16 v0, -0x1

    .line 73
    .local v0, "totalKb":J
    const-wide/16 v2, -0x1

    .line 74
    .local v2, "availKb":J
    const-wide/16 v4, 0x0

    .line 75
    .local v4, "freeKb":J
    const-wide/16 v6, 0x0

    .line 76
    .local v6, "buffersKb":J
    const-wide/16 v8, 0x0

    .line 77
    .local v8, "cachedKb":J
    const/4 v10, 0x2

    if-eqz p0, :cond_8

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v11

    if-nez v11, :cond_0

    goto/16 :goto_3

    .line 80
    :cond_0
    const/4 v11, 0x0

    .line 82
    .local v11, "reader":Ljava/io/BufferedReader;
    :try_start_0
    new-instance v12, Ljava/io/BufferedReader;

    new-instance v13, Ljava/io/FileReader;

    invoke-direct {v13, p0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v12, v13}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    move-object v11, v12

    .line 84
    :cond_1
    :goto_0
    invoke-virtual {v11}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v12

    move-object v13, v12

    .local v13, "line":Ljava/lang/String;
    if-eqz v12, :cond_5

    .line 85
    const-string v12, "MemTotal:"

    invoke-virtual {v13, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_2

    .line 86
    invoke-static {v13}, Lcom/mifiservice/security/DeviceHealth;->parseKb(Ljava/lang/String;)J

    move-result-wide v12

    move-wide v0, v12

    goto :goto_0

    .line 87
    :cond_2
    const-string v12, "MemAvailable:"

    invoke-virtual {v13, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_3

    .line 88
    invoke-static {v13}, Lcom/mifiservice/security/DeviceHealth;->parseKb(Ljava/lang/String;)J

    move-result-wide v12

    move-wide v2, v12

    goto :goto_0

    .line 89
    :cond_3
    const-string v12, "MemFree:"

    invoke-virtual {v13, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_4

    .line 90
    invoke-static {v13}, Lcom/mifiservice/security/DeviceHealth;->parseKb(Ljava/lang/String;)J

    move-result-wide v12

    move-wide v4, v12

    goto :goto_0

    .line 91
    :cond_4
    const-string v12, "Buffers:"

    invoke-virtual {v13, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_6

    .line 92
    invoke-static {v13}, Lcom/mifiservice/security/DeviceHealth;->parseKb(Ljava/lang/String;)J

    move-result-wide v12

    move-wide v6, v12

    goto :goto_0

    .line 93
    :cond_6
    const-string v12, "Cached:"

    invoke-virtual {v13, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_1

    .line 94
    invoke-static {v13}, Lcom/mifiservice/security/DeviceHealth;->parseKb(Ljava/lang/String;)J

    move-result-wide v12
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-wide v8, v12

    goto :goto_0

    .line 100
    .end local v13    # "line":Ljava/lang/String;
    :cond_5
    invoke-static {v11}, Lcom/mifiservice/security/DeviceHealth;->close(Ljava/io/BufferedReader;)V

    .line 101
    nop

    .line 102
    const-wide/16 v12, 0x0

    cmp-long v12, v0, v12

    if-gez v12, :cond_7

    .line 103
    new-array v10, v10, [J

    fill-array-data v10, :array_0

    return-object v10

    .line 105
    :cond_7
    const-wide/16 v12, 0x0

    cmp-long v12, v2, v12

    if-ltz v12, :cond_9

    move-wide v12, v2

    goto :goto_1

    :cond_9
    add-long v12, v4, v6

    add-long/2addr v12, v8

    .line 106
    .local v12, "usableFreeKb":J
    :goto_1
    new-array v10, v10, [J

    const/4 v11, 0x0

    const-wide/16 v2, 0x400

    div-long v4, v0, v2

    aput-wide v4, v10, v11

    const/4 v4, 0x1

    div-long v2, v12, v2

    aput-wide v2, v10, v4

    return-object v10

    .line 100
    .end local v12    # "usableFreeKb":J
    :catchall_0
    move-exception v10

    invoke-static {v11}, Lcom/mifiservice/security/DeviceHealth;->close(Ljava/io/BufferedReader;)V

    .line 101
    throw v10

    .line 97
    :catch_0
    move-exception v12

    .line 98
    .local v12, "ignored":Ljava/io/IOException;
    :try_start_1
    new-array v10, v10, [J

    fill-array-data v10, :array_1

    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 100
    invoke-static {v11}, Lcom/mifiservice/security/DeviceHealth;->close(Ljava/io/BufferedReader;)V

    .line 98
    return-object v10

    .line 78
    .end local v11    # "reader":Ljava/io/BufferedReader;
    .end local v12    # "ignored":Ljava/io/IOException;
    :cond_8
    :goto_3
    new-array v10, v10, [J

    fill-array-data v10, :array_2

    return-object v10

    nop

    :array_0
    .array-data 8
        -0x1
        -0x1
    .end array-data

    :array_1
    .array-data 8
        -0x1
        -0x1
    .end array-data

    :array_2
    .array-data 8
        -0x1
        -0x1
    .end array-data
.end method

.method static readOnlineCores(Ljava/io/File;)I
    .locals 9
    .param p0, "file"    # Ljava/io/File;

    .line 110
    invoke-static {p0}, Lcom/mifiservice/security/DeviceHealth;->readFirstLine(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 111
    .local v0, "raw":Ljava/lang/String;
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_3

    .line 114
    :cond_0
    const/4 v1, 0x0

    .line 115
    .local v1, "count":I
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 116
    .local v2, "parts":[Ljava/lang/String;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    array-length v4, v2

    if-ge v3, v4, :cond_3

    .line 117
    aget-object v4, v2, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 118
    .local v4, "part":Ljava/lang/String;
    const/16 v5, 0x2d

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 120
    .local v5, "dash":I
    if-lez v5, :cond_1

    .line 121
    const/4 v6, 0x0

    :try_start_0
    invoke-virtual {v4, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    .line 122
    .local v6, "start":I
    add-int/lit8 v7, v5, 0x1

    invoke-virtual {v4, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    .line 123
    .local v7, "end":I
    if-lt v7, v6, :cond_2

    .line 124
    sub-int v8, v7, v6

    add-int/lit8 v8, v8, 0x1

    add-int/2addr v1, v8

    goto :goto_1

    .line 126
    .end local v6    # "start":I
    .end local v7    # "end":I
    :cond_1
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_2

    .line 127
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 128
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 130
    :catch_0
    move-exception v6

    .line 132
    :cond_2
    :goto_1
    nop

    .line 116
    .end local v4    # "part":Ljava/lang/String;
    .end local v5    # "dash":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 134
    .end local v3    # "i":I
    :cond_3
    if-lez v1, :cond_5

    move v3, v1

    goto :goto_2

    :cond_5
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v3

    :goto_2
    return v3

    .line 112
    .end local v1    # "count":I
    .end local v2    # "parts":[Ljava/lang/String;
    :cond_4
    :goto_3
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v1

    return v1
.end method

.method static readTempC(Ljava/io/File;)I
    .locals 6
    .param p0, "file"    # Ljava/io/File;

    .line 55
    invoke-static {p0}, Lcom/mifiservice/security/DeviceHealth;->readFirstLine(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 56
    .local v0, "raw":Ljava/lang/String;
    const/4 v1, -0x1

    if-nez v0, :cond_0

    .line 57
    return v1

    .line 60
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    .line 61
    .local v2, "val":J
    const-wide/16 v4, 0x3e8

    cmp-long v4, v2, v4

    if-gtz v4, :cond_1

    const-wide/16 v4, -0x3e8

    cmp-long v4, v2, v4

    if-gez v4, :cond_2

    .line 62
    :cond_1
    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 64
    :cond_2
    const-wide/16 v4, -0x32

    cmp-long v4, v2, v4

    if-ltz v4, :cond_4

    const-wide/16 v4, 0x96

    cmp-long v4, v2, v4

    if-lez v4, :cond_3

    goto :goto_0

    .line 67
    :cond_3
    long-to-int v1, v2

    return v1

    .line 65
    :cond_4
    :goto_0
    return v1

    .line 68
    .end local v2    # "val":J
    :catch_0
    move-exception v2

    .line 69
    .local v2, "ignored":Ljava/lang/NumberFormatException;
    return v1
.end method

.method static readUptimeSeconds(Ljava/io/File;)J
    .locals 5
    .param p0, "file"    # Ljava/io/File;

    .line 138
    invoke-static {p0}, Lcom/mifiservice/security/DeviceHealth;->readFirstLine(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 139
    .local v0, "raw":Ljava/lang/String;
    const-wide/16 v1, -0x1

    if-nez v0, :cond_0

    .line 140
    return-wide v1

    .line 142
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 143
    .local v3, "trimmed":Ljava/lang/String;
    const/16 v4, 0x20

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 144
    .local v4, "space":I
    if-lez v4, :cond_1

    const/4 v1, 0x0

    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    move-object v1, v3

    .line 146
    .local v1, "first":Ljava/lang/String;
    :goto_0
    :try_start_0
    invoke-static {v1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    double-to-long v1, v1

    return-wide v1

    .line 147
    :catch_0
    move-exception v2

    .line 148
    .local v2, "ignored":Ljava/lang/NumberFormatException;
    const-wide/16 v1, -0x1

    return-wide v1
.end method

.method public static snapshot()Lorg/json/JSONObject;
    .locals 5

    .line 19
    invoke-static {}, Lcom/mifiservice/security/DeviceHealth;->findThermalFile()Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    const-string v2, "/proc/meminfo"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/io/File;

    const-string v3, "/sys/devices/system/cpu/online"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/io/File;

    const-string v4, "/proc/uptime"

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1, v2, v3}, Lcom/mifiservice/security/DeviceHealth;->snapshotFrom(Ljava/io/File;Ljava/io/File;Ljava/io/File;Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public static snapshotFrom(Ljava/io/File;Ljava/io/File;Ljava/io/File;Ljava/io/File;)Lorg/json/JSONObject;
    .locals 7
    .param p0, "thermalFile"    # Ljava/io/File;
    .param p1, "meminfoFile"    # Ljava/io/File;
    .param p2, "cpuOnlineFile"    # Ljava/io/File;
    .param p3, "uptimeFile"    # Ljava/io/File;

    .line 27
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 28
    .local v0, "out":Lorg/json/JSONObject;
    invoke-static {p0}, Lcom/mifiservice/security/DeviceHealth;->readTempC(Ljava/io/File;)I

    move-result v1

    .line 29
    .local v1, "tempC":I
    invoke-static {p1}, Lcom/mifiservice/security/DeviceHealth;->readMemInfoMB(Ljava/io/File;)[J

    move-result-object v2

    .line 30
    .local v2, "mem":[J
    invoke-static {p2}, Lcom/mifiservice/security/DeviceHealth;->readOnlineCores(Ljava/io/File;)I

    move-result v3

    .line 31
    .local v3, "cores":I
    invoke-static {p3}, Lcom/mifiservice/security/DeviceHealth;->readUptimeSeconds(Ljava/io/File;)J

    move-result-wide v4

    .line 33
    .local v4, "uptime":J
    :try_start_0
    const-string v6, "tempC"

    invoke-virtual {v0, v6, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 34
    const-string v6, "ramTotalMB"

    const/4 v7, 0x0

    aget-wide p0, v2, v7

    invoke-virtual {v0, v6, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 35
    const-string v6, "ramFreeMB"

    const/4 v7, 0x1

    aget-wide p0, v2, v7

    invoke-virtual {v0, v6, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 36
    const-string v6, "coresOnline"

    invoke-virtual {v0, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 37
    const-string v6, "uptimeSeconds"

    invoke-virtual {v0, v6, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 40
    goto :goto_0

    .line 38
    :catch_0
    move-exception v6

    .line 41
    :goto_0
    return-object v0
.end method
