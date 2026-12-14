.class public final Lcom/mifiservice/security/UsageTracker;
.super Ljava/lang/Object;
.source "UsageTracker.java"


# static fields
.field static final CLOCK_VALID_AFTER:J = 0x65920080L

.field static final FLUSH_SECONDS:J = 0x12cL

.field static final KEEP_DAYS:I = 0x3e

.field static final SAMPLE_MILLIS:J = 0xea60L

.field private static cache:Lorg/json/JSONObject;

.field private static dirty:Z

.field private static file:Ljava/io/File;

.field private static lastFlush:J

.field private static started:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 29
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/mifi_usage.json"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/mifiservice/security/UsageTracker;->file:Ljava/io/File;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    return-void
.end method

.method private static add(Lorg/json/JSONObject;Ljava/lang/String;JJ)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 174
    const-string v0, "days"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 175
    if-nez v1, :cond_0

    .line 176
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 177
    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 179
    :cond_0
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 180
    if-nez p0, :cond_1

    .line 181
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 182
    invoke-virtual {v1, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 184
    :cond_1
    const-string p1, "rx"

    const-wide/16 v0, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2

    add-long/2addr v2, p2

    invoke-virtual {p0, p1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 185
    const-string p1, "tx"

    invoke-virtual {p0, p1, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide p2

    add-long/2addr p2, p4

    invoke-virtual {p0, p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 186
    return-void
.end method

.method static dayKey(J)Ljava/lang/String;
    .locals 4

    .line 208
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/util/Date;

    const-wide/16 v2, 0x3e8

    mul-long p0, p0, v2

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static declared-synchronized ensureStarted()V
    .locals 5

    const-class v0, Lcom/mifiservice/security/UsageTracker;

    monitor-enter v0

    .line 47
    :try_start_0
    sget-boolean v1, Lcom/mifiservice/security/UsageTracker;->started:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 48
    monitor-exit v0

    return-void

    .line 50
    :cond_0
    const/4 v1, 0x1

    :try_start_1
    sput-boolean v1, Lcom/mifiservice/security/UsageTracker;->started:Z

    .line 51
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/mifiservice/security/UsageTracker$1;

    invoke-direct {v3}, Lcom/mifiservice/security/UsageTracker$1;-><init>()V

    const-string v4, "mifi-usage"

    invoke-direct {v2, v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 67
    invoke-virtual {v2, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 68
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 69
    monitor-exit v0

    return-void

    .line 46
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public static declared-synchronized flush()V
    .locals 5

    const-class v0, Lcom/mifiservice/security/UsageTracker;

    monitor-enter v0

    .line 113
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    invoke-static {v1, v2}, Lcom/mifiservice/security/UsageTracker;->flushLocked(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 114
    monitor-exit v0

    return-void

    .line 112
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private static flushLocked(J)V
    .locals 2

    .line 167
    sget-object v0, Lcom/mifiservice/security/UsageTracker;->cache:Lorg/json/JSONObject;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/mifiservice/security/UsageTracker;->file:Ljava/io/File;

    sget-object v1, Lcom/mifiservice/security/UsageTracker;->cache:Lorg/json/JSONObject;

    invoke-static {v0, v1}, Lcom/mifiservice/security/AuthStore;->writeFile(Ljava/io/File;Lorg/json/JSONObject;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 168
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mifiservice/security/UsageTracker;->dirty:Z

    .line 169
    sput-wide p0, Lcom/mifiservice/security/UsageTracker;->lastFlush:J

    .line 171
    :cond_0
    return-void
.end method

.method private static load()Lorg/json/JSONObject;
    .locals 1

    .line 160
    sget-object v0, Lcom/mifiservice/security/UsageTracker;->cache:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    .line 161
    sget-object v0, Lcom/mifiservice/security/UsageTracker;->file:Ljava/io/File;

    invoke-static {v0}, Lcom/mifiservice/security/AuthStore;->readFile(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v0

    sput-object v0, Lcom/mifiservice/security/UsageTracker;->cache:Lorg/json/JSONObject;

    .line 163
    :cond_0
    sget-object v0, Lcom/mifiservice/security/UsageTracker;->cache:Lorg/json/JSONObject;

    return-object v0
.end method

.method private static prune(Lorg/json/JSONObject;)V
    .locals 4

    .line 189
    const-string v0, "days"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 190
    if-nez p0, :cond_0

    .line 191
    return-void

    .line 193
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 194
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    .line 195
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 196
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 197
    const-string v3, "undated"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 198
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 200
    :cond_1
    goto :goto_0

    .line 201
    :cond_2
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 202
    const/4 v1, 0x0

    :goto_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x3e

    if-ge v1, v2, :cond_3

    .line 203
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 202
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 205
    :cond_3
    return-void
.end method

.method public static declared-synchronized sample(JJJ)V
    .locals 17

    move-wide/from16 v0, p0

    move-wide/from16 v2, p2

    move-wide/from16 v4, p4

    const-class v6, Lcom/mifiservice/security/UsageTracker;

    monitor-enter v6

    .line 81
    :try_start_0
    invoke-static {}, Lcom/mifiservice/security/UsageTracker;->load()Lorg/json/JSONObject;

    move-result-object v7

    .line 82
    const-string v8, "last"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 83
    nop

    .line 84
    nop

    .line 86
    const/4 v13, 0x1

    const-wide/16 v14, 0x0

    if-eqz v8, :cond_2

    .line 87
    :try_start_1
    const-string v9, "rx"

    invoke-virtual {v8, v9, v14, v15}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    .line 88
    const-string v11, "tx"

    invoke-virtual {v8, v11, v14, v15}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v11

    .line 89
    cmp-long v8, v0, v9

    if-ltz v8, :cond_0

    sub-long v9, v0, v9

    goto :goto_0

    :cond_0
    move-wide v9, v0

    .line 90
    :goto_0
    cmp-long v8, v2, v11

    if-ltz v8, :cond_1

    sub-long v11, v2, v11

    goto :goto_1

    :cond_1
    move-wide v11, v2

    .line 91
    :goto_1
    goto :goto_2

    .line 92
    :cond_2
    const-string v8, "since"

    invoke-virtual {v7, v8, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 93
    sput-boolean v13, Lcom/mifiservice/security/UsageTracker;->dirty:Z

    move-wide v9, v14

    move-wide v11, v9

    .line 95
    :goto_2
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 96
    const/16 v16, 0x1

    const-string v13, "rx"

    invoke-virtual {v8, v13, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 97
    const-string v0, "tx"

    invoke-virtual {v8, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 98
    const-string v0, "last"

    invoke-virtual {v7, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 99
    cmp-long v0, v9, v14

    if-gtz v0, :cond_3

    cmp-long v0, v11, v14

    if-lez v0, :cond_5

    .line 100
    :cond_3
    const-wide/32 v0, 0x65920080

    cmp-long v2, v4, v0

    if-ltz v2, :cond_4

    invoke-static {v4, v5}, Lcom/mifiservice/security/UsageTracker;->dayKey(J)Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_4
    const-string v0, "undated"

    :goto_3
    move-object v8, v0

    invoke-static/range {v7 .. v12}, Lcom/mifiservice/security/UsageTracker;->add(Lorg/json/JSONObject;Ljava/lang/String;JJ)V

    .line 101
    invoke-static {v7}, Lcom/mifiservice/security/UsageTracker;->prune(Lorg/json/JSONObject;)V

    .line 102
    sput-boolean v16, Lcom/mifiservice/security/UsageTracker;->dirty:Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 106
    :cond_5
    nop

    .line 107
    :try_start_2
    sget-boolean v0, Lcom/mifiservice/security/UsageTracker;->dirty:Z

    if-eqz v0, :cond_7

    sget-wide v0, Lcom/mifiservice/security/UsageTracker;->lastFlush:J

    cmp-long v2, v0, v14

    if-eqz v2, :cond_6

    sget-wide v0, Lcom/mifiservice/security/UsageTracker;->lastFlush:J

    sub-long v0, v4, v0

    const-wide/16 v2, 0x12c

    cmp-long v7, v0, v2

    if-gez v7, :cond_6

    sget-wide v0, Lcom/mifiservice/security/UsageTracker;->lastFlush:J

    cmp-long v2, v4, v0

    if-gez v2, :cond_7

    .line 108
    :cond_6
    invoke-static {v4, v5}, Lcom/mifiservice/security/UsageTracker;->flushLocked(J)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 110
    :cond_7
    monitor-exit v6

    return-void

    .line 104
    :catch_0
    move-exception v0

    .line 105
    monitor-exit v6

    return-void

    .line 80
    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method static sampleFromSystem()V
    .locals 8

    .line 72
    invoke-static {}, Landroid/net/TrafficStats;->getMobileRxBytes()J

    move-result-wide v0

    .line 73
    invoke-static {}, Landroid/net/TrafficStats;->getMobileTxBytes()J

    move-result-wide v2

    .line 74
    const-wide/16 v4, 0x0

    cmp-long v6, v0, v4

    if-ltz v6, :cond_1

    cmp-long v6, v2, v4

    if-gez v6, :cond_0

    goto :goto_0

    .line 77
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    div-long/2addr v4, v6

    invoke-static/range {v0 .. v5}, Lcom/mifiservice/security/UsageTracker;->sample(JJJ)V

    .line 78
    return-void

    .line 75
    :cond_1
    :goto_0
    return-void
.end method

.method public static declared-synchronized setFileForTests(Ljava/io/File;)V
    .locals 3

    const-class v0, Lcom/mifiservice/security/UsageTracker;

    monitor-enter v0

    .line 39
    :try_start_0
    sput-object p0, Lcom/mifiservice/security/UsageTracker;->file:Ljava/io/File;

    .line 40
    const/4 p0, 0x0

    sput-object p0, Lcom/mifiservice/security/UsageTracker;->cache:Lorg/json/JSONObject;

    .line 41
    const/4 p0, 0x0

    sput-boolean p0, Lcom/mifiservice/security/UsageTracker;->dirty:Z

    .line 42
    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/mifiservice/security/UsageTracker;->lastFlush:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 43
    monitor-exit v0

    return-void

    .line 38
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized snapshot()Lorg/json/JSONObject;
    .locals 18

    const-class v1, Lcom/mifiservice/security/UsageTracker;

    monitor-enter v1

    .line 118
    :try_start_0
    invoke-static {}, Lcom/mifiservice/security/UsageTracker;->load()Lorg/json/JSONObject;

    move-result-object v0

    .line 119
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 120
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 121
    const-string v4, "days"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 122
    nop

    .line 124
    const-wide/16 v5, 0x0

    if-eqz v4, :cond_3

    .line 125
    :try_start_1
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 126
    invoke-virtual {v4}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v8

    .line 127
    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_0

    .line 128
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 130
    :cond_0
    invoke-static {v7}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 131
    const/4 v8, 0x0

    move-wide v9, v5

    :goto_1
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v11

    if-ge v8, v11, :cond_4

    .line 132
    invoke-interface {v7, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 133
    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v12

    .line 134
    if-nez v12, :cond_1

    .line 135
    goto :goto_2

    .line 137
    :cond_1
    const-string v13, "undated"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    const-wide/16 v14, 0x400

    if-eqz v13, :cond_2

    .line 138
    const-string v9, "rx"

    invoke-virtual {v12, v9, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    const-string v11, "tx"

    invoke-virtual {v12, v11, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v11

    add-long/2addr v9, v11

    div-long/2addr v9, v14

    .line 139
    goto :goto_2

    .line 141
    :cond_2
    new-instance v13, Lorg/json/JSONObject;

    invoke-direct {v13}, Lorg/json/JSONObject;-><init>()V

    .line 142
    move-wide/from16 v16, v14

    const-string v14, "d"

    invoke-virtual {v13, v14, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 143
    const-string v11, "rx"

    const-string v14, "rx"

    invoke-virtual {v12, v14, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v14

    div-long v14, v14, v16

    invoke-virtual {v13, v11, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 144
    const-string v11, "tx"

    const-string v14, "tx"

    invoke-virtual {v12, v14, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v14

    div-long v14, v14, v16

    invoke-virtual {v13, v11, v14, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 145
    invoke-virtual {v3, v13}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 131
    :goto_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 124
    :cond_3
    move-wide v9, v5

    .line 148
    :cond_4
    const-string v4, "days"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 149
    const-string v3, "undatedKB"

    invoke-virtual {v2, v3, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 150
    const-string v3, "clockOk"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const-wide/16 v9, 0x3e8

    div-long/2addr v7, v9

    const-wide/32 v11, 0x65920080

    cmp-long v4, v7, v11

    if-ltz v4, :cond_5

    const-string v4, "1"

    goto :goto_3

    :cond_5
    const-string v4, "0"

    :goto_3
    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 151
    const-string v3, "today"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    div-long/2addr v7, v9

    invoke-static {v7, v8}, Lcom/mifiservice/security/UsageTracker;->dayKey(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 152
    const-string v3, "since"

    const-string v4, "since"

    invoke-virtual {v0, v4, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 155
    goto :goto_4

    .line 153
    :catch_0
    move-exception v0

    .line 156
    :goto_4
    monitor-exit v1

    return-object v2

    .line 117
    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_6

    :goto_5
    throw v0

    :goto_6
    goto :goto_5
.end method
