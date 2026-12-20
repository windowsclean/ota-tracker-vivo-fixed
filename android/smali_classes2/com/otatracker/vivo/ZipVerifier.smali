.class public final Lcom/otatracker/vivo/ZipVerifier;
.super Ljava/lang/Object;
.source "ZipVerifier.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/otatracker/vivo/ZipVerifier$Entry;,
        Lcom/otatracker/vivo/ZipVerifier$HeadInfo;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nZipVerifier.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ZipVerifier.kt\ncom/otatracker/vivo/ZipVerifier\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,305:1\n1557#2:306\n1628#2,3:307\n1#3:310\n*S KotlinDebug\n*F\n+ 1 ZipVerifier.kt\ncom/otatracker/vivo/ZipVerifier\n*L\n133#1:306\n133#1:307,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000X\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010$\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u000f\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u000212B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0018\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u00052\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0010J\u001a\u0010\u0011\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u00052\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0002J\u0010\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u000e\u001a\u00020\u0005H\u0002J \u0010\u0014\u001a\u00020\u00072\u0006\u0010\u000e\u001a\u00020\u00052\u0006\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u0016H\u0002J \u0010\u0018\u001a\u00020\u00072\u0006\u0010\u000e\u001a\u00020\u00052\u0006\u0010\u0019\u001a\u00020\u00162\u0006\u0010\u001a\u001a\u00020\u001bH\u0002J\u0018\u0010\u001c\u001a\u00020\u00072\u0006\u0010\u001d\u001a\u00020\u00072\u0006\u0010\u001e\u001a\u00020\u001fH\u0002J\u001c\u0010 \u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00050!2\u0006\u0010\"\u001a\u00020\u0005H\u0002J \u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020\u00072\u0006\u0010&\u001a\u00020\u001f2\u0006\u0010\'\u001a\u00020\u0007H\u0002J\u0018\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020\u00072\u0006\u0010\'\u001a\u00020\u0007H\u0002J \u0010(\u001a\u00020$2\u0006\u0010%\u001a\u00020\u00072\u0006\u0010&\u001a\u00020\u001f2\u0006\u0010)\u001a\u00020\u0007H\u0002J,\u0010*\u001a\u00020\u001f2\u0006\u0010+\u001a\u00020\u00072\u0006\u0010)\u001a\u00020\u00072\u0008\u0008\u0002\u0010,\u001a\u00020\u001f2\u0008\u0008\u0002\u0010-\u001a\u00020\u001fH\u0002J\u0018\u0010.\u001a\u00020\u001f2\u0006\u0010%\u001a\u00020\u00072\u0006\u0010&\u001a\u00020\u001fH\u0002J\u0018\u0010/\u001a\u00020\u00162\u0006\u0010%\u001a\u00020\u00072\u0006\u0010&\u001a\u00020\u001fH\u0002J\u0018\u00100\u001a\u00020\u00162\u0006\u0010%\u001a\u00020\u00072\u0006\u0010&\u001a\u00020\u001fH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u00063"
    }
    d2 = {
        "Lcom/otatracker/vivo/ZipVerifier;",
        "",
        "<init>",
        "()V",
        "UA",
        "",
        "EOCD_SIG",
        "",
        "LOCATOR_SIG",
        "ZIP64_EOCD_SIG",
        "CD_SIG",
        "LFH_SIG",
        "verify",
        "Lcom/otatracker/vivo/ZipVerification;",
        "url",
        "profile",
        "Lcom/otatracker/vivo/DeviceProfile;",
        "verifyInternal",
        "head",
        "Lcom/otatracker/vivo/ZipVerifier$HeadInfo;",
        "range",
        "start",
        "",
        "end",
        "readSmallEntry",
        "zipSize",
        "entry",
        "Lcom/otatracker/vivo/ZipVerifier$Entry;",
        "inflateRaw",
        "raw",
        "expectedSize",
        "",
        "parseKeyValues",
        "",
        "text",
        "startsWith",
        "",
        "data",
        "offset",
        "prefix",
        "matchesAt",
        "needle",
        "lastIndexOf",
        "haystack",
        "from",
        "to",
        "u16",
        "u32",
        "u64",
        "Entry",
        "HeadInfo",
        "app_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I

.field private static final CD_SIG:[B

.field private static final EOCD_SIG:[B

.field public static final INSTANCE:Lcom/otatracker/vivo/ZipVerifier;

.field private static final LFH_SIG:[B

.field private static final LOCATOR_SIG:[B

.field private static final UA:Ljava/lang/String; = "VivoOtaTracker/1.0 (Android)"

.field private static final ZIP64_EOCD_SIG:[B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/otatracker/vivo/ZipVerifier;

    invoke-direct {v0}, Lcom/otatracker/vivo/ZipVerifier;-><init>()V

    sput-object v0, Lcom/otatracker/vivo/ZipVerifier;->INSTANCE:Lcom/otatracker/vivo/ZipVerifier;

    const/4 v0, 0x4

    .line 28
    new-array v1, v0, [B

    fill-array-data v1, :array_0

    sput-object v1, Lcom/otatracker/vivo/ZipVerifier;->EOCD_SIG:[B

    .line 29
    new-array v1, v0, [B

    fill-array-data v1, :array_1

    sput-object v1, Lcom/otatracker/vivo/ZipVerifier;->LOCATOR_SIG:[B

    .line 30
    new-array v1, v0, [B

    fill-array-data v1, :array_2

    sput-object v1, Lcom/otatracker/vivo/ZipVerifier;->ZIP64_EOCD_SIG:[B

    .line 31
    new-array v1, v0, [B

    fill-array-data v1, :array_3

    sput-object v1, Lcom/otatracker/vivo/ZipVerifier;->CD_SIG:[B

    .line 32
    new-array v0, v0, [B

    fill-array-data v0, :array_4

    sput-object v0, Lcom/otatracker/vivo/ZipVerifier;->LFH_SIG:[B

    const/16 v0, 0x8

    sput v0, Lcom/otatracker/vivo/ZipVerifier;->$stable:I

    return-void

    :array_0
    .array-data 1
        0x50t
        0x4bt
        0x5t
        0x6t
    .end array-data

    :array_1
    .array-data 1
        0x50t
        0x4bt
        0x6t
        0x7t
    .end array-data

    :array_2
    .array-data 1
        0x50t
        0x4bt
        0x6t
        0x6t
    .end array-data

    :array_3
    .array-data 1
        0x50t
        0x4bt
        0x1t
        0x2t
    .end array-data

    :array_4
    .array-data 1
        0x50t
        0x4bt
        0x3t
        0x4t
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final head(Ljava/lang/String;)Lcom/otatracker/vivo/ZipVerifier$HeadInfo;
    .locals 5

    const-string v0, "HEAD returned HTTP "

    .line 161
    invoke-static {p1}, Lcom/otatracker/vivo/SafeNet;->openOfficialHead(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object p1

    .line 163
    :try_start_0
    .line 169
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_2

    .line 171
    const-string v0, "Content-Length"

    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {v0}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    const-wide/16 v0, -0x1

    :goto_0
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_1

    .line 173
    new-instance v2, Lcom/otatracker/vivo/ZipVerifier$HeadInfo;

    const-string v3, "ETag"

    invoke-virtual {p1, v3}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "Last-Modified"

    invoke-virtual {p1, v4}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v0, v1, v3, v4}, Lcom/otatracker/vivo/ZipVerifier$HeadInfo;-><init>(JLjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 175
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v2

    .line 172
    :cond_1
    :try_start_1
    new-instance v0, Lcom/otatracker/vivo/OtaException;

    const-string v1, "Server did not return Content-Length"

    invoke-direct {v0, v1}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 170
    :cond_2
    new-instance v2, Lcom/otatracker/vivo/OtaException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    .line 175
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    throw v0
.end method

.method private final inflateRaw([BI)[B
    .locals 4

    .line 234
    new-instance v0, Ljava/util/zip/Inflater;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/zip/Inflater;-><init>(Z)V

    .line 236
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/util/zip/Inflater;->setInput([B)V

    .line 237
    new-array p1, p2, [B

    const/4 v1, 0x0

    .line 239
    :goto_0
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->finished()Z

    move-result v2

    if-nez v2, :cond_1

    if-ge v1, p2, :cond_1

    sub-int v2, p2, v1

    .line 240
    invoke-virtual {v0, p1, v1, v2}, Ljava/util/zip/Inflater;->inflate([BII)I

    move-result v2

    if-nez v2, :cond_0

    .line 242
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->needsInput()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v0}, Ljava/util/zip/Inflater;->needsDictionary()Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_0
    add-int/2addr v1, v2

    goto :goto_0

    :cond_1
    :goto_1
    if-ne v1, p2, :cond_2

    .line 251
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->end()V

    return-object p1

    .line 247
    :cond_2
    :try_start_1
    new-instance p1, Lcom/otatracker/vivo/OtaException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Inflated size mismatch: got "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", expected "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p1

    .line 251
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->end()V

    throw p1
.end method

.method private final lastIndexOf([B[BII)I
    .locals 1

    const/4 v0, 0x0

    .line 277
    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    .line 278
    array-length v0, p1

    invoke-static {p4, v0}, Ljava/lang/Math;->min(II)I

    move-result p4

    array-length v0, p2

    sub-int/2addr p4, v0

    :goto_0
    if-lt p4, p3, :cond_1

    .line 280
    invoke-direct {p0, p1, p4, p2}, Lcom/otatracker/vivo/ZipVerifier;->matchesAt([BI[B)Z

    move-result v0

    if-eqz v0, :cond_0

    return p4

    :cond_0
    add-int/lit8 p4, p4, -0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method static synthetic lastIndexOf$default(Lcom/otatracker/vivo/ZipVerifier;[B[BIIILjava/lang/Object;)I
    .locals 0

    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_0

    const/4 p3, 0x0

    :cond_0
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_1

    .line 276
    array-length p4, p1

    :cond_1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/otatracker/vivo/ZipVerifier;->lastIndexOf([B[BII)I

    move-result p0

    return p0
.end method

.method private final matchesAt([BI[B)Z
    .locals 0

    .line 274
    invoke-direct {p0, p1, p2, p3}, Lcom/otatracker/vivo/ZipVerifier;->startsWith([BI[B)Z

    move-result p1

    return p1
.end method

.method private final parseKeyValues(Ljava/lang/String;)Ljava/util/Map;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 256
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 257
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->lineSequence(Ljava/lang/CharSequence;)Lkotlin/sequences/Sequence;

    move-result-object p1

    invoke-interface {p1}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 258
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v6, 0x6

    const/4 v7, 0x0

    const/16 v3, 0x3d

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v2

    if-lez v2, :cond_0

    .line 260
    move-object v3, v0

    check-cast v3, Ljava/util/Map;

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    const-string v5, "substring(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v3, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 263
    :cond_1
    check-cast v0, Ljava/util/Map;

    return-object v0
.end method

.method private final range(Ljava/lang/String;JJ)[B
    .locals 8

    const-string v0, "Range request "

    const-string v1, "bytes="

    const-wide/16 v2, 0x0

    cmp-long v2, p2, v2

    .line 180
    const-string v3, "-"

    if-ltz v2, :cond_5

    cmp-long v2, p4, p2

    if-ltz v2, :cond_5

    sub-long v4, p4, p2

    const-wide/16 v6, 0x1

    add-long/2addr v4, v6

    const-wide/32 v6, 0x4000000

    cmp-long v2, v4, v6

    if-gtz v2, :cond_4

    .line 183
    invoke-static/range {p1 .. p5}, Lcom/otatracker/vivo/SafeNet;->openOfficialRange(Ljava/lang/String;JJ)Ljava/net/HttpURLConnection;

    move-result-object p1

    .line 185
    :try_start_0
    .line 192
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0xce

    if-eq v1, v2, :cond_1

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_0

    goto :goto_0

    .line 194
    :cond_0
    new-instance v2, Lcom/otatracker/vivo/OtaException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " failed: HTTP "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v2, p2}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 196
    :cond_1
    :goto_0
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    check-cast p2, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object p3, p2

    check-cast p3, Ljava/io/InputStream;

    long-to-int p4, v4

    .line 198
    new-instance p5, Ljava/io/ByteArrayOutputStream;

    const v0, 0xf4240

    invoke-static {p4, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-direct {p5, v0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    const/16 v0, 0x4000

    .line 199
    new-array v1, v0, [B

    const/4 v2, 0x0

    move v3, v2

    :goto_1
    if-ge v3, p4, :cond_2

    sub-int v6, p4, v3

    .line 202
    invoke-static {v0, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-virtual {p3, v1, v2, v6}, Ljava/io/InputStream;->read([BII)I

    move-result v6

    if-ltz v6, :cond_2

    .line 204
    invoke-virtual {p5, v1, v2, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    add-int/2addr v3, v6

    goto :goto_1

    :cond_2
    int-to-long p3, v3

    cmp-long p3, p3, v4

    if-nez p3, :cond_3

    .line 210
    invoke-virtual {p5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 p4, 0x0

    .line 196
    :try_start_2
    invoke-static {p2, p4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    const-string p2, "use(...)"

    invoke-static {p3, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 213
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object p3

    .line 208
    :cond_3
    :try_start_3
    new-instance p3, Lcom/otatracker/vivo/OtaException;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "Short range response: got "

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string p5, " bytes, expected "

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-direct {p3, p4}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw p3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    move-exception p3

    .line 196
    :try_start_4
    throw p3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception p4

    :try_start_5
    invoke-static {p2, p3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception p2

    .line 213
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    throw p2

    .line 182
    :cond_4
    new-instance p1, Lcom/otatracker/vivo/OtaException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Range too large to read: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " bytes"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 180
    :cond_5
    new-instance p1, Lcom/otatracker/vivo/OtaException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid byte range "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private final readSmallEntry(Ljava/lang/String;JLcom/otatracker/vivo/ZipVerifier$Entry;)[B
    .locals 10

    .line 218
    invoke-virtual {p4}, Lcom/otatracker/vivo/ZipVerifier$Entry;->getUsize()J

    move-result-wide v0

    const-wide/32 v2, 0xf4240

    cmp-long v0, v0, v2

    if-gtz v0, :cond_3

    const-wide/16 v6, 0x1

    sub-long v0, p2, v6

    .line 219
    invoke-virtual {p4}, Lcom/otatracker/vivo/ZipVerifier$Entry;->getLho()J

    move-result-wide v2

    const/16 v4, 0x1e

    int-to-long v8, v4

    add-long/2addr v2, v8

    const/16 v4, 0x200

    int-to-long v4, v4

    add-long/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    .line 220
    invoke-virtual {p4}, Lcom/otatracker/vivo/ZipVerifier$Entry;->getLho()J

    move-result-wide v2

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/otatracker/vivo/ZipVerifier;->range(Ljava/lang/String;JJ)[B

    move-result-object v0

    .line 221
    sget-object v1, Lcom/otatracker/vivo/ZipVerifier;->LFH_SIG:[B

    invoke-direct {p0, v0, v1}, Lcom/otatracker/vivo/ZipVerifier;->startsWith([B[B)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x1a

    .line 222
    invoke-direct {p0, v0, v1}, Lcom/otatracker/vivo/ZipVerifier;->u16([BI)I

    move-result v1

    const/16 v2, 0x1c

    .line 223
    invoke-direct {p0, v0, v2}, Lcom/otatracker/vivo/ZipVerifier;->u16([BI)I

    move-result v0

    .line 224
    invoke-virtual {p4}, Lcom/otatracker/vivo/ZipVerifier$Entry;->getLho()J

    move-result-wide v2

    add-long/2addr v2, v8

    int-to-long v4, v1

    add-long/2addr v2, v4

    int-to-long v0, v0

    add-long/2addr v2, v0

    .line 225
    invoke-virtual {p4}, Lcom/otatracker/vivo/ZipVerifier$Entry;->getCsize()J

    move-result-wide v0

    add-long/2addr v0, v2

    sub-long v4, v0, v6

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/otatracker/vivo/ZipVerifier;->range(Ljava/lang/String;JJ)[B

    move-result-object v0

    .line 226
    invoke-virtual {p4}, Lcom/otatracker/vivo/ZipVerifier$Entry;->getComp()I

    move-result v1

    if-eqz v1, :cond_1

    const/16 v2, 0x8

    if-ne v1, v2, :cond_0

    .line 228
    invoke-virtual {p4}, Lcom/otatracker/vivo/ZipVerifier$Entry;->getUsize()J

    move-result-wide v1

    long-to-int v1, v1

    invoke-direct {p0, v0, v1}, Lcom/otatracker/vivo/ZipVerifier;->inflateRaw([BI)[B

    move-result-object v0

    goto :goto_0

    .line 229
    :cond_0
    new-instance v0, Lcom/otatracker/vivo/OtaException;

    invoke-virtual {p4}, Lcom/otatracker/vivo/ZipVerifier$Entry;->getComp()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unsupported ZIP compression method "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    return-object v0

    .line 221
    :cond_2
    new-instance v0, Lcom/otatracker/vivo/OtaException;

    const-string v1, "Bad local file header"

    invoke-direct {v0, v1}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 218
    :cond_3
    new-instance v0, Lcom/otatracker/vivo/OtaException;

    const-string v1, "Small metadata entry is unexpectedly large"

    invoke-direct {v0, v1}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private final startsWith([BI[B)Z
    .locals 5

    const/4 v0, 0x0

    if-ltz p2, :cond_3

    .line 267
    array-length v1, p3

    add-int/2addr v1, p2

    array-length v2, p1

    if-le v1, v2, :cond_0

    goto :goto_1

    .line 268
    :cond_0
    array-length v1, p3

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_2

    add-int v3, p2, v2

    aget-byte v3, p1, v3

    aget-byte v4, p3, v2

    if-eq v3, v4, :cond_1

    return v0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x1

    return p1

    :cond_3
    :goto_1
    return v0
.end method

.method private final startsWith([B[B)Z
    .locals 1

    const/4 v0, 0x0

    .line 272
    invoke-direct {p0, p1, v0, p2}, Lcom/otatracker/vivo/ZipVerifier;->startsWith([BI[B)Z

    move-result p1

    return p1
.end method

.method private final u16([BI)I
    .locals 1

    .line 287
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p2, p2, 0x1

    aget-byte p1, p1, p2

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p1, v0

    return p1
.end method

.method private final u32([BI)J
    .locals 7

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_0

    add-int v3, p2, v2

    .line 292
    aget-byte v3, p1, v3

    int-to-long v3, v3

    const-wide/16 v5, 0xff

    and-long/2addr v3, v5

    mul-int/lit8 v5, v2, 0x8

    shl-long/2addr v3, v5

    or-long/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method private final u64([BI)J
    .locals 7

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x8

    if-ge v2, v3, :cond_0

    add-int v3, p2, v2

    .line 300
    aget-byte v3, p1, v3

    int-to-long v3, v3

    const-wide/16 v5, 0xff

    and-long/2addr v3, v5

    mul-int/lit8 v5, v2, 0x8

    shl-long/2addr v3, v5

    or-long/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method private final verifyInternal(Ljava/lang/String;Lcom/otatracker/vivo/DeviceProfile;)Lcom/otatracker/vivo/ZipVerification;
    .locals 33

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    invoke-static/range {p1 .. p1}, Lcom/otatracker/vivo/SafeNet;->checkOfficialUrl(Ljava/lang/String;)V

    .line 46
    invoke-direct/range {p0 .. p1}, Lcom/otatracker/vivo/ZipVerifier;->head(Ljava/lang/String;)Lcom/otatracker/vivo/ZipVerifier$HeadInfo;

    move-result-object v9

    .line 47
    invoke-virtual {v9}, Lcom/otatracker/vivo/ZipVerifier$HeadInfo;->getSize()J

    move-result-wide v0

    const-wide/32 v2, 0x10015

    sub-long/2addr v0, v2

    const-wide/16 v10, 0x0

    invoke-static {v10, v11, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    .line 48
    invoke-virtual {v9}, Lcom/otatracker/vivo/ZipVerifier$HeadInfo;->getSize()J

    move-result-wide v0

    const-wide/16 v12, 0x1

    sub-long v4, v0, v12

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/otatracker/vivo/ZipVerifier;->range(Ljava/lang/String;JJ)[B

    move-result-object v14

    .line 49
    sget-object v2, Lcom/otatracker/vivo/ZipVerifier;->EOCD_SIG:[B

    const/16 v5, 0xc

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, v14

    invoke-static/range {v0 .. v6}, Lcom/otatracker/vivo/ZipVerifier;->lastIndexOf$default(Lcom/otatracker/vivo/ZipVerifier;[B[BIIILjava/lang/Object;)I

    move-result v0

    if-ltz v0, :cond_1c

    add-int/lit8 v1, v0, 0xa

    .line 52
    invoke-direct {v7, v14, v1}, Lcom/otatracker/vivo/ZipVerifier;->u16([BI)I

    move-result v1

    int-to-long v1, v1

    add-int/lit8 v3, v0, 0xc

    .line 53
    invoke-direct {v7, v14, v3}, Lcom/otatracker/vivo/ZipVerifier;->u32([BI)J

    move-result-wide v3

    add-int/lit8 v5, v0, 0x10

    .line 54
    invoke-direct {v7, v14, v5}, Lcom/otatracker/vivo/ZipVerifier;->u32([BI)J

    move-result-wide v5

    .line 55
    sget-object v15, Lcom/otatracker/vivo/ZipVerifier;->LOCATOR_SIG:[B

    add-int/lit8 v12, v0, -0x40

    const/4 v13, 0x0

    invoke-static {v13, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    invoke-direct {v7, v14, v15, v12, v0}, Lcom/otatracker/vivo/ZipVerifier;->lastIndexOf([B[BII)I

    move-result v0

    const-wide v16, 0xffffffffL

    if-gez v0, :cond_1

    const-wide/32 v18, 0xffff

    cmp-long v12, v1, v18

    if-eqz v12, :cond_1

    cmp-long v12, v3, v16

    if-eqz v12, :cond_1

    cmp-long v12, v5, v16

    if-nez v12, :cond_0

    goto :goto_1

    :cond_0
    :goto_0
    move-wide/from16 v23, v1

    move-wide v0, v3

    move-wide v2, v5

    goto :goto_2

    :cond_1
    :goto_1
    if-ltz v0, :cond_1b

    add-int/lit8 v0, v0, 0x8

    .line 59
    invoke-direct {v7, v14, v0}, Lcom/otatracker/vivo/ZipVerifier;->u64([BI)J

    move-result-wide v2

    const/16 v0, 0x37

    int-to-long v0, v0

    add-long v4, v2, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 60
    invoke-direct/range {v0 .. v5}, Lcom/otatracker/vivo/ZipVerifier;->range(Ljava/lang/String;JJ)[B

    move-result-object v0

    .line 61
    sget-object v1, Lcom/otatracker/vivo/ZipVerifier;->ZIP64_EOCD_SIG:[B

    invoke-direct {v7, v0, v1}, Lcom/otatracker/vivo/ZipVerifier;->startsWith([B[B)Z

    move-result v1

    if-eqz v1, :cond_1a

    const/16 v1, 0x20

    .line 62
    invoke-direct {v7, v0, v1}, Lcom/otatracker/vivo/ZipVerifier;->u64([BI)J

    move-result-wide v1

    const/16 v3, 0x28

    .line 63
    invoke-direct {v7, v0, v3}, Lcom/otatracker/vivo/ZipVerifier;->u64([BI)J

    move-result-wide v3

    const/16 v5, 0x30

    .line 64
    invoke-direct {v7, v0, v5}, Lcom/otatracker/vivo/ZipVerifier;->u64([BI)J

    move-result-wide v5

    goto :goto_0

    :goto_2
    cmp-long v4, v0, v10

    if-lez v4, :cond_19

    const-wide/32 v4, 0x4000000

    cmp-long v4, v0, v4

    if-gtz v4, :cond_19

    add-long/2addr v0, v2

    const-wide/16 v4, 0x1

    sub-long v14, v0, v4

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide v4, v14

    .line 69
    invoke-direct/range {v0 .. v5}, Lcom/otatracker/vivo/ZipVerifier;->range(Ljava/lang/String;JJ)[B

    move-result-object v0

    move v2, v13

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_3
    cmp-long v5, v10, v23

    .line 75
    const-string v6, "UTF_8"

    if-gez v5, :cond_b

    add-int/lit8 v5, v2, 0x2e

    .line 76
    array-length v14, v0

    if-gt v5, v14, :cond_b

    sget-object v14, Lcom/otatracker/vivo/ZipVerifier;->CD_SIG:[B

    invoke-direct {v7, v0, v2, v14}, Lcom/otatracker/vivo/ZipVerifier;->matchesAt([BI[B)Z

    move-result v14

    if-nez v14, :cond_2

    goto/16 :goto_5

    :cond_2
    add-int/lit8 v14, v2, 0xa

    .line 77
    invoke-direct {v7, v0, v14}, Lcom/otatracker/vivo/ZipVerifier;->u16([BI)I

    move-result v26

    add-int/lit8 v14, v2, 0x14

    .line 78
    invoke-direct {v7, v0, v14}, Lcom/otatracker/vivo/ZipVerifier;->u32([BI)J

    move-result-wide v14

    add-int/lit8 v1, v2, 0x18

    .line 79
    invoke-direct {v7, v0, v1}, Lcom/otatracker/vivo/ZipVerifier;->u32([BI)J

    move-result-wide v19

    add-int/lit8 v1, v2, 0x1c

    .line 80
    invoke-direct {v7, v0, v1}, Lcom/otatracker/vivo/ZipVerifier;->u16([BI)I

    move-result v1

    add-int/lit8 v13, v2, 0x1e

    .line 81
    invoke-direct {v7, v0, v13}, Lcom/otatracker/vivo/ZipVerifier;->u16([BI)I

    move-result v13

    add-int/lit8 v12, v2, 0x20

    .line 82
    invoke-direct {v7, v0, v12}, Lcom/otatracker/vivo/ZipVerifier;->u16([BI)I

    move-result v12

    move-wide/from16 v27, v14

    add-int/lit8 v14, v2, 0x2a

    .line 83
    invoke-direct {v7, v0, v14}, Lcom/otatracker/vivo/ZipVerifier;->u32([BI)J

    move-result-wide v14

    add-int v25, v5, v1

    add-int v29, v25, v13

    move-wide/from16 v30, v14

    add-int v14, v29, v12

    .line 84
    array-length v15, v0

    if-gt v14, v15, :cond_a

    .line 87
    sget-object v14, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v14, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v0, v5, v1, v14}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    move-wide/from16 v31, v30

    const/4 v5, 0x0

    move-wide/from16 v29, v19

    :goto_4
    add-int/lit8 v14, v5, 0x4

    if-gt v14, v13, :cond_6

    add-int v15, v25, v5

    .line 91
    invoke-direct {v7, v0, v15}, Lcom/otatracker/vivo/ZipVerifier;->u16([BI)I

    move-result v8

    move-object/from16 v19, v9

    add-int/lit8 v9, v15, 0x2

    .line 92
    invoke-direct {v7, v0, v9}, Lcom/otatracker/vivo/ZipVerifier;->u16([BI)I

    move-result v9

    add-int/2addr v14, v9

    if-gt v14, v13, :cond_7

    const/4 v14, 0x1

    if-ne v8, v14, :cond_5

    add-int/lit8 v8, v15, 0x4

    add-int v14, v8, v9

    cmp-long v20, v29, v16

    if-nez v20, :cond_3

    add-int/lit8 v15, v15, 0xc

    if-gt v15, v14, :cond_3

    .line 98
    invoke-direct {v7, v0, v8}, Lcom/otatracker/vivo/ZipVerifier;->u64([BI)J

    move-result-wide v29

    move v8, v15

    :cond_3
    cmp-long v15, v27, v16

    if-nez v15, :cond_4

    add-int/lit8 v15, v8, 0x8

    if-gt v15, v14, :cond_4

    .line 102
    invoke-direct {v7, v0, v8}, Lcom/otatracker/vivo/ZipVerifier;->u64([BI)J

    move-result-wide v27

    move v8, v15

    :cond_4
    cmp-long v15, v31, v16

    if-nez v15, :cond_5

    add-int/lit8 v15, v8, 0x8

    if-gt v15, v14, :cond_5

    .line 106
    invoke-direct {v7, v0, v8}, Lcom/otatracker/vivo/ZipVerifier;->u64([BI)J

    move-result-wide v31

    :cond_5
    add-int/lit8 v9, v9, 0x4

    add-int/2addr v5, v9

    move-object/from16 v8, p1

    move-object/from16 v9, v19

    goto :goto_4

    :cond_6
    move-object/from16 v19, v9

    .line 111
    :cond_7
    new-instance v5, Lcom/otatracker/vivo/ZipVerifier$Entry;

    move-object/from16 v25, v5

    invoke-direct/range {v25 .. v32}, Lcom/otatracker/vivo/ZipVerifier$Entry;-><init>(IJJJ)V

    .line 112
    const-string v8, "META-INF/com/android/metadata"

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_8

    if-nez v3, :cond_8

    move-object v3, v5

    .line 115
    :cond_8
    const-string v8, "payload_properties.txt"

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9

    if-nez v4, :cond_9

    move-object v4, v5

    :cond_9
    const-wide/16 v5, 0x1

    add-long/2addr v10, v5

    add-int/lit8 v1, v1, 0x2e

    add-int/2addr v1, v13

    add-int/2addr v1, v12

    add-int/2addr v2, v1

    move-object/from16 v8, p1

    move-object/from16 v9, v19

    const/4 v13, 0x0

    goto/16 :goto_3

    .line 85
    :cond_a
    new-instance v0, Lcom/otatracker/vivo/OtaException;

    const-string v1, "Truncated central directory"

    invoke-direct {v0, v1}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_b
    :goto_5
    move-object/from16 v19, v9

    if-eqz v3, :cond_18

    .line 124
    invoke-virtual/range {v19 .. v19}, Lcom/otatracker/vivo/ZipVerifier$HeadInfo;->getSize()J

    move-result-wide v0

    move-object/from16 v2, p1

    invoke-direct {v7, v2, v0, v1, v3}, Lcom/otatracker/vivo/ZipVerifier;->readSmallEntry(Ljava/lang/String;JLcom/otatracker/vivo/ZipVerifier$Entry;)[B

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v1, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 123
    invoke-direct {v7, v3}, Lcom/otatracker/vivo/ZipVerifier;->parseKeyValues(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    if-eqz v4, :cond_c

    .line 127
    sget-object v1, Lcom/otatracker/vivo/ZipVerifier;->INSTANCE:Lcom/otatracker/vivo/ZipVerifier;

    invoke-virtual/range {v19 .. v19}, Lcom/otatracker/vivo/ZipVerifier$HeadInfo;->getSize()J

    move-result-wide v8

    invoke-direct {v1, v2, v8, v9, v4}, Lcom/otatracker/vivo/ZipVerifier;->readSmallEntry(Ljava/lang/String;JLcom/otatracker/vivo/ZipVerifier$Entry;)[B

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v2, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v1, v4}, Lcom/otatracker/vivo/ZipVerifier;->parseKeyValues(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    if-nez v1, :cond_d

    .line 128
    :cond_c
    invoke-static {}, Lkotlin/collections/MapsKt;->emptyMap()Ljava/util/Map;

    move-result-object v1

    .line 129
    :cond_d
    const-string v2, "FILE_SIZE"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_e

    invoke-static {v2}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v2

    move-object/from16 v29, v2

    goto :goto_6

    :cond_e
    const/16 v29, 0x0

    .line 131
    :goto_6
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    if-eqz p2, :cond_17

    .line 133
    const-string v3, "vota-oem"

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_10

    move-object v8, v3

    check-cast v8, Ljava/lang/CharSequence;

    const/4 v3, 0x1

    new-array v9, v3, [Ljava/lang/String;

    const-string v3, ","

    const/4 v4, 0x0

    aput-object v3, v9, v4

    const/4 v12, 0x6

    const/4 v13, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v8 .. v13}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_10

    check-cast v3, Ljava/lang/Iterable;

    .line 306
    new-instance v4, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v3, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .line 307
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 308
    check-cast v5, Ljava/lang/String;

    .line 133
    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    .line 308
    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 309
    :cond_f
    check-cast v4, Ljava/util/List;

    goto :goto_8

    .line 133
    :cond_10
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    .line 134
    :goto_8
    const-string v3, "region_verison"

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v5, ""

    if-nez v3, :cond_11

    move-object v3, v5

    .line 135
    :cond_11
    invoke-virtual/range {p2 .. p2}, Lcom/otatracker/vivo/DeviceProfile;->getRegionVersion()Ljava/lang/String;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_14

    .line 136
    new-instance v6, Lkotlin/text/Regex;

    const-string v8, "\\.W(\\d+)"

    invoke-direct {v6, v8}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Lcom/otatracker/vivo/DeviceProfile;->getSwVersion()Ljava/lang/String;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    const/4 v9, 0x2

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static {v6, v8, v11, v9, v10}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v6

    if-eqz v6, :cond_13

    invoke-interface {v6}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v6

    const/4 v8, 0x1

    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "W"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_12

    goto :goto_9

    :cond_12
    move-object v5, v6

    goto :goto_9

    :cond_13
    const/4 v8, 0x1

    :goto_9
    move-object v6, v5

    goto :goto_a

    :cond_14
    const/4 v8, 0x1

    const/4 v11, 0x0

    .line 135
    :goto_a
    check-cast v6, Ljava/lang/String;

    .line 138
    move-object v5, v2

    check-cast v5, Ljava/util/Map;

    invoke-virtual/range {p2 .. p2}, Lcom/otatracker/vivo/DeviceProfile;->getPublicModel()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v12, "Model ("

    invoke-direct {v10, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ")"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v12, "pre-device"

    invoke-interface {v0, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    invoke-virtual/range {p2 .. p2}, Lcom/otatracker/vivo/DeviceProfile;->getPublicModel()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    invoke-interface {v5, v9, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    invoke-virtual/range {p2 .. p2}, Lcom/otatracker/vivo/DeviceProfile;->getHardware()Ljava/lang/String;

    move-result-object v9

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "Hardware ("

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v12, "hardware-device"

    invoke-interface {v0, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    invoke-virtual/range {p2 .. p2}, Lcom/otatracker/vivo/DeviceProfile;->getHardware()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    invoke-interface {v5, v9, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v12, "Region ("

    invoke-direct {v9, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    move-object v12, v6

    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v12}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_15

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_15

    move v13, v8

    goto :goto_b

    :cond_15
    move v13, v11

    :goto_b
    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {v5, v9, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 141
    invoke-virtual/range {p2 .. p2}, Lcom/otatracker/vivo/DeviceProfile;->getOem()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_16

    .line 142
    invoke-virtual/range {p2 .. p2}, Lcom/otatracker/vivo/DeviceProfile;->getOem()Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, "OEM ("

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {p2 .. p2}, Lcom/otatracker/vivo/DeviceProfile;->getOem()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-interface {v5, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 144
    :cond_16
    const-string v3, "package-type"

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "full"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v4, "Full package"

    invoke-interface {v5, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 147
    :cond_17
    new-instance v3, Lcom/otatracker/vivo/ZipVerification;

    .line 149
    invoke-virtual/range {v19 .. v19}, Lcom/otatracker/vivo/ZipVerifier$HeadInfo;->getSize()J

    move-result-wide v21

    .line 151
    invoke-virtual/range {v19 .. v19}, Lcom/otatracker/vivo/ZipVerifier$HeadInfo;->getEtag()Ljava/lang/String;

    move-result-object v25

    .line 152
    invoke-virtual/range {v19 .. v19}, Lcom/otatracker/vivo/ZipVerifier$HeadInfo;->getLastModified()Ljava/lang/String;

    move-result-object v26

    .line 156
    move-object/from16 v30, v2

    check-cast v30, Ljava/util/Map;

    const/16 v31, 0x2

    const/16 v32, 0x0

    const/16 v19, 0x1

    const/16 v20, 0x0

    move-object/from16 v18, v3

    move-object/from16 v27, v0

    move-object/from16 v28, v1

    .line 147
    invoke-direct/range {v18 .. v32}, Lcom/otatracker/vivo/ZipVerification;-><init>(ZLjava/lang/String;JJLjava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/lang/Long;Ljava/util/Map;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v3

    .line 122
    :cond_18
    new-instance v0, Lcom/otatracker/vivo/OtaException;

    const-string v1, "META-INF/com/android/metadata not found in ZIP"

    invoke-direct {v0, v1}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 67
    :cond_19
    new-instance v2, Lcom/otatracker/vivo/OtaException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Unreasonable central directory size "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 61
    :cond_1a
    new-instance v0, Lcom/otatracker/vivo/OtaException;

    const-string v1, "ZIP64 EOCD record not found"

    invoke-direct {v0, v1}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 58
    :cond_1b
    new-instance v0, Lcom/otatracker/vivo/OtaException;

    const-string v1, "ZIP64 locator not found"

    invoke-direct {v0, v1}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 50
    :cond_1c
    new-instance v0, Lcom/otatracker/vivo/OtaException;

    const-string v1, "ZIP end-of-central-directory record not found"

    invoke-direct {v0, v1}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public final verify(Ljava/lang/String;Lcom/otatracker/vivo/DeviceProfile;)Lcom/otatracker/vivo/ZipVerification;
    .locals 17

    const-string v0, "url"

    move-object/from16 v1, p1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    :try_start_0
    invoke-direct/range {p0 .. p2}, Lcom/otatracker/vivo/ZipVerifier;->verifyInternal(Ljava/lang/String;Lcom/otatracker/vivo/DeviceProfile;)Lcom/otatracker/vivo/ZipVerification;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    move-object v1, v0

    .line 41
    new-instance v0, Lcom/otatracker/vivo/ZipVerification;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    move-object v4, v1

    goto :goto_0

    :cond_0
    move-object v4, v2

    :goto_0
    const/16 v15, 0x3fc

    const/16 v16, 0x0

    const/4 v3, 0x0

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object v2, v0

    invoke-direct/range {v2 .. v16}, Lcom/otatracker/vivo/ZipVerification;-><init>(ZLjava/lang/String;JJLjava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/lang/Long;Ljava/util/Map;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    :goto_1
    return-object v0
.end method
