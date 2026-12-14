.class public final Lcom/mifiservice/security/AuthStore;
.super Ljava/lang/Object;
.source "AuthStore.java"


# static fields
.field static final MAX_BYTES:I = 0x10000

.field private static file:Ljava/io/File;

.field private static testNowSeconds:Ljava/lang/Long;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 19
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/mifi_auth.json"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/mifiservice/security/AuthStore;->file:Ljava/io/File;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    return-void
.end method

.method private static close(Ljava/io/Closeable;)V
    .locals 0

    .line 106
    if-eqz p0, :cond_0

    .line 108
    :try_start_0
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 111
    goto :goto_0

    .line 109
    :catch_0
    move-exception p0

    .line 113
    :cond_0
    :goto_0
    return-void
.end method

.method static declared-synchronized nowSeconds()J
    .locals 5

    const-class v0, Lcom/mifiservice/security/AuthStore;

    monitor-enter v0

    .line 34
    :try_start_0
    sget-object v1, Lcom/mifiservice/security/AuthStore;->testNowSeconds:Ljava/lang/Long;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/mifiservice/security/AuthStore;->testNowSeconds:Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    goto :goto_0

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit v0

    return-wide v1

    .line 34
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method static declared-synchronized read()Lorg/json/JSONObject;
    .locals 2

    const-class v0, Lcom/mifiservice/security/AuthStore;

    monitor-enter v0

    .line 38
    :try_start_0
    sget-object v1, Lcom/mifiservice/security/AuthStore;->file:Ljava/io/File;

    invoke-static {v1}, Lcom/mifiservice/security/AuthStore;->readFile(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    .line 38
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method static declared-synchronized readFile(Ljava/io/File;)Lorg/json/JSONObject;
    .locals 6

    const-class v0, Lcom/mifiservice/security/AuthStore;

    monitor-enter v0

    .line 46
    if-eqz p0, :cond_2

    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const-wide/32 v3, 0x10000

    cmp-long v5, v1, v3

    if-lez v5, :cond_0

    goto :goto_3

    .line 49
    :cond_0
    nop

    .line 51
    const/4 v1, 0x0

    :try_start_1
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 52
    :try_start_2
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 53
    const/16 v1, 0x1000

    new-array v1, v1, [B

    .line 55
    :goto_0
    invoke-virtual {v2, v1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_1

    .line 56
    const/4 v4, 0x0

    invoke-virtual {p0, v1, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 58
    :cond_1
    new-instance v1, Lorg/json/JSONObject;

    new-instance v3, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    const-string v4, "UTF-8"

    invoke-direct {v3, p0, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v1, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 63
    :try_start_3
    invoke-static {v2}, Lcom/mifiservice/security/AuthStore;->close(Ljava/io/Closeable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 58
    monitor-exit v0

    return-object v1

    .line 63
    :catchall_0
    move-exception p0

    move-object v1, v2

    goto :goto_2

    .line 59
    :catch_0
    move-exception p0

    move-object v1, v2

    goto :goto_1

    .line 63
    :catchall_1
    move-exception p0

    goto :goto_2

    .line 59
    :catch_1
    move-exception p0

    .line 61
    :goto_1
    :try_start_4
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 63
    :try_start_5
    invoke-static {v1}, Lcom/mifiservice/security/AuthStore;->close(Ljava/io/Closeable;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 61
    monitor-exit v0

    return-object p0

    .line 63
    :goto_2
    :try_start_6
    invoke-static {v1}, Lcom/mifiservice/security/AuthStore;->close(Ljava/io/Closeable;)V

    .line 64
    throw p0

    .line 47
    :cond_2
    :goto_3
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    monitor-exit v0

    return-object p0

    .line 45
    :catchall_2
    move-exception p0

    :try_start_7
    monitor-exit v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto :goto_5

    :goto_4
    throw p0

    :goto_5
    goto :goto_4
.end method

.method public static declared-synchronized setFile(Ljava/io/File;)V
    .locals 1

    const-class v0, Lcom/mifiservice/security/AuthStore;

    monitor-enter v0

    .line 26
    :try_start_0
    sput-object p0, Lcom/mifiservice/security/AuthStore;->file:Ljava/io/File;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 27
    monitor-exit v0

    return-void

    .line 25
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized setNowSecondsForTests(Ljava/lang/Long;)V
    .locals 1

    const-class v0, Lcom/mifiservice/security/AuthStore;

    monitor-enter v0

    .line 30
    :try_start_0
    sput-object p0, Lcom/mifiservice/security/AuthStore;->testNowSeconds:Ljava/lang/Long;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 31
    monitor-exit v0

    return-void

    .line 29
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method static declared-synchronized write(Lorg/json/JSONObject;)Z
    .locals 2

    const-class v0, Lcom/mifiservice/security/AuthStore;

    monitor-enter v0

    .line 42
    :try_start_0
    sget-object v1, Lcom/mifiservice/security/AuthStore;->file:Ljava/io/File;

    invoke-static {v1, p0}, Lcom/mifiservice/security/AuthStore;->writeFile(Ljava/io/File;Lorg/json/JSONObject;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return p0

    .line 42
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method static declared-synchronized writeFile(Ljava/io/File;Lorg/json/JSONObject;)Z
    .locals 5

    const-class v0, Lcom/mifiservice/security/AuthStore;

    monitor-enter v0

    .line 68
    const/4 v1, 0x0

    if-nez p0, :cond_0

    .line 69
    monitor-exit v0

    return v1

    .line 73
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "UTF-8"

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 76
    nop

    .line 77
    :try_start_1
    array-length v2, p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/high16 v3, 0x10000

    if-le v2, v3, :cond_1

    .line 78
    monitor-exit v0

    return v1

    .line 80
    :cond_1
    :try_start_2
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".tmp"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 81
    nop

    .line 83
    const/4 v3, 0x0

    :try_start_3
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_pre_perm

    invoke-virtual {v2}, Ljava/io/File;->createNewFile()Z

    :cond_pre_perm
    invoke-virtual {v2, v1, v1}, Ljava/io/File;->setReadable(ZZ)Z

    invoke-virtual {v2, v1, v1}, Ljava/io/File;->setWritable(ZZ)Z

    const/4 v4, 0x1

    invoke-virtual {v2, v4, v4}, Ljava/io/File;->setReadable(ZZ)Z

    invoke-virtual {v2, v4, v4}, Ljava/io/File;->setWritable(ZZ)Z

    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 84
    :try_start_4
    invoke-virtual {v4, p1}, Ljava/io/OutputStream;->write([B)V

    .line 85
    invoke-virtual {v4}, Ljava/io/OutputStream;->flush()V

    .line 86
    invoke-static {v4}, Lcom/mifiservice/security/AuthStore;->close(Ljava/io/Closeable;)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 87
    const/4 p1, 0x1

    :try_start_5

    .line 92
    invoke-virtual {v2, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    if-nez p0, :cond_2

    .line 93
    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 94
    nop

    .line 101
    :try_start_6
    invoke-static {v3}, Lcom/mifiservice/security/AuthStore;->close(Ljava/io/Closeable;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 94
    monitor-exit v0

    return v1

    .line 96
    :cond_2
    nop

    .line 101
    :try_start_7
    invoke-static {v3}, Lcom/mifiservice/security/AuthStore;->close(Ljava/io/Closeable;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 96
    monitor-exit v0

    return p1

    .line 101
    :catchall_0
    move-exception p0

    move-object v3, v4

    goto :goto_1

    .line 97
    :catch_0
    move-exception p0

    move-object v3, v4

    goto :goto_0

    .line 101
    :catchall_1
    move-exception p0

    goto :goto_1

    .line 97
    :catch_1
    move-exception p0

    .line 98
    :goto_0
    :try_start_8
    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 99
    nop

    .line 101
    :try_start_9
    invoke-static {v3}, Lcom/mifiservice/security/AuthStore;->close(Ljava/io/Closeable;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 99
    monitor-exit v0

    return v1

    .line 101
    :goto_1
    :try_start_a
    invoke-static {v3}, Lcom/mifiservice/security/AuthStore;->close(Ljava/io/Closeable;)V

    .line 102
    throw p0

    .line 67
    :catchall_2
    move-exception p0

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    throw p0

    .line 74
    :catch_2
    move-exception p0

    .line 75
    monitor-exit v0

    return v1
.end method
