.class public final Lcom/mifiservice/security/WifiShare;
.super Ljava/lang/Object;
.source "WifiShare.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    return-void
.end method

.method public static read()[Ljava/lang/String;
    .locals 8

    .line 15
    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lcom/mifiservice/device/WifiApController;->getInstance()Lcom/mifiservice/device/WifiApController;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mifiservice/device/WifiApController;->getWifiApConfiguration()Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    .line 16
    if-eqz v1, :cond_5

    iget-object v2, v1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    if-nez v2, :cond_0

    goto :goto_4

    .line 19
    :cond_0
    iget-object v2, v1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {v2}, Lcom/mifiservice/security/WifiShare;->unquote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 20
    iget-object v3, v1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, ""

    if-nez v3, :cond_1

    move-object v1, v4

    goto :goto_0

    :cond_1
    :try_start_1
    iget-object v1, v1, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    invoke-static {v1}, Lcom/mifiservice/security/WifiShare;->unquote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 21
    :goto_0
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-nez v3, :cond_2

    const/4 v3, 0x1

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    .line 22
    :goto_1
    const/4 v7, 0x3

    new-array v7, v7, [Ljava/lang/String;

    aput-object v2, v7, v6

    if-eqz v3, :cond_3

    const-string v2, "nopass"

    goto :goto_2

    :cond_3
    const-string v2, "WPA"

    :goto_2
    aput-object v2, v7, v5

    if-eqz v3, :cond_4

    goto :goto_3

    :cond_4
    move-object v4, v1

    :goto_3
    const/4 v1, 0x2

    aput-object v4, v7, v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object v7

    .line 17
    :cond_5
    :goto_4
    return-object v0

    .line 23
    :catchall_0
    move-exception v1

    .line 24
    return-object v0
.end method

.method static unquote(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 29
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x22

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v1, :cond_0

    .line 30
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v2

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 32
    :cond_0
    return-object p0
.end method
