.class public final Lcom/mifiservice/security/Validator;
.super Ljava/lang/Object;
.source "Validator.java"


# static fields
.field public static final MAX_BODY_CHARS:I = 0x10000


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    return-void
.end method

.method private static compareIPv4(Ljava/lang/String;Ljava/lang/String;)I
    .locals 5

    .line 284
    invoke-static {p0}, Lcom/mifiservice/security/Validator;->ipv4Value(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {p1}, Lcom/mifiservice/security/Validator;->ipv4Value(Ljava/lang/String;)J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    const/4 p0, -0x1

    goto :goto_0

    .line 285
    :cond_0
    if-nez v4, :cond_1

    const/4 p0, 0x0

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    .line 284
    :goto_0
    return p0
.end method

.method private static hostOnly(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 301
    if-nez p0, :cond_0

    .line 302
    const/4 p0, 0x0

    return-object p0

    .line 304
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 305
    const-string v0, "://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 306
    if-ltz v0, :cond_1

    .line 307
    add-int/lit8 v0, v0, 0x3

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 309
    :cond_1
    const/16 v0, 0x2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 310
    const/4 v1, 0x0

    if-ltz v0, :cond_2

    .line 311
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 313
    :cond_2
    const/16 v0, 0x3a

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    .line 314
    if-lez v2, :cond_3

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ne v0, v2, :cond_3

    .line 315
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 317
    :cond_3
    return-object p0
.end method

.method private static ipv4Value(Ljava/lang/String;)J
    .locals 7

    .line 289
    const-wide/16 v1, 0x0

    .line 290
    const/4 v3, 0x0

    .line 291
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-gt v0, v4, :cond_2

    .line 292
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-eq v0, v4, :cond_0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x2e

    if-ne v4, v5, :cond_1

    .line 293
    :cond_0
    const/16 v4, 0x8

    shl-long/2addr v1, v4

    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    int-to-long v5, v4

    add-long/2addr v1, v5

    .line 294
    add-int/lit8 v3, v0, 0x1

    .line 291
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 297
    :cond_2
    return-wide v1
.end method

.method public static isAllowedHost(Ljava/lang/String;)Z
    .locals 2

    .line 183
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x40

    if-le v0, v1, :cond_0

    goto :goto_0

    .line 186
    :cond_0
    invoke-static {p0}, Lcom/mifiservice/security/Validator;->hostOnly(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "localhost"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1_ok

    const-string v1, ".local"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1_ok

    const-string v1, ".lan"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_1_ok
    const/4 p0, 0x1

    return p0

    .line 188
    const/4 p0, 0x1

    return p0

    .line 190
    :cond_1
    invoke-static {p0}, Lcom/mifiservice/security/Validator;->isIPv4(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "127."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_u_ip_ok

    const-string v0, "192.168."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_u_ip_ok
    const/4 p0, 0x1

    return p0

    .line 184
    :cond_2
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isIPv4(Ljava/lang/String;)Z
    .locals 7

    .line 138
    const/4 v0, 0x0

    if-eqz p0, :cond_b

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x7

    if-lt v1, v2, :cond_b

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xf

    if-le v1, v2, :cond_0

    goto :goto_4

    .line 141
    :cond_0
    nop

    .line 142
    nop

    .line 143
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-gt v1, v4, :cond_9

    .line 144
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-eq v1, v4, :cond_1

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x2e

    if-ne v4, v5, :cond_7

    .line 145
    :cond_1
    if-eq v1, v3, :cond_8

    sub-int v4, v1, v3

    const/4 v5, 0x3

    if-le v4, v5, :cond_2

    goto :goto_3

    .line 148
    :cond_2
    nop

    .line 149
    const/4 v4, 0x0

    :goto_1
    if-ge v3, v1, :cond_5

    .line 150
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 151
    const/16 v6, 0x30

    if-lt v5, v6, :cond_4

    const/16 v6, 0x39

    if-le v5, v6, :cond_3

    goto :goto_2

    .line 154
    :cond_3
    mul-int/lit8 v4, v4, 0xa

    add-int/lit8 v5, v5, -0x30

    add-int/2addr v4, v5

    .line 149
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 152
    :cond_4
    :goto_2
    return v0

    .line 156
    :cond_5
    const/16 v3, 0xff

    if-le v4, v3, :cond_6

    .line 157
    return v0

    .line 159
    :cond_6
    add-int/lit8 v2, v2, 0x1

    .line 160
    add-int/lit8 v3, v1, 0x1

    .line 143
    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 146
    :cond_8
    :goto_3
    return v0

    .line 163
    :cond_9
    const/4 v1, 0x4

    if-ne v2, v1, :cond_a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/4 v1, 0x1

    add-int/2addr p0, v1

    if-ne v3, p0, :cond_a

    const/4 v0, 0x1

    :cond_a
    return v0

    .line 139
    :cond_b
    :goto_4
    return v0
.end method

.method public static isMac(Ljava/lang/String;)Z
    .locals 4

    .line 167
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x11

    if-eq v1, v2, :cond_0

    goto :goto_1

    .line 170
    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 171
    add-int/lit8 v2, v1, 0x1

    rem-int/lit8 v3, v2, 0x3

    if-nez v3, :cond_1

    .line 172
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x3a

    if-eq v1, v3, :cond_2

    .line 173
    return v0

    .line 175
    :cond_1
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x10

    invoke-static {v1, v3}, Ljava/lang/Character;->digit(CI)I

    move-result v1

    if-gez v1, :cond_2

    .line 176
    return v0

    .line 170
    :cond_2
    move v1, v2

    goto :goto_0

    .line 179
    :cond_3
    const/4 p0, 0x1

    return p0

    .line 168
    :cond_4
    :goto_1
    return v0
.end method

.method private static requireAlphanumeric(Lorg/json/JSONObject;Ljava/lang/String;II)Ljava/lang/String;
    .locals 1

    .line 252
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 253
    instance-of v0, p0, Ljava/lang/String;

    if-nez v0, :cond_0

    .line 254
    return-object p1

    .line 256
    :cond_0
    check-cast p0, Ljava/lang/String;

    .line 257
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lt v0, p2, :cond_7

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p2

    if-le p2, p3, :cond_1

    goto :goto_1

    .line 260
    :cond_1
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p3

    if-ge p2, p3, :cond_6

    .line 261
    invoke-virtual {p0, p2}, Ljava/lang/String;->charAt(I)C

    move-result p3

    .line 262
    const/16 v0, 0x61

    if-lt p3, v0, :cond_2

    const/16 v0, 0x7a

    if-le p3, v0, :cond_5

    :cond_2
    const/16 v0, 0x41

    if-lt p3, v0, :cond_3

    const/16 v0, 0x5a

    if-le p3, v0, :cond_5

    :cond_3
    const/16 v0, 0x30

    if-lt p3, v0, :cond_4

    const/16 v0, 0x39

    if-le p3, v0, :cond_5

    :cond_4
    const/16 v0, 0x5f

    if-eq p3, v0, :cond_5

    .line 264
    return-object p1

    .line 260
    :cond_5
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 267
    :cond_6
    const/4 p0, 0x0

    return-object p0

    .line 258
    :cond_7
    :goto_1
    return-object p1
.end method

.method private static requireInt(Lorg/json/JSONObject;Ljava/lang/String;II)Ljava/lang/String;
    .locals 2

    .line 271
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 272
    instance-of v1, v0, Ljava/lang/Number;

    if-nez v1, :cond_0

    instance-of v0, v0, Ljava/lang/String;

    if-nez v0, :cond_0

    .line 273
    return-object p1

    .line 276
    :cond_0
    :try_start_0
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 277
    if-lt p0, p2, :cond_1

    if-gt p0, p3, :cond_1

    const/4 p1, 0x0

    :cond_1
    return-object p1

    .line 278
    :catch_0
    move-exception p0

    .line 279
    return-object p1
.end method

.method private static requireSafeString(Lorg/json/JSONObject;Ljava/lang/String;IIZLjava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 240
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 241
    instance-of p1, p0, Ljava/lang/String;

    if-nez p1, :cond_0

    .line 242
    return-object p5

    .line 244
    :cond_0
    check-cast p0, Ljava/lang/String;

    .line 245
    if-nez p4, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-eqz p1, :cond_3

    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-lt p1, p2, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-le p0, p3, :cond_2

    goto :goto_0

    .line 248
    :cond_2
    const/4 p0, 0x0

    return-object p0

    .line 246
    :cond_3
    :goto_0
    return-object p5
.end method

.method public static sameHost(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    .line 194
    const/4 v0, 0x1

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 197
    :cond_0
    invoke-static {p0}, Lcom/mifiservice/security/Validator;->hostOnly(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 198
    invoke-static {p1}, Lcom/mifiservice/security/Validator;->hostOnly(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 199
    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0

    .line 195
    :cond_2
    :goto_1
    return v0
.end method

.method public static validate(ILorg/json/JSONObject;)Ljava/lang/String;
    .locals 14

    .line 15
    if-nez p1, :cond_0

    .line 16
    const-string v0, "JSON"

    return-object v0

    .line 18
    :cond_0
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/high16 v3, 0x10000

    if-le v2, v3, :cond_1

    .line 19
    const-string v0, "body"

    return-object v0

    .line 21
    :cond_1
    const-string v2, "funcNo"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 22
    instance-of v4, v3, Ljava/lang/Number;

    if-nez v4, :cond_2

    instance-of v3, v3, Ljava/lang/String;

    if-nez v3, :cond_2

    .line 23
    return-object v2

    .line 26
    :cond_2
    :try_start_0
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eq v3, p0, :cond_3

    .line 27
    return-object v2

    .line 31
    :cond_3
    nop

    .line 33
    invoke-static {p1}, Lcom/mifiservice/security/Validator;->validateAllStrings(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v2

    .line 34
    if-eqz v2, :cond_4

    .line 35
    return-object v2

    .line 38
    :cond_4
    const-string v6, "newpwd"

    const/16 v7, 0x8

    const/4 v8, 0x3

    const/16 v9, 0x40

    const-string v10, "pwd"

    const-string v2, "id"

    const/4 v3, 0x5

    const/4 v11, 0x1

    const-string v4, ""

    const/4 v12, 0x0

    const/4 v13, 0x0

    sparse-switch p0, :sswitch_data_0

    .line 133
    return-object v13

    .line 124
    :sswitch_11
    invoke-static {p0, p1}, Lcom/mifiservice/security/Validator;->validateHardware(ILorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :sswitch_0
    const/4 v4, 0x0

    const-string v5, "password"

    const-string v1, "password"

    const/4 v2, 0x1

    const/16 v3, 0x40

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/mifiservice/security/Validator;->requireSafeString(Lorg/json/JSONObject;Ljava/lang/String;IIZLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 117
    :sswitch_1
    const-string v1, "code"

    invoke-virtual {p1, v1, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mifiservice/security/Recovery;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_5

    .line 118
    return-object v1

    .line 120
    :cond_5
    invoke-virtual {p1, v6, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v13}, Lcom/mifiservice/security/PasswordPolicy;->check(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 113
    :sswitch_2
    const-string v1, "prefs"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 114
    instance-of v2, v0, Lorg/json/JSONObject;

    if-eqz v2, :cond_6

    check-cast v0, Lorg/json/JSONObject;

    invoke-static {v0}, Lcom/mifiservice/security/Prefs;->validate(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    :cond_6
    return-object v1

    .line 101
    :sswitch_3
    invoke-virtual {p1, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 102
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v3, 0xc

    if-eq v1, v3, :cond_7

    .line 103
    return-object v2

    .line 105
    :cond_7
    nop

    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v12, v1, :cond_9

    .line 106
    invoke-virtual {v0, v12}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x10

    invoke-static {v1, v3}, Ljava/lang/Character;->digit(CI)I

    move-result v1

    if-gez v1, :cond_8

    .line 107
    return-object v2

    .line 105
    :cond_8
    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    .line 110
    :cond_9
    return-object v13

    .line 128
    :sswitch_4
    const/4 v0, 0x1

    const/16 v1, 0xa

    invoke-static {p1, v2, v0, v1}, Lcom/mifiservice/security/Validator;->requireInt(Lorg/json/JSONObject;Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_a

    return-object v3

    .line 131
    :cond_a
    const-string v1, "mac"

    invoke-virtual {p1, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_a1

    invoke-static {v0}, Lcom/mifiservice/security/Validator;->isMac(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    :cond_a1
    goto :goto_1

    :cond_b
    const-string v13, "mac"

    :goto_1
    return-object v13

    .line 126
    :sswitch_5
    const-string v1, "type"

    invoke-static {p1, v1, v12, v8}, Lcom/mifiservice/security/Validator;->requireInt(Lorg/json/JSONObject;Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 92
    :sswitch_6
    const-string v1, "range_low"

    invoke-virtual {p1, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mifiservice/security/Validator;->isIPv4(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_c

    .line 93
    return-object v1

    .line 95
    :cond_c
    const-string v2, "range_high"

    invoke-virtual {p1, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mifiservice/security/Validator;->isIPv4(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_d

    .line 96
    return-object v2

    .line 99
    :cond_d
    nop

    .line 98
    invoke-virtual {p1, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 99
    invoke-virtual {p1, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 98
    invoke-static {v1, v0}, Lcom/mifiservice/security/Validator;->compareIPv4(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_e

    .line 99
    goto :goto_2

    :cond_e
    const-string v13, "range"

    .line 98
    :goto_2
    return-object v13

    .line 87
    :sswitch_7
    const/4 v4, 0x0

    const-string v5, "ssid"

    const-string v1, "ssid"

    const/4 v2, 0x1

    const/16 v3, 0x20

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/mifiservice/security/Validator;->requireSafeString(Lorg/json/JSONObject;Ljava/lang/String;IIZLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_f

    .line 88
    const/4 v4, 0x0

    const-string v5, "ssid"

    const-string v1, "ssid"

    const/4 v2, 0x1

    const/16 v3, 0x20

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/mifiservice/security/Validator;->requireSafeString(Lorg/json/JSONObject;Ljava/lang/String;IIZLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 90
    :cond_f
    invoke-static {p1, v10, v7, v9}, Lcom/mifiservice/security/Validator;->requireAlphanumeric(Lorg/json/JSONObject;Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 81
    :sswitch_8
    const/4 v4, 0x0

    const-string v5, "oldpwd"

    const-string v1, "oldpwd"

    const/4 v2, 0x1

    const/16 v3, 0x40

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/mifiservice/security/Validator;->requireSafeString(Lorg/json/JSONObject;Ljava/lang/String;IIZLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "oldpwd"

    if-eqz v1, :cond_10

    .line 82
    return-object v2

    .line 84
    :cond_10
    invoke-virtual {p1, v6, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 85
    invoke-virtual {p1, v2, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 84
    invoke-static {v1, v0}, Lcom/mifiservice/security/PasswordPolicy;->check(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 79
    :sswitch_9
    const-string v1, "profile_num"

    invoke-static {p1, v1, v12, v3}, Lcom/mifiservice/security/Validator;->requireInt(Lorg/json/JSONObject;Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 62
    :sswitch_a
    const-string v1, "no"

    invoke-static {p1, v1, v11, v3}, Lcom/mifiservice/security/Validator;->requireInt(Lorg/json/JSONObject;Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_11

    .line 63
    invoke-static {p1, v1, v11, v3}, Lcom/mifiservice/security/Validator;->requireInt(Lorg/json/JSONObject;Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 65
    :cond_11
    const/4 v4, 0x0

    const-string v5, "name"

    const-string v1, "name"

    const/4 v2, 0x1

    const/16 v3, 0x40

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/mifiservice/security/Validator;->requireSafeString(Lorg/json/JSONObject;Ljava/lang/String;IIZLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_12

    .line 66
    const/4 v4, 0x0

    const-string v5, "name"

    const-string v1, "name"

    const/4 v2, 0x1

    const/16 v3, 0x40

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/mifiservice/security/Validator;->requireSafeString(Lorg/json/JSONObject;Ljava/lang/String;IIZLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 68
    :cond_12
    const/4 v4, 0x0

    const-string v5, "apn"

    const-string v1, "apn"

    const/4 v2, 0x1

    const/16 v3, 0x40

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/mifiservice/security/Validator;->requireSafeString(Lorg/json/JSONObject;Ljava/lang/String;IIZLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_13

    .line 69
    const/4 v4, 0x0

    const-string v5, "apn"

    const-string v1, "apn"

    const/4 v2, 0x1

    const/16 v3, 0x40

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/mifiservice/security/Validator;->requireSafeString(Lorg/json/JSONObject;Ljava/lang/String;IIZLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 71
    :cond_13
    const/4 v4, 0x1

    const-string v5, "user"

    const-string v1, "user"

    const/4 v2, 0x0

    const/16 v3, 0x40

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/mifiservice/security/Validator;->requireSafeString(Lorg/json/JSONObject;Ljava/lang/String;IIZLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_14

    .line 72
    const/4 v4, 0x1

    const-string v5, "user"

    const-string v1, "user"

    const/4 v2, 0x0

    const/16 v3, 0x40

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/mifiservice/security/Validator;->requireSafeString(Lorg/json/JSONObject;Ljava/lang/String;IIZLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 74
    :cond_14
    invoke-static {p1, v10, v11, v9}, Lcom/mifiservice/security/Validator;->requireAlphanumeric(Lorg/json/JSONObject;Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_15

    .line 75
    invoke-static {p1, v10, v11, v9}, Lcom/mifiservice/security/Validator;->requireAlphanumeric(Lorg/json/JSONObject;Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 77
    :cond_15
    const-string v1, "auth"

    invoke-static {p1, v1, v12, v8}, Lcom/mifiservice/security/Validator;->requireInt(Lorg/json/JSONObject;Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 57
    :sswitch_b
    const-string v1, "dns1"

    invoke-virtual {p1, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mifiservice/security/Validator;->isIPv4(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_16

    .line 58
    return-object v1

    .line 60
    :cond_16
    const-string v1, "dns2"

    invoke-virtual {p1, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mifiservice/security/Validator;->isIPv4(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    goto :goto_3

    :cond_17
    move-object v13, v1

    :goto_3
    return-object v13

    .line 52
    :sswitch_c
    const-string v1, "encryp_type"

    invoke-static {p1, v1, v12, v3}, Lcom/mifiservice/security/Validator;->requireInt(Lorg/json/JSONObject;Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_18

    .line 53
    invoke-static {p1, v1, v12, v3}, Lcom/mifiservice/security/Validator;->requireInt(Lorg/json/JSONObject;Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 55
    :cond_18
    const/4 v0, 0x4

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_18b

    const/4 v2, 0x0

    const/16 v3, 0x40

    const/4 v4, 0x1

    move-object v0, p1

    move-object v1, v10

    move-object v5, v10

    invoke-static/range {v0 .. v5}, Lcom/mifiservice/security/Validator;->requireSafeString(Lorg/json/JSONObject;Ljava/lang/String;IIZLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_18b
    const/16 v2, 0x8

    const/16 v3, 0x40

    const/4 v4, 0x0

    move-object v0, p1

    move-object v1, v10

    move-object v5, v10

    invoke-static/range {v0 .. v5}, Lcom/mifiservice/security/Validator;->requireSafeString(Lorg/json/JSONObject;Ljava/lang/String;IIZLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 48
    :sswitch_d
    const/4 v4, 0x0

    const-string v5, "ssid"

    const-string v1, "ssid"

    const/4 v2, 0x1

    const/16 v3, 0x20

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/mifiservice/security/Validator;->requireSafeString(Lorg/json/JSONObject;Ljava/lang/String;IIZLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_19

    .line 49
    const-string v1, "maxSta"

    const/16 v2, 0x20

    invoke-static {p1, v1, v11, v2}, Lcom/mifiservice/security/Validator;->requireInt(Lorg/json/JSONObject;Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    .line 50
    :cond_19
    move-object v0, v1

    .line 48
    :goto_4
    return-object v0

    .line 46
    :sswitch_e
    const-string v1, "net_mode"

    const/4 v2, 0x2

    invoke-static {p1, v1, v12, v2}, Lcom/mifiservice/security/Validator;->requireInt(Lorg/json/JSONObject;Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 44
    :sswitch_f
    const-string v1, "conn_mode"

    invoke-static {p1, v1, v12, v11}, Lcom/mifiservice/security/Validator;->requireInt(Lorg/json/JSONObject;Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 40
    :sswitch_10
    const/4 v4, 0x1

    const-string v5, "username"

    const-string v1, "username"

    const/4 v2, 0x1

    const/16 v3, 0x20

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/mifiservice/security/Validator;->requireSafeString(Lorg/json/JSONObject;Ljava/lang/String;IIZLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 41
    if-eqz v1, :cond_1a

    goto :goto_5

    .line 42
    :cond_1a
    const/4 v4, 0x1

    const-string v5, "password"

    const-string v1, "password"

    const/4 v2, 0x0

    const/16 v3, 0x40

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lcom/mifiservice/security/Validator;->requireSafeString(Lorg/json/JSONObject;Ljava/lang/String;IIZLjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 41
    :goto_5
    return-object v1

    .line 29
    :catch_0
    move-exception v0

    .line 30
    return-object v2

    nop

    :sswitch_data_0
    .sparse-switch
        0x3e8 -> :sswitch_10
        0x3ec -> :sswitch_f
        0x3ed -> :sswitch_e
        0x3ef -> :sswitch_d
        0x3f2 -> :sswitch_c
        0x3f4 -> :sswitch_b
        0x3f9 -> :sswitch_a
        0x3fa -> :sswitch_9
        0x3fc -> :sswitch_8
        0x401 -> :sswitch_7
        0x402 -> :sswitch_6
        0x41d -> :sswitch_5
        0x41e -> :sswitch_4
        0x427 -> :sswitch_3
        0x429 -> :sswitch_2
        0x42a -> :sswitch_1
        0x42b -> :sswitch_0
        0x42d -> :sswitch_0
        0x42f -> :sswitch_11
        0x430 -> :sswitch_11
        0x431 -> :sswitch_11
        0x432 -> :sswitch_11
        0x433 -> :sswitch_11
        0x434 -> :sswitch_11
        0x435 -> :sswitch_11
        0x436 -> :sswitch_11
        0x437 -> :sswitch_11
        0x438 -> :sswitch_11
    .end sparse-switch
.end method

.method private static validateAllStrings(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 3

    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mifiservice/security/Validator;->validateValue(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static validateValue(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;
    .locals 6

    instance-of v0, p1, Lorg/json/JSONObject;

    if-eqz v0, :cond_0

    check-cast p1, Lorg/json/JSONObject;

    invoke-static {p1}, Lcom/mifiservice/security/Validator;->validateAllStrings(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    instance-of v0, p1, Lorg/json/JSONArray;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    check-cast p1, Lorg/json/JSONArray;

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v0, v2, :cond_2

    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/mifiservice/security/Validator;->validateValue(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    return-object v2

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-object v1

    :cond_3
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_d

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x100

    if-le v0, v2, :cond_4

    return-object p0

    :cond_4
    const-string v0, "password"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v2, 0x7f

    const/16 v3, 0x20

    const/4 v4, 0x0

    if-nez v0, :cond_9

    const-string v0, "oldpwd"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "newpwd"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_3

    :cond_5
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge v4, v0, :cond_d

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-lt v0, v3, :cond_8

    if-eq v0, v2, :cond_8

    const/16 v5, 0x22

    if-eq v0, v5, :cond_8

    const/16 v5, 0x5c

    if-eq v0, v5, :cond_8

    const/16 v5, 0x60

    if-eq v0, v5, :cond_8

    const/16 v5, 0x24

    if-eq v0, v5, :cond_8

    const/16 v5, 0x3b

    if-eq v0, v5, :cond_8

    const/16 v5, 0x7c

    if-eq v0, v5, :cond_8

    const/16 v5, 0x26

    if-eq v0, v5, :cond_8

    const/16 v5, 0x3c

    if-eq v0, v5, :cond_8

    const/16 v5, 0x3e

    if-ne v0, v5, :cond_7

    goto :goto_2

    :cond_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_8
    :goto_2
    return-object p0

    :cond_9
    :goto_3
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v5, 0x40

    if-le v0, v5, :cond_a

    return-object p0

    :cond_a
    :goto_4
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge v4, v0, :cond_d

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-lt v0, v3, :cond_c

    if-ne v0, v2, :cond_b

    goto :goto_5

    :cond_b
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_c
    :goto_5
    return-object p0

    :cond_d
    return-object v1
.end method

.method private static validateHardware(ILorg/json/JSONObject;)Ljava/lang/String;
    .locals 5

    const/16 v0, 0x42f

    const/4 v1, 0x0

    if-ne p0, v0, :cond_1

    const-string p0, "action"

    const-string v0, ""

    invoke-virtual {p1, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "setBand"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "band"

    invoke-virtual {p1, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "auto"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "B1"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "B3"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "B5"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "B8"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "B40"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    return-object p0

    :cond_0
    return-object v1

    :cond_1
    const/16 v0, 0x430

    if-ne p0, v0, :cond_3

    const-string p0, "txPower"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, ""

    invoke-virtual {p1, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "low"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "medium"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "high"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    return-object p0

    :cond_2
    return-object v1

    :cond_3
    const/16 v0, 0x431

    if-ne p0, v0, :cond_5

    const-string p0, "intervalSec"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/16 v0, 0x1e

    const/16 v1, 0x258

    invoke-static {p1, p0, v0, v1}, Lcom/mifiservice/security/Validator;->requireInt(Lorg/json/JSONObject;Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4
    return-object v1

    :cond_5
    const/16 v0, 0x432

    if-ne p0, v0, :cond_8

    const-string p0, "action"

    const-string v0, "list"

    invoke-virtual {p1, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "delete"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    move-object v0, p1

    const-string p0, "id"

    move-object v1, p0

    const/4 v2, 0x1

    const/16 v3, 0x20

    const/4 v4, 0x0

    invoke-static/range {v0 .. p0}, Lcom/mifiservice/security/Validator;->requireSafeString(Lorg/json/JSONObject;Ljava/lang/String;IIZLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_6
    const-string v0, "seed"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    move-object v0, p1

    const-string p0, "text"

    move-object v1, p0

    const/4 v2, 0x1

    const/16 v3, 0x100

    const/4 v4, 0x0

    invoke-static/range {v0 .. p0}, Lcom/mifiservice/security/Validator;->requireSafeString(Lorg/json/JSONObject;Ljava/lang/String;IIZLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_7
    return-object v1

    :cond_8
    const/16 v0, 0x434

    if-ne p0, v0, :cond_a

    const-string p0, "action"

    const-string v0, ""

    invoke-virtual {p1, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "set"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    const-string p0, "mode"

    invoke-virtual {p1, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "off"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "64"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "65"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "66"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    return-object p0

    :cond_9
    return-object v1

    :cond_a
    const/16 v0, 0x435

    if-ne p0, v0, :cond_d

    const-string p0, "maxFreqMhz"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 v0, 0x190

    const/16 v2, 0x4b0

    invoke-static {p1, p0, v0, v2}, Lcom/mifiservice/security/Validator;->requireInt(Lorg/json/JSONObject;Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_b

    return-object p0

    :cond_b
    const-string p0, "zramLimitMB"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x0

    const/16 v1, 0x100

    invoke-static {p1, p0, v0, v1}, Lcom/mifiservice/security/Validator;->requireInt(Lorg/json/JSONObject;Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_c
    return-object v1

    :cond_d
    const/16 v0, 0x436

    if-ne p0, v0, :cond_f

    const-string p0, "rebootHour"

    invoke-virtual {p1, p0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x0

    const/16 v1, 0x17

    invoke-static {p1, p0, v0, v1}, Lcom/mifiservice/security/Validator;->requireInt(Lorg/json/JSONObject;Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_e
    return-object v1

    :cond_f
    const/16 v0, 0x438

    if-ne p0, v0, :cond_10

    const-string p0, "action"

    const-string v0, ""

    invoke-virtual {p1, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v2, "send"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_10

    const-string p0, "mac"

    invoke-virtual {p1, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mifiservice/security/Validator;->isMac(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_10

    return-object p0

    :cond_10
    return-object v1
.end method
