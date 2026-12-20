.class public final Lcom/otatracker/vivo/SafeNet;
.super Ljava/lang/Object;
.source "SafeNet.java"


# static fields
.field private static final IMEI:Ljava/util/regex/Pattern;

.field private static final LANGUAGE:Ljava/util/regex/Pattern;

.field private static final MAX_REDIRECTS:I = 0x5

.field private static final MAX_RESPONSE_BYTES:I = 0x200000

.field private static final PLAIN_W_BUILD:Ljava/util/regex/Pattern;

.field private static final RANDOM:Ljava/security/SecureRandom;

.field private static final TOKEN:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 19
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    sput-object v0, Lcom/otatracker/vivo/SafeNet;->RANDOM:Ljava/security/SecureRandom;

    .line 21
    const-string v0, "^[A-Za-z0-9_.-]+$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/otatracker/vivo/SafeNet;->TOKEN:Ljava/util/regex/Pattern;

    .line 22
    const-string v0, "^[A-Za-z]{2,3}(?:[_-][A-Za-z0-9]{2,8})?$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/otatracker/vivo/SafeNet;->LANGUAGE:Ljava/util/regex/Pattern;

    .line 23
    const-string v0, "^\\d{14,16}$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/otatracker/vivo/SafeNet;->IMEI:Ljava/util/regex/Pattern;

    .line 24
    const-string v0, "^\\d+(?:\\.\\d+){2,}\\.W\\d+$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/otatracker/vivo/SafeNet;->PLAIN_W_BUILD:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    return-void
.end method

.method public static checkOfficialUrl(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/otatracker/vivo/OtaException;
        }
    .end annotation

    .line 102
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/otatracker/vivo/SafeNet;->isOfficialUrl(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_8

    .line 105
    return-void

    .line 103
    :cond_8
    new-instance p0, Lcom/otatracker/vivo/OtaException;

    const-string v0, "Refusing non-official OTA URL"

    invoke-direct {p0, v0}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static isOfficialUrl(Ljava/lang/String;)Z
    .registers 2

    .line 52
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/otatracker/vivo/SafeNet;->isOfficialUrl(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static isOfficialUrl(Ljava/lang/String;Z)Z
    .registers 6

    .line 56
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 57
    return v0

    .line 59
    :cond_4
    move v1, v0

    :goto_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_1c

    .line 60
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 61
    const/16 v3, 0x20

    if-lt v2, v3, :cond_1b

    const/16 v3, 0x7f

    if-ne v2, v3, :cond_18

    goto :goto_1b

    .line 59
    :cond_18
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 62
    :cond_1b
    :goto_1b
    return v0

    .line 65
    :cond_1c
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 66
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_27

    .line 67
    return v0

    .line 70
    :cond_27
    :try_start_27
    new-instance v1, Ljava/net/URI;

    invoke-direct {v1, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 71
    const-string p0, "https"

    invoke-virtual {v1}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_39

    .line 72
    return v0

    .line 74
    :cond_39
    invoke-virtual {v1}, Ljava/net/URI;->getRawUserInfo()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_9d

    invoke-virtual {v1}, Ljava/net/URI;->getUserInfo()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_46

    goto :goto_9d

    .line 77
    :cond_46
    invoke-virtual {v1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object p0

    .line 78
    if-eqz p0, :cond_9c

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_53

    goto :goto_9c

    .line 81
    :cond_53
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 82
    invoke-virtual {v1}, Ljava/net/URI;->getPort()I

    move-result v1

    .line 83
    const/4 v2, -0x1

    if-eq v1, v2, :cond_65

    const/16 v2, 0x1bb

    if-eq v1, v2, :cond_65

    .line 84
    return v0

    .line 86
    :cond_65
    const-string v1, "vivoglobal.com"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_9b

    const-string v1, ".vivoglobal.com"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_77

    goto :goto_9b

    .line 89
    :cond_77
    if-eqz p1, :cond_9a

    const-string p1, "vivo.com"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_99

    const-string p1, "vivo.com.cn"

    .line 90
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_99

    const-string p1, ".vivo.com"

    .line 91
    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_99

    const-string p1, ".vivo.com.cn"

    .line 92
    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0
    :try_end_97
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_97} :catch_9e

    if-eqz p0, :cond_9a

    .line 93
    :cond_99
    return v2

    .line 95
    :cond_9a
    return v0

    .line 87
    :cond_9b
    :goto_9b
    return v2

    .line 79
    :cond_9c
    :goto_9c
    return v0

    .line 75
    :cond_9d
    :goto_9d
    return v0

    .line 96
    :catch_9e
    move-exception p0

    .line 97
    return v0
.end method

.method private static openOfficial(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/net/HttpURLConnection;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 117
    if-nez p0, :cond_5

    const-string p0, ""

    goto :goto_9

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 118
    :goto_9
    const/4 v0, 0x0

    move v1, v0

    :goto_b
    const-string v2, "Too many redirects"

    const/4 v3, 0x5

    if-gt v1, v3, :cond_a4

    .line 119
    invoke-static {p0, v0}, Lcom/otatracker/vivo/SafeNet;->isOfficialUrl(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_9c

    .line 122
    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v4

    check-cast v4, Ljava/net/HttpURLConnection;

    .line 124
    :try_start_21
    invoke-virtual {v4, p1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 125
    invoke-virtual {v4, p3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 126
    invoke-virtual {v4, p4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 127
    invoke-virtual {v4, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 128
    const-string v5, "User-Agent"

    const-string v6, "VivoOtaTracker/1.0 (Android)"

    invoke-virtual {v4, v5, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    const-string v5, "Accept-Encoding"

    const-string v6, "identity"

    invoke-virtual {v4, v5, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 130
    if-eqz p2, :cond_42

    .line 131
    const-string v5, "Range"

    invoke-virtual {v4, v5, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 133
    :cond_42
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v5

    .line 134
    const/16 v6, 0x12d

    if-eq v5, v6, :cond_5c

    const/16 v6, 0x12e

    if-eq v5, v6, :cond_5c

    const/16 v6, 0x12f

    if-eq v5, v6, :cond_5c

    const/16 v6, 0x133

    if-eq v5, v6, :cond_5c

    const/16 v6, 0x134

    if-ne v5, v6, :cond_5b

    goto :goto_5c

    .line 147
    :cond_5b
    return-object v4

    .line 135
    :cond_5c
    :goto_5c
    const-string v5, "Location"

    invoke-virtual {v4, v5}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 136
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 137
    if-eqz v5, :cond_8f

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_8f

    .line 140
    if-eq v1, v3, :cond_89

    .line 143
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 144
    new-instance p0, Ljava/net/URL;

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v2, v3}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p0

    .line 145
    nop

    .line 118
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 141
    :cond_89
    new-instance p0, Lcom/otatracker/vivo/OtaException;

    invoke-direct {p0, v2}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 138
    :cond_8f
    new-instance p0, Lcom/otatracker/vivo/OtaException;

    const-string p1, "Redirect response missing Location header"

    invoke-direct {p0, p1}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_97
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_97} :catch_97

    .line 148
    :catch_97
    move-exception p0

    .line 149
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 150
    throw p0

    .line 120
    :cond_9c
    new-instance p0, Lcom/otatracker/vivo/OtaException;

    const-string p1, "Refusing redirect to non-official URL"

    invoke-direct {p0, p1}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 153
    :cond_a4
    new-instance p0, Lcom/otatracker/vivo/OtaException;

    invoke-direct {p0, v2}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static openOfficialHead(Ljava/lang/String;)Ljava/net/HttpURLConnection;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 108
    const/16 v0, 0x3a98

    const/16 v1, 0x7530

    const-string v2, "HEAD"

    const/4 v3, 0x0

    invoke-static {p0, v2, v3, v0, v1}, Lcom/otatracker/vivo/SafeNet;->openOfficial(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/net/HttpURLConnection;

    move-result-object p0

    return-object p0
.end method

.method public static openOfficialRange(Ljava/lang/String;JJ)Ljava/net/HttpURLConnection;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 112
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bytes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "-"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x3a98

    const p3, 0xafc8

    const-string p4, "GET"

    invoke-static {p0, p4, p1, p2, p3}, Lcom/otatracker/vivo/SafeNet;->openOfficial(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/net/HttpURLConnection;

    move-result-object p0

    return-object p0
.end method

.method public static readLimited(Ljava/io/InputStream;)[B
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/otatracker/vivo/OtaException;
        }
    .end annotation

    .line 157
    if-eqz p0, :cond_2d

    .line 160
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 161
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 162
    const/4 v2, 0x0

    move v3, v2

    .line 164
    :goto_d
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_28

    .line 165
    if-nez v4, :cond_17

    .line 166
    goto :goto_d

    .line 168
    :cond_17
    add-int/2addr v3, v4

    .line 169
    const/high16 v5, 0x200000

    if-gt v3, v5, :cond_20

    .line 172
    invoke-virtual {v0, v1, v2, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_d

    .line 170
    :cond_20
    new-instance p0, Lcom/otatracker/vivo/OtaException;

    const-string v0, "Response exceeds 2097152 byte limit"

    invoke-direct {p0, v0}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 174
    :cond_28
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    .line 158
    :cond_2d
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Response stream is null"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static replaceSuffix(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 290
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 291
    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_44

    .line 292
    check-cast v0, Ljava/lang/String;

    .line 293
    invoke-virtual {v0, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_44

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v2, v3

    add-int/2addr v1, v2

    const/16 v2, 0xc0

    if-gt v1, v2, :cond_44

    .line 294
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    sub-int/2addr v2, p2

    const/4 p2, 0x0

    invoke-virtual {v0, p2, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 297
    :cond_44
    return-void
.end method

.method public static sanitizeForm(Ljava/util/Map;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/otatracker/vivo/OtaException;
        }
    .end annotation

    .line 197
    if-eqz p0, :cond_1fb

    .line 200
    const-string v0, "model"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lcom/otatracker/vivo/SafeNet;->TOKEN:Ljava/util/regex/Pattern;

    const/16 v3, 0x40

    const/4 v4, 0x1

    invoke-static {v1, v0, v3, v2, v4}, Lcom/otatracker/vivo/SafeNet;->validate(Ljava/lang/Object;Ljava/lang/String;ILjava/util/regex/Pattern;Z)Ljava/lang/String;

    move-result-object v1

    .line 201
    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 203
    const-string v0, "dModel"

    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    const/4 v5, 0x0

    if-eqz v2, :cond_2a

    .line 204
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    sget-object v6, Lcom/otatracker/vivo/SafeNet;->TOKEN:Ljava/util/regex/Pattern;

    invoke-static {v2, v0, v3, v6, v5}, Lcom/otatracker/vivo/SafeNet;->validate(Ljava/lang/Object;Ljava/lang/String;ILjava/util/regex/Pattern;Z)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 207
    :cond_2a
    const-string v0, "imei"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 209
    const/16 v6, 0x10

    if-eqz v2, :cond_4d

    instance-of v7, v2, Ljava/lang/String;

    if-eqz v7, :cond_46

    move-object v7, v2

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_46

    goto :goto_4d

    .line 212
    :cond_46
    sget-object v7, Lcom/otatracker/vivo/SafeNet;->IMEI:Ljava/util/regex/Pattern;

    invoke-static {v2, v0, v6, v7, v4}, Lcom/otatracker/vivo/SafeNet;->validate(Ljava/lang/Object;Ljava/lang/String;ILjava/util/regex/Pattern;Z)Ljava/lang/String;

    move-result-object v2

    goto :goto_51

    .line 210
    :cond_4d
    :goto_4d
    invoke-static {}, Lcom/otatracker/vivo/SafeNet;->syntheticImei()Ljava/lang/String;

    move-result-object v2

    .line 214
    :goto_51
    invoke-interface {p0, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 216
    const-string v0, "public_model"

    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_69

    .line 217
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    sget-object v7, Lcom/otatracker/vivo/SafeNet;->TOKEN:Ljava/util/regex/Pattern;

    invoke-static {v2, v0, v3, v7, v5}, Lcom/otatracker/vivo/SafeNet;->validate(Ljava/lang/Object;Ljava/lang/String;ILjava/util/regex/Pattern;Z)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 220
    :cond_69
    nop

    .line 221
    const-string v0, "hwVer"

    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_98

    .line 222
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    sget-object v7, Lcom/otatracker/vivo/SafeNet;->TOKEN:Ljava/util/regex/Pattern;

    invoke-static {v2, v0, v3, v7, v5}, Lcom/otatracker/vivo/SafeNet;->validate(Ljava/lang/Object;Ljava/lang/String;ILjava/util/regex/Pattern;Z)Ljava/lang/String;

    move-result-object v2

    .line 223
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_95

    .line 224
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "MA"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 226
    :cond_95
    invoke-interface {p0, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 229
    :cond_98
    const-string v0, "swVer"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lcom/otatracker/vivo/SafeNet;->TOKEN:Ljava/util/regex/Pattern;

    const/16 v7, 0x80

    invoke-static {v1, v0, v7, v2, v4}, Lcom/otatracker/vivo/SafeNet;->validate(Ljava/lang/Object;Ljava/lang/String;ILjava/util/regex/Pattern;Z)Ljava/lang/String;

    move-result-object v1

    .line 230
    nop

    .line 231
    sget-object v2, Lcom/otatracker/vivo/SafeNet;->PLAIN_W_BUILD:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->matches()Z

    move-result v2

    if-eqz v2, :cond_c7

    .line 232
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ".V000L1"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_c8

    .line 231
    :cond_c7
    move-object v2, v1

    .line 234
    :goto_c8
    invoke-interface {p0, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 235
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v4, "fullVer"

    const-string v8, "version"

    if-nez v0, :cond_db

    .line 236
    invoke-static {p0, v8, v1, v2}, Lcom/otatracker/vivo/SafeNet;->replaceSuffix(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 237
    invoke-static {p0, v4, v1, v2}, Lcom/otatracker/vivo/SafeNet;->replaceSuffix(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 240
    :cond_db
    invoke-interface {p0, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const/16 v1, 0xc0

    if-eqz v0, :cond_f0

    .line 241
    invoke-interface {p0, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sget-object v2, Lcom/otatracker/vivo/SafeNet;->TOKEN:Ljava/util/regex/Pattern;

    invoke-static {v0, v8, v1, v2, v5}, Lcom/otatracker/vivo/SafeNet;->validate(Ljava/lang/Object;Ljava/lang/String;ILjava/util/regex/Pattern;Z)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v8, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 243
    :cond_f0
    invoke-interface {p0, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_103

    .line 244
    invoke-interface {p0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    sget-object v2, Lcom/otatracker/vivo/SafeNet;->TOKEN:Ljava/util/regex/Pattern;

    invoke-static {v0, v4, v1, v2, v5}, Lcom/otatracker/vivo/SafeNet;->validate(Ljava/lang/Object;Ljava/lang/String;ILjava/util/regex/Pattern;Z)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 247
    :cond_103
    const-string v0, "vgcSwVer"

    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_122

    .line 248
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const/16 v2, 0x20

    sget-object v4, Lcom/otatracker/vivo/SafeNet;->TOKEN:Ljava/util/regex/Pattern;

    invoke-static {v1, v0, v2, v4, v5}, Lcom/otatracker/vivo/SafeNet;->validate(Ljava/lang/Object;Ljava/lang/String;ILjava/util/regex/Pattern;Z)Ljava/lang/String;

    move-result-object v1

    .line 249
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_11f

    const-string v1, "17.2.1"

    :cond_11f
    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 251
    :cond_122
    const-string v0, "vgcCu"

    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13f

    .line 252
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lcom/otatracker/vivo/SafeNet;->TOKEN:Ljava/util/regex/Pattern;

    invoke-static {v1, v0, v6, v2, v5}, Lcom/otatracker/vivo/SafeNet;->validate(Ljava/lang/Object;Ljava/lang/String;ILjava/util/regex/Pattern;Z)Ljava/lang/String;

    move-result-object v1

    .line 253
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_13c

    const-string v1, "V000"

    :cond_13c
    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 255
    :cond_13f
    const-string v0, "ch"

    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15c

    .line 256
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lcom/otatracker/vivo/SafeNet;->TOKEN:Ljava/util/regex/Pattern;

    invoke-static {v1, v0, v6, v2, v5}, Lcom/otatracker/vivo/SafeNet;->validate(Ljava/lang/Object;Ljava/lang/String;ILjava/util/regex/Pattern;Z)Ljava/lang/String;

    move-result-object v1

    .line 257
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_159

    const-string v1, "N"

    :cond_159
    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 259
    :cond_15c
    const-string v0, "cu"

    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_179

    .line 260
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lcom/otatracker/vivo/SafeNet;->TOKEN:Ljava/util/regex/Pattern;

    invoke-static {v1, v0, v6, v2, v5}, Lcom/otatracker/vivo/SafeNet;->validate(Ljava/lang/Object;Ljava/lang/String;ILjava/util/regex/Pattern;Z)Ljava/lang/String;

    move-result-object v1

    .line 261
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_176

    const-string v1, "N"

    :cond_176
    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 263
    :cond_179
    nop

    .line 264
    const-string v0, "cy"

    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "IN"

    if-eqz v1, :cond_199

    .line 265
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sget-object v4, Lcom/otatracker/vivo/SafeNet;->TOKEN:Ljava/util/regex/Pattern;

    invoke-static {v1, v0, v6, v4, v5}, Lcom/otatracker/vivo/SafeNet;->validate(Ljava/lang/Object;Ljava/lang/String;ILjava/util/regex/Pattern;Z)Ljava/lang/String;

    move-result-object v1

    .line 266
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_195

    .line 267
    goto :goto_196

    .line 266
    :cond_195
    move-object v2, v1

    .line 269
    :goto_196
    invoke-interface {p0, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 271
    :cond_199
    const-string v0, "countrycode"

    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b6

    .line 272
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sget-object v4, Lcom/otatracker/vivo/SafeNet;->TOKEN:Ljava/util/regex/Pattern;

    invoke-static {v1, v0, v6, v4, v5}, Lcom/otatracker/vivo/SafeNet;->validate(Ljava/lang/Object;Ljava/lang/String;ILjava/util/regex/Pattern;Z)Ljava/lang/String;

    move-result-object v1

    .line 273
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1b2

    goto :goto_1b3

    :cond_1b2
    move-object v2, v1

    :goto_1b3
    invoke-interface {p0, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 275
    :cond_1b6
    const-string v0, "language"

    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d3

    .line 276
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lcom/otatracker/vivo/SafeNet;->LANGUAGE:Ljava/util/regex/Pattern;

    invoke-static {v1, v0, v6, v2, v5}, Lcom/otatracker/vivo/SafeNet;->validate(Ljava/lang/Object;Ljava/lang/String;ILjava/util/regex/Pattern;Z)Ljava/lang/String;

    move-result-object v1

    .line 277
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1d0

    const-string v1, "en_IN"

    :cond_1d0
    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 280
    :cond_1d3
    const-string v0, "oem"

    invoke-static {p0, v0, v7}, Lcom/otatracker/vivo/SafeNet;->validateLoose(Ljava/util/Map;Ljava/lang/String;I)V

    .line 281
    const-string v0, "romVersion"

    const/16 v1, 0x100

    invoke-static {p0, v0, v1}, Lcom/otatracker/vivo/SafeNet;->validateLoose(Ljava/util/Map;Ljava/lang/String;I)V

    .line 282
    const-string v0, "oemProjects"

    const/16 v1, 0x200

    invoke-static {p0, v0, v1}, Lcom/otatracker/vivo/SafeNet;->validateLoose(Ljava/util/Map;Ljava/lang/String;I)V

    .line 283
    const-string v0, "verName"

    invoke-static {p0, v0, v3}, Lcom/otatracker/vivo/SafeNet;->validateLoose(Ljava/util/Map;Ljava/lang/String;I)V

    .line 284
    const-string v0, "s_n"

    invoke-static {p0, v0, v7}, Lcom/otatracker/vivo/SafeNet;->validateLoose(Ljava/util/Map;Ljava/lang/String;I)V

    .line 285
    const-string v0, "ne"

    invoke-static {p0, v0, v7}, Lcom/otatracker/vivo/SafeNet;->validateLoose(Ljava/util/Map;Ljava/lang/String;I)V

    .line 286
    const-string v0, "si"

    invoke-static {p0, v0, v7}, Lcom/otatracker/vivo/SafeNet;->validateLoose(Ljava/util/Map;Ljava/lang/String;I)V

    .line 287
    return-void

    .line 198
    :cond_1fb
    new-instance p0, Lcom/otatracker/vivo/OtaException;

    const-string v0, "Missing OTA parameters"

    invoke-direct {p0, v0}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static syntheticImei()Ljava/lang/String;
    .registers 6

    .line 30
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0xf

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 31
    const-string v1, "86"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    const/4 v1, 0x0

    move v2, v1

    :goto_e
    const/16 v3, 0xc

    const/16 v4, 0xa

    if-ge v2, v3, :cond_23

    .line 33
    sget-object v3, Lcom/otatracker/vivo/SafeNet;->RANDOM:Ljava/security/SecureRandom;

    invoke-virtual {v3, v4}, Ljava/security/SecureRandom;->nextInt(I)I

    move-result v3

    add-int/lit8 v3, v3, 0x30

    int-to-char v3, v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 32
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 35
    :cond_23
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 36
    nop

    .line 37
    move v2, v1

    :goto_29
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_4c

    .line 38
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    sub-int/2addr v3, v1

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    add-int/lit8 v3, v3, -0x30

    .line 39
    and-int/lit8 v5, v1, 0x1

    if-nez v5, :cond_48

    .line 40
    mul-int/lit8 v3, v3, 0x2

    .line 41
    const/16 v5, 0x9

    if-le v3, v5, :cond_48

    .line 42
    add-int/lit8 v3, v3, -0x9

    .line 45
    :cond_48
    add-int/2addr v2, v3

    .line 37
    add-int/lit8 v1, v1, 0x1

    goto :goto_29

    .line 47
    :cond_4c
    rem-int/2addr v2, v4

    rsub-int/lit8 v1, v2, 0xa

    rem-int/2addr v1, v4

    .line 48
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static validate(Ljava/lang/Object;Ljava/lang/String;ILjava/util/regex/Pattern;Z)Ljava/lang/String;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/otatracker/vivo/OtaException;
        }
    .end annotation

    .line 301
    const-string v0, " is required"

    const-string v1, ""

    if-nez p0, :cond_20

    .line 302
    if-nez p4, :cond_9

    .line 305
    return-object v1

    .line 303
    :cond_9
    new-instance p0, Lcom/otatracker/vivo/OtaException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 307
    :cond_20
    instance-of v2, p0, Ljava/lang/String;

    if-eqz v2, :cond_97

    .line 310
    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 311
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4a

    .line 312
    if-nez p4, :cond_33

    .line 315
    return-object v1

    .line 313
    :cond_33
    new-instance p0, Lcom/otatracker/vivo/OtaException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 317
    :cond_4a
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p4

    if-gt p4, p2, :cond_74

    .line 320
    invoke-virtual {p3, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/regex/Matcher;->matches()Z

    move-result p2

    if-eqz p2, :cond_5b

    .line 323
    return-object p0

    .line 321
    :cond_5b
    new-instance p0, Lcom/otatracker/vivo/OtaException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " contains unsupported characters"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 318
    :cond_74
    new-instance p0, Lcom/otatracker/vivo/OtaException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " is too long (max "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 308
    :cond_97
    new-instance p0, Lcom/otatracker/vivo/OtaException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " must be a string"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static validateLoose(Ljava/util/Map;Ljava/lang/String;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/otatracker/vivo/OtaException;
        }
    .end annotation

    .line 327
    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 328
    return-void

    .line 330
    :cond_7
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 331
    if-nez v0, :cond_13

    .line 332
    const-string p2, ""

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 333
    return-void

    .line 335
    :cond_13
    instance-of p0, v0, Ljava/lang/String;

    if-eqz p0, :cond_72

    .line 338
    check-cast v0, Ljava/lang/String;

    .line 339
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0

    if-gt p0, p2, :cond_4f

    .line 342
    const/4 p0, 0x0

    :goto_20
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p2

    if-ge p0, p2, :cond_4e

    .line 343
    invoke-virtual {v0, p0}, Ljava/lang/String;->charAt(I)C

    move-result p2

    .line 344
    const/16 v1, 0x20

    if-lt p2, v1, :cond_35

    const/16 v1, 0x7f

    if-eq p2, v1, :cond_35

    .line 342
    add-int/lit8 p0, p0, 0x1

    goto :goto_20

    .line 345
    :cond_35
    new-instance p0, Lcom/otatracker/vivo/OtaException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " contains control characters"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 348
    :cond_4e
    return-void

    .line 340
    :cond_4f
    new-instance p0, Lcom/otatracker/vivo/OtaException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " is too long (max "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 336
    :cond_72
    new-instance p0, Lcom/otatracker/vivo/OtaException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " must be a string"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static verifyEnvelope([BI)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/otatracker/vivo/OtaException;
        }
    .end annotation

    .line 178
    if-eqz p0, :cond_46

    .line 181
    const/16 v0, 0x10

    if-lt p1, v0, :cond_3e

    array-length v0, p0

    if-ge p1, v0, :cond_3e

    array-length v0, p0

    sub-int/2addr v0, p1

    and-int/lit8 v0, v0, 0xf

    if-nez v0, :cond_3e

    .line 184
    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    .line 185
    const/16 v1, 0xa

    sub-int/2addr p1, v1

    invoke-virtual {v0, p0, v1, p1}, Ljava/util/zip/CRC32;->update([BII)V

    .line 186
    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v2

    .line 187
    nop

    .line 188
    const-wide/16 v4, 0x0

    const/4 p1, 0x2

    :goto_22
    if-ge p1, v1, :cond_31

    .line 189
    const/16 v0, 0x8

    shl-long/2addr v4, v0

    aget-byte v0, p0, p1

    int-to-long v6, v0

    const-wide/16 v8, 0xff

    and-long/2addr v6, v8

    or-long/2addr v4, v6

    .line 188
    add-int/lit8 p1, p1, 0x1

    goto :goto_22

    .line 191
    :cond_31
    cmp-long p0, v4, v2

    if-nez p0, :cond_36

    .line 194
    return-void

    .line 192
    :cond_36
    new-instance p0, Lcom/otatracker/vivo/OtaException;

    const-string p1, "OTA response envelope CRC mismatch"

    invoke-direct {p0, p1}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 182
    :cond_3e
    new-instance p0, Lcom/otatracker/vivo/OtaException;

    const-string p1, "Unexpected OTA response envelope layout"

    invoke-direct {p0, p1}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 179
    :cond_46
    new-instance p0, Lcom/otatracker/vivo/OtaException;

    const-string p1, "Empty response envelope"

    invoke-direct {p0, p1}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
