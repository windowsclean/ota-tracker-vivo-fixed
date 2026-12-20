.class public final Lcom/otatracker/vivo/OtaClient;
.super Ljava/lang/Object;
.source "OtaProtocol.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/otatracker/vivo/OtaClient$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nOtaProtocol.kt\nKotlin\n*S Kotlin\n*F\n+ 1 OtaProtocol.kt\ncom/otatracker/vivo/OtaClient\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,573:1\n1#2:574\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\\\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J<\u0010\u0004\u001a\u001e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00010\u0005j\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u0001`\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\u000bH\u0002J\u0014\u0010\r\u001a\u0004\u0018\u00010\u000e2\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0002J\u0014\u0010\u0011\u001a\u0004\u0018\u00010\u00122\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0002J(\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\u0015\u001a\u00020\u00062\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\u000bH\u0002J\u0018\u0010\u0016\u001a\u00020\u00062\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\u0017\u001a\u00020\u000eH\u0002J\u0018\u0010\u0018\u001a\u00020\u00062\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u0014H\u0002JB\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\u0019\u001a\u00020\u001a2\u0014\u0008\u0002\u0010\u001e\u001a\u000e\u0012\u0004\u0012\u00020\u0014\u0012\u0004\u0012\u00020 0\u001f2\u0014\u0008\u0002\u0010!\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020 0\u001f\u00a8\u0006\""
    }
    d2 = {
        "Lcom/otatracker/vivo/OtaClient;",
        "",
        "<init>",
        "()V",
        "buildParams",
        "Ljava/util/LinkedHashMap;",
        "",
        "Lkotlin/collections/LinkedHashMap;",
        "profile",
        "Lcom/otatracker/vivo/DeviceProfile;",
        "full",
        "",
        "trial",
        "parsePatch",
        "Lcom/otatracker/vivo/PatchInfo;",
        "data",
        "Lorg/json/JSONObject;",
        "parseExt",
        "Lcom/otatracker/vivo/ExtInfo;",
        "check",
        "Lcom/otatracker/vivo/CheckOutcome;",
        "endpoint",
        "resolveDownload",
        "patch",
        "noPackageMessage",
        "mode",
        "Lcom/otatracker/vivo/CheckMode;",
        "outcome",
        "run",
        "Lcom/otatracker/vivo/TrackerRun;",
        "onStep",
        "Lkotlin/Function1;",
        "",
        "onStatus",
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

.field public static final INSTANCE:Lcom/otatracker/vivo/OtaClient;


# direct methods
.method public static synthetic $r8$lambda$0qlZB0MD5IKupNjYm6IhSXKq9n8(Lcom/otatracker/vivo/CheckOutcome;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/otatracker/vivo/OtaClient;->run$lambda$3(Lcom/otatracker/vivo/CheckOutcome;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$4hAgTgaD-_TBw5MbujwgsiJTpHM(Lkotlin/Pair;)Ljava/lang/CharSequence;
    .locals 0

    invoke-static {p0}, Lcom/otatracker/vivo/OtaClient;->resolveDownload$lambda$2(Lkotlin/Pair;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$jM9g0T4AA8kNibZJK0Y7lLGAKg8(Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lcom/otatracker/vivo/OtaClient;->run$lambda$4(Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/otatracker/vivo/OtaClient;

    invoke-direct {v0}, Lcom/otatracker/vivo/OtaClient;-><init>()V

    sput-object v0, Lcom/otatracker/vivo/OtaClient;->INSTANCE:Lcom/otatracker/vivo/OtaClient;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 331
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final buildParams(Lcom/otatracker/vivo/DeviceProfile;ZZ)Ljava/util/LinkedHashMap;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/otatracker/vivo/DeviceProfile;",
            "ZZ)",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 333
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 334
    move-object v1, v0

    check-cast v1, Ljava/util/Map;

    const-string v2, "model"

    invoke-virtual {p1}, Lcom/otatracker/vivo/DeviceProfile;->getModel()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 335
    const-string v2, "dModel"

    invoke-virtual {p1}, Lcom/otatracker/vivo/DeviceProfile;->getDmodel()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 336
    invoke-virtual {p1}, Lcom/otatracker/vivo/DeviceProfile;->getImei()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-static {}, Lcom/otatracker/vivo/OtaProtocolKt;->syntheticImei()Ljava/lang/String;

    move-result-object v2

    :cond_0
    const-string v3, "imei"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 337
    const-string v2, "s_n"

    invoke-virtual {p1}, Lcom/otatracker/vivo/DeviceProfile;->getSerialTail()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 338
    const-string v2, "dType"

    const-string v3, "phone"

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 339
    const-string v2, "version"

    invoke-virtual {p1}, Lcom/otatracker/vivo/DeviceProfile;->getComposeVersion()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 340
    const-string v2, "public_model"

    invoke-virtual {p1}, Lcom/otatracker/vivo/DeviceProfile;->getPublicModel()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 341
    const-string v2, "cy"

    invoke-virtual {p1}, Lcom/otatracker/vivo/DeviceProfile;->getRegion()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 342
    const-string v2, "cu"

    invoke-virtual {p1}, Lcom/otatracker/vivo/DeviceProfile;->getCu()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 343
    const-string v2, "vgcSwVer"

    invoke-virtual {p1}, Lcom/otatracker/vivo/DeviceProfile;->getVgcSw()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 344
    const-string v2, "vgcCu"

    invoke-virtual {p1}, Lcom/otatracker/vivo/DeviceProfile;->getVgcCu()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 345
    invoke-virtual {p1}, Lcom/otatracker/vivo/DeviceProfile;->getHasVgc()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "hasVgc"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 346
    sget-object v2, Lkotlin/random/Random;->Default:Lkotlin/random/Random$Default;

    const v3, 0x1e8480

    const v4, 0x895440

    invoke-virtual {v2, v3, v4}, Lkotlin/random/Random$Default;->nextInt(II)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "elapsedtime"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 347
    sget-object v2, Lkotlin/random/Random;->Default:Lkotlin/random/Random$Default;

    const v3, 0x186a0

    const v4, 0x7a120

    invoke-virtual {v2, v3, v4}, Lkotlin/random/Random$Default;->nextInt(II)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "st1"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 348
    const-string v2, "st2"

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 349
    const-string v2, "emmcid"

    const-string v4, ""

    invoke-interface {v1, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 350
    const-string v2, "fullVer"

    invoke-virtual {p1}, Lcom/otatracker/vivo/DeviceProfile;->getFullVersion()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 351
    const-string v2, "si"

    invoke-virtual {p1}, Lcom/otatracker/vivo/DeviceProfile;->getSi()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 352
    const-string v2, "ne"

    invoke-virtual {p1}, Lcom/otatracker/vivo/DeviceProfile;->getNe()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 353
    const-string v2, "ch"

    invoke-virtual {p1}, Lcom/otatracker/vivo/DeviceProfile;->getCh()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 354
    const-string v2, "oem"

    invoke-virtual {p1}, Lcom/otatracker/vivo/DeviceProfile;->getOem()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 355
    invoke-virtual {p1}, Lcom/otatracker/vivo/DeviceProfile;->getSdk()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v5, "sdkVersion"

    invoke-interface {v1, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 356
    const-string v2, "romVersion"

    invoke-virtual {p1}, Lcom/otatracker/vivo/DeviceProfile;->getRomVersion()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 357
    const-string v2, "oemProjects"

    invoke-virtual {p1}, Lcom/otatracker/vivo/DeviceProfile;->getOemProjects()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v2, 0x50

    .line 358
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v5, "battery"

    invoke-interface {v1, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 359
    const-string v2, "isCharge"

    const-string v5, "false"

    invoke-interface {v1, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 360
    const-string v2, "occurTime"

    invoke-interface {v1, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 361
    const-string v2, "verName"

    invoke-virtual {p1}, Lcom/otatracker/vivo/DeviceProfile;->getUpdaterVersionName()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v2, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 362
    invoke-virtual {p1}, Lcom/otatracker/vivo/DeviceProfile;->getUpdaterVersionCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v6, "verCode"

    invoke-interface {v1, v6, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 363
    const-string v2, "sf"

    const/4 v6, 0x1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 364
    const-string v2, "sn1"

    const-string v7, "405873"

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 365
    const-string v2, "sn2"

    invoke-interface {v1, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 366
    const-string v2, "nt"

    const-string v7, "WIFI"

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 367
    const-string v2, "sm1"

    const-string v7, "null"

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 368
    const-string v2, "sm2"

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 369
    const-string v2, "srm1"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 370
    const-string v2, "srm2"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 371
    const-string v2, "gn"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 372
    const-string v2, "newActiveVer"

    invoke-interface {v1, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 373
    const-string v2, "newPassiveVer"

    invoke-interface {v1, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 374
    const-string v2, "vgcNewActiveVer"

    invoke-interface {v1, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 375
    const-string v2, "vgcNewPassiveVer"

    invoke-interface {v1, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 376
    const-string v2, "hwVer"

    invoke-virtual {p1}, Lcom/otatracker/vivo/DeviceProfile;->getHardware()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 377
    const-string v2, "swVer"

    invoke-virtual {p1}, Lcom/otatracker/vivo/DeviceProfile;->getSwVersion()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 378
    const-string v2, "language"

    invoke-virtual {p1}, Lcom/otatracker/vivo/DeviceProfile;->getLanguage()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 379
    const-string v2, "isMan"

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v1, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 380
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v2, "isFull"

    invoke-interface {v1, v2, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 381
    const-string p2, "protocalversion"

    const-string v2, "1.0"

    invoke-interface {v1, p2, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 382
    const-string p2, "checkTrige"

    const-string v2, "MANUL"

    invoke-interface {v1, p2, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 383
    const-string p2, "isstlifeover"

    invoke-interface {v1, p2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 384
    const-string p2, "countrycode"

    invoke-virtual {p1}, Lcom/otatracker/vivo/DeviceProfile;->getRegion()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, p2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 p2, 0x14f0

    .line 385
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v5, "logVersionNegotiation"

    invoke-interface {v1, v5, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 386
    invoke-virtual {p1}, Lcom/otatracker/vivo/DeviceProfile;->getRamGb()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v5, "ram"

    invoke-interface {v1, v5, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 387
    invoke-virtual {p1}, Lcom/otatracker/vivo/DeviceProfile;->getRomGb()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "rom"

    invoke-interface {v1, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 388
    const-string p1, "hwFingerprint"

    invoke-interface {v1, p1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p3, :cond_1

    .line 390
    const-string p1, "activity_start_trigger"

    invoke-interface {v1, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 391
    const-string p1, "isSupportVgcTaste"

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v1, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 392
    const-string p1, "isSupportShowNote"

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v1, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 393
    const-string p1, "isCdma"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v1, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-object v0
.end method

.method private final check(Lcom/otatracker/vivo/DeviceProfile;Ljava/lang/String;ZZ)Lcom/otatracker/vivo/CheckOutcome;
    .locals 11

    .line 427
    invoke-direct {p0, p1, p3, p4}, Lcom/otatracker/vivo/OtaClient;->buildParams(Lcom/otatracker/vivo/DeviceProfile;ZZ)Ljava/util/LinkedHashMap;

    move-result-object p1

    .line 428
    sget-object v0, Lcom/otatracker/vivo/OtaHttp;->INSTANCE:Lcom/otatracker/vivo/OtaHttp;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://sysupgrade-api.vivoglobal.com"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast p1, Ljava/util/Map;

    invoke-static {p1}, Lcom/otatracker/vivo/OtaProtocolKt;->encodeForm(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/otatracker/vivo/OtaHttp;->postEncrypted(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 429
    const-string v0, "retcode"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    .line 430
    const-string v0, "message"

    invoke-static {p1, v0}, Lcom/otatracker/vivo/OtaProtocolKt;->access$stringOrEmpty(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 431
    const-string v0, "data"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/otatracker/vivo/OtaProtocolKt;->access$parseJsonObject(Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 432
    invoke-direct {p0, p1}, Lcom/otatracker/vivo/OtaClient;->parsePatch(Lorg/json/JSONObject;)Lcom/otatracker/vivo/PatchInfo;

    move-result-object v9

    .line 433
    invoke-direct {p0, p1}, Lcom/otatracker/vivo/OtaClient;->parseExt(Lorg/json/JSONObject;)Lcom/otatracker/vivo/ExtInfo;

    move-result-object v10

    .line 434
    new-instance p1, Lcom/otatracker/vivo/CheckOutcome;

    .line 435
    const-string v3, ""

    move-object v2, p1

    move-object v4, p2

    move v5, p3

    move v6, p4

    .line 434
    invoke-direct/range {v2 .. v10}, Lcom/otatracker/vivo/CheckOutcome;-><init>(Ljava/lang/String;Ljava/lang/String;ZZILjava/lang/String;Lcom/otatracker/vivo/PatchInfo;Lcom/otatracker/vivo/ExtInfo;)V

    return-object p1
.end method

.method private final noPackageMessage(Lcom/otatracker/vivo/CheckMode;Lcom/otatracker/vivo/CheckOutcome;)Ljava/lang/String;
    .locals 3

    .line 489
    invoke-virtual {p2}, Lcom/otatracker/vivo/CheckOutcome;->getRetcode()I

    move-result v0

    invoke-virtual {p2}, Lcom/otatracker/vivo/CheckOutcome;->getStatus()Ljava/lang/String;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "retcode "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ")"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 490
    sget-object v0, Lcom/otatracker/vivo/OtaClient$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lcom/otatracker/vivo/CheckMode;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    const-string v1, "."

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    .line 496
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "The trial / Early Access endpoint returned no package: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 490
    :cond_0
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p1

    .line 495
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "No full package was returned: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 493
    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "No incremental update was offered: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ". The installed build may already be current. Try Auto or Full to fetch the full package for this build."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 491
    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "No package was returned by the update service: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method private final parseExt(Lorg/json/JSONObject;)Lcom/otatracker/vivo/ExtInfo;
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 417
    const-string v1, "ext"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    invoke-static {p1}, Lcom/otatracker/vivo/OtaProtocolKt;->access$parseJsonObject(Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_1

    return-object v0

    .line 418
    :cond_1
    new-instance v0, Lcom/otatracker/vivo/ExtInfo;

    const-string v1, "isFull"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    invoke-direct {v0, p1}, Lcom/otatracker/vivo/ExtInfo;-><init>(I)V

    return-object v0
.end method

.method private final parsePatch(Lorg/json/JSONObject;)Lcom/otatracker/vivo/PatchInfo;
    .locals 16

    move-object/from16 v0, p1

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 399
    const-string v2, "patch"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    invoke-static {v0}, Lcom/otatracker/vivo/OtaProtocolKt;->access$parseJsonObject(Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v1

    .line 400
    :cond_1
    invoke-virtual {v0}, Lorg/json/JSONObject;->length()I

    move-result v2

    if-nez v2, :cond_2

    return-object v1

    .line 401
    :cond_2
    new-instance v1, Lcom/otatracker/vivo/PatchInfo;

    .line 402
    const-string v2, "version"

    invoke-static {v0, v2}, Lcom/otatracker/vivo/OtaProtocolKt;->access$stringOrEmpty(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 403
    const-string v2, "pk"

    invoke-static {v0, v2}, Lcom/otatracker/vivo/OtaProtocolKt;->access$stringOrEmpty(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 404
    const-string v2, "pkName"

    invoke-static {v0, v2}, Lcom/otatracker/vivo/OtaProtocolKt;->access$stringOrEmpty(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 405
    const-string v2, "pkLen"

    const-wide/16 v7, 0x0

    invoke-virtual {v0, v2, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v7

    .line 406
    const-string v2, "pkSha256"

    invoke-static {v0, v2}, Lcom/otatracker/vivo/OtaProtocolKt;->access$stringOrEmpty(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 407
    const-string v2, "h5Url"

    invoke-static {v0, v2}, Lcom/otatracker/vivo/OtaProtocolKt;->access$stringOrEmpty(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 408
    const-string v2, "h5Zip"

    invoke-static {v0, v2}, Lcom/otatracker/vivo/OtaProtocolKt;->access$stringOrEmpty(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 409
    const-string v2, "osVer"

    invoke-static {v0, v2}, Lcom/otatracker/vivo/OtaProtocolKt;->access$stringOrEmpty(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 410
    const-string v2, "ardVer"

    invoke-static {v0, v2}, Lcom/otatracker/vivo/OtaProtocolKt;->access$stringOrEmpty(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 411
    const-string v2, "otaType"

    invoke-static {v0, v2}, Lcom/otatracker/vivo/OtaProtocolKt;->access$stringOrEmpty(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 412
    const-string v2, "way"

    const/4 v3, -0x1

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v15

    move-object v3, v1

    .line 401
    invoke-direct/range {v3 .. v15}, Lcom/otatracker/vivo/PatchInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-object v1
.end method

.method private final resolveDownload(Lcom/otatracker/vivo/DeviceProfile;Lcom/otatracker/vivo/PatchInfo;)Ljava/lang/String;
    .locals 19

    .line 447
    invoke-virtual/range {p2 .. p2}, Lcom/otatracker/vivo/PatchInfo;->getPk()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/otatracker/vivo/SafeNet;->checkOfficialUrl(Ljava/lang/String;)V

    .line 448
    const-string v1, "http"

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    return-object v0

    .line 449
    :cond_0
    move-object v5, v0

    check-cast v5, Ljava/lang/CharSequence;

    const-string v6, "/pk/redir"

    move-object v7, v6

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v5, v7, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    return-object v0

    .line 451
    :cond_1
    invoke-static {v0, v6, v4, v3, v4}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 452
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/pk/redirPost.do"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 453
    const-string v7, "?"

    move-object v8, v7

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v5, v8, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-static {v0, v7, v4, v3, v4}, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    const-string v0, ""

    :goto_0
    move-object v5, v0

    .line 454
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v7, "yyyy-MM-dd HH:mm:ss"

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v7, v8}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 455
    const-string v7, "UTC"

    invoke-static {v7}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 456
    new-instance v7, Ljava/util/Date;

    invoke-direct {v7}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v7}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    const/4 v7, 0x7

    .line 459
    new-array v7, v7, [Lkotlin/Pair;

    const-string v8, "model"

    invoke-virtual/range {p1 .. p1}, Lcom/otatracker/vivo/DeviceProfile;->getModel()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v8

    aput-object v8, v7, v2

    .line 460
    const-string v8, "version"

    invoke-virtual/range {p1 .. p1}, Lcom/otatracker/vivo/DeviceProfile;->getComposeVersion()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v8

    const/4 v9, 0x1

    aput-object v8, v7, v9

    .line 461
    const-string v8, "osVersion"

    invoke-virtual/range {p1 .. p1}, Lcom/otatracker/vivo/DeviceProfile;->getOsDisplay()Ljava/lang/String;

    move-result-object v10

    invoke-static {v8, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v8

    aput-object v8, v7, v3

    .line 462
    const-string v8, "occurTime"

    invoke-static {v8, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v8, 0x3

    aput-object v0, v7, v8

    .line 463
    const-string v0, "romVersion"

    invoke-virtual/range {p1 .. p1}, Lcom/otatracker/vivo/DeviceProfile;->getOsDisplay()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v8, 0x4

    aput-object v0, v7, v8

    .line 464
    const-string v0, "hwVer"

    invoke-virtual/range {p1 .. p1}, Lcom/otatracker/vivo/DeviceProfile;->getHardware()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v8, 0x5

    aput-object v0, v7, v8

    .line 465
    const-string v0, "swVer"

    invoke-virtual/range {p1 .. p1}, Lcom/otatracker/vivo/DeviceProfile;->getSwVersion()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    const/4 v8, 0x6

    aput-object v0, v7, v8

    .line 458
    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Ljava/lang/Iterable;

    .line 466
    const-string v7, "&"

    move-object v11, v7

    check-cast v11, Ljava/lang/CharSequence;

    new-instance v16, Lcom/otatracker/vivo/OtaClient$$ExternalSyntheticLambda0;

    invoke-direct/range {v16 .. v16}, Lcom/otatracker/vivo/OtaClient$$ExternalSyntheticLambda0;-><init>()V

    const/16 v17, 0x1e

    const/16 v18, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v10 .. v18}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    .line 469
    new-array v0, v3, [Ljava/lang/Integer;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v0, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v0, v9

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    move-object v0, v4

    :cond_3
    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_6

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 470
    invoke-virtual/range {p2 .. p2}, Lcom/otatracker/vivo/PatchInfo;->getVersion()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/otatracker/vivo/OtaProtocolKt;->enc(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "&upversion="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "&dlrequest="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 472
    :try_start_0
    sget-object v10, Lcom/otatracker/vivo/OtaHttp;->INSTANCE:Lcom/otatracker/vivo/OtaHttp;

    invoke-virtual {v10, v6, v0}, Lcom/otatracker/vivo/OtaHttp;->postEncrypted(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 473
    const-string v10, "data"

    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v10

    .line 474
    instance-of v11, v10, Ljava/lang/String;

    if-eqz v11, :cond_4

    move-object v11, v10

    check-cast v11, Ljava/lang/String;

    invoke-static {v11, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4

    check-cast v10, Ljava/lang/String;

    invoke-static {v10}, Lcom/otatracker/vivo/SafeNet;->checkOfficialUrl(Ljava/lang/String;)V

    return-object v10

    .line 475
    :cond_4
    const-string v10, "retcode"

    const/4 v11, -0x1

    invoke-virtual {v0, v10, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    if-eqz v10, :cond_5

    .line 477
    const-string v11, "message"

    invoke-static {v0, v11}, Lcom/otatracker/vivo/OtaProtocolKt;->access$stringOrEmpty(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "redirect retcode "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ": "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    .line 479
    :cond_5
    const-string v0, "redirect response did not contain a direct URL"
    :try_end_0
    .catch Lcom/otatracker/vivo/OtaException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_1

    :catch_0
    move-exception v0

    .line 482
    invoke-virtual {v0}, Lcom/otatracker/vivo/OtaException;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_3

    const-string v0, "redirect request failed"

    goto/16 :goto_1

    .line 485
    :cond_6
    new-instance v1, Lcom/otatracker/vivo/OtaException;

    if-nez v0, :cond_7

    const-string v0, "unknown error"

    :cond_7
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Could not resolve download link: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static final resolveDownload$lambda$2(Lkotlin/Pair;)Ljava/lang/CharSequence;
    .locals 2

    const-string v0, "<destruct>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 466
    invoke-virtual {p0}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Lcom/otatracker/vivo/OtaProtocolKt;->enc(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    return-object p0
.end method

.method public static synthetic run$default(Lcom/otatracker/vivo/OtaClient;Lcom/otatracker/vivo/DeviceProfile;Lcom/otatracker/vivo/CheckMode;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/otatracker/vivo/TrackerRun;
    .locals 0

    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_0

    .line 506
    new-instance p3, Lcom/otatracker/vivo/OtaClient$$ExternalSyntheticLambda1;

    invoke-direct {p3}, Lcom/otatracker/vivo/OtaClient$$ExternalSyntheticLambda1;-><init>()V

    :cond_0
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_1

    .line 507
    new-instance p4, Lcom/otatracker/vivo/OtaClient$$ExternalSyntheticLambda2;

    invoke-direct {p4}, Lcom/otatracker/vivo/OtaClient$$ExternalSyntheticLambda2;-><init>()V

    .line 503
    :cond_1
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/otatracker/vivo/OtaClient;->run(Lcom/otatracker/vivo/DeviceProfile;Lcom/otatracker/vivo/CheckMode;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)Lcom/otatracker/vivo/TrackerRun;

    move-result-object p0

    return-object p0
.end method

.method private static final run$doCheck(Lkotlin/jvm/functions/Function1;Lcom/otatracker/vivo/DeviceProfile;Ljava/util/ArrayList;Lkotlin/jvm/functions/Function1;Ljava/lang/String;Ljava/lang/String;ZZ)Lcom/otatracker/vivo/CheckOutcome;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Lcom/otatracker/vivo/DeviceProfile;",
            "Ljava/util/ArrayList<",
            "Lcom/otatracker/vivo/CheckOutcome;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/otatracker/vivo/CheckOutcome;",
            "Lkotlin/Unit;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "ZZ)",
            "Lcom/otatracker/vivo/CheckOutcome;"
        }
    .end annotation

    move/from16 v0, p7

    if-eqz v0, :cond_0

    .line 512
    const-string v1, "Contacting trial endpoint\u2026"

    goto :goto_0

    :cond_0
    const-string v1, "Contacting Vivo India service\u2026"

    :goto_0
    move-object v2, p0

    invoke-interface {p0, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 513
    sget-object v1, Lcom/otatracker/vivo/OtaClient;->INSTANCE:Lcom/otatracker/vivo/OtaClient;

    move-object v2, p1

    move-object/from16 v3, p5

    move/from16 v4, p6

    invoke-direct {v1, p1, v3, v4, v0}, Lcom/otatracker/vivo/OtaClient;->check(Lcom/otatracker/vivo/DeviceProfile;Ljava/lang/String;ZZ)Lcom/otatracker/vivo/CheckOutcome;

    move-result-object v2

    const/16 v11, 0xfe

    const/4 v12, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v3, p4

    invoke-static/range {v2 .. v12}, Lcom/otatracker/vivo/CheckOutcome;->copy$default(Lcom/otatracker/vivo/CheckOutcome;Ljava/lang/String;Ljava/lang/String;ZZILjava/lang/String;Lcom/otatracker/vivo/PatchInfo;Lcom/otatracker/vivo/ExtInfo;ILjava/lang/Object;)Lcom/otatracker/vivo/CheckOutcome;

    move-result-object v0

    .line 514
    move-object v1, p2

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, p3

    .line 515
    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private static final run$lambda$3(Lcom/otatracker/vivo/CheckOutcome;)Lkotlin/Unit;
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 506
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final run$lambda$4(Ljava/lang/String;)Lkotlin/Unit;
    .locals 1

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 507
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final run(Lcom/otatracker/vivo/DeviceProfile;Lcom/otatracker/vivo/CheckMode;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)Lcom/otatracker/vivo/TrackerRun;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/otatracker/vivo/DeviceProfile;",
            "Lcom/otatracker/vivo/CheckMode;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/otatracker/vivo/CheckOutcome;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;)",
            "Lcom/otatracker/vivo/TrackerRun;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    move-object/from16 v11, p4

    const-string v1, "profile"

    invoke-static {v9, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "mode"

    invoke-static {v10, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "onStep"

    move-object/from16 v12, p3

    invoke-static {v12, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "onStatus"

    invoke-static {v11, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 509
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 521
    sget-object v1, Lcom/otatracker/vivo/OtaClient$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual/range {p2 .. p2}, Lcom/otatracker/vivo/CheckMode;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v14, 0x1

    const/4 v15, 0x0

    if-eq v1, v14, :cond_3

    const/4 v2, 0x2

    if-eq v1, v2, :cond_2

    const/4 v2, 0x3

    if-eq v1, v2, :cond_1

    const/4 v2, 0x4

    if-ne v1, v2, :cond_0

    const/4 v7, 0x1

    const/4 v8, 0x1

    .line 537
    const-string v5, "Trial / Early Access check"

    const-string v6, "/upgrade/trial/getTastePk"

    move-object/from16 v1, p4

    move-object/from16 v2, p1

    move-object v3, v13

    move-object/from16 v4, p3

    invoke-static/range {v1 .. v8}, Lcom/otatracker/vivo/OtaClient;->run$doCheck(Lkotlin/jvm/functions/Function1;Lcom/otatracker/vivo/DeviceProfile;Ljava/util/ArrayList;Lkotlin/jvm/functions/Function1;Ljava/lang/String;Ljava/lang/String;ZZ)Lcom/otatracker/vivo/CheckOutcome;

    move-result-object v1

    goto :goto_0

    .line 521
    :cond_0
    new-instance v1, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v1}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v1

    :cond_1
    const/4 v7, 0x1

    const/4 v8, 0x0

    .line 535
    const-string v5, "Full package check"

    const-string v6, "/vgc/v2/getVgcAndPatch.do"

    move-object/from16 v1, p4

    move-object/from16 v2, p1

    move-object v3, v13

    move-object/from16 v4, p3

    invoke-static/range {v1 .. v8}, Lcom/otatracker/vivo/OtaClient;->run$doCheck(Lkotlin/jvm/functions/Function1;Lcom/otatracker/vivo/DeviceProfile;Ljava/util/ArrayList;Lkotlin/jvm/functions/Function1;Ljava/lang/String;Ljava/lang/String;ZZ)Lcom/otatracker/vivo/CheckOutcome;

    move-result-object v1

    goto :goto_0

    :cond_2
    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 533
    const-string v5, "Normal check (incremental)"

    const-string v6, "/vgc/v2/getVgcAndPatch.do"

    move-object/from16 v1, p4

    move-object/from16 v2, p1

    move-object v3, v13

    move-object/from16 v4, p3

    invoke-static/range {v1 .. v8}, Lcom/otatracker/vivo/OtaClient;->run$doCheck(Lkotlin/jvm/functions/Function1;Lcom/otatracker/vivo/DeviceProfile;Ljava/util/ArrayList;Lkotlin/jvm/functions/Function1;Ljava/lang/String;Ljava/lang/String;ZZ)Lcom/otatracker/vivo/CheckOutcome;

    move-result-object v1

    :goto_0
    move v2, v15

    goto :goto_1

    :cond_3
    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 523
    const-string v5, "Normal check (incremental)"

    const-string v6, "/vgc/v2/getVgcAndPatch.do"

    move-object/from16 v1, p4

    move-object/from16 v2, p1

    move-object v3, v13

    move-object/from16 v4, p3

    invoke-static/range {v1 .. v8}, Lcom/otatracker/vivo/OtaClient;->run$doCheck(Lkotlin/jvm/functions/Function1;Lcom/otatracker/vivo/DeviceProfile;Ljava/util/ArrayList;Lkotlin/jvm/functions/Function1;Ljava/lang/String;Ljava/lang/String;ZZ)Lcom/otatracker/vivo/CheckOutcome;

    move-result-object v1

    .line 524
    invoke-virtual {v1}, Lcom/otatracker/vivo/CheckOutcome;->getPatch()Lcom/otatracker/vivo/PatchInfo;

    move-result-object v2

    if-eqz v2, :cond_4

    goto :goto_0

    .line 527
    :cond_4
    const-string v1, "Requesting full package\u2026"

    invoke-interface {v11, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v7, 0x1

    const/4 v8, 0x0

    .line 528
    const-string v5, "Full package check"

    const-string v6, "/vgc/v2/getVgcAndPatch.do"

    move-object/from16 v1, p4

    move-object/from16 v2, p1

    move-object v3, v13

    move-object/from16 v4, p3

    invoke-static/range {v1 .. v8}, Lcom/otatracker/vivo/OtaClient;->run$doCheck(Lkotlin/jvm/functions/Function1;Lcom/otatracker/vivo/DeviceProfile;Ljava/util/ArrayList;Lkotlin/jvm/functions/Function1;Ljava/lang/String;Ljava/lang/String;ZZ)Lcom/otatracker/vivo/CheckOutcome;

    move-result-object v1

    move v2, v14

    .line 540
    :goto_1
    invoke-virtual {v1}, Lcom/otatracker/vivo/CheckOutcome;->getPatch()Lcom/otatracker/vivo/PatchInfo;

    move-result-object v4

    const/4 v12, 0x0

    if-nez v4, :cond_5

    .line 541
    new-instance v2, Lcom/otatracker/vivo/TrackerRun;

    check-cast v13, Ljava/lang/Iterable;

    invoke-static {v13}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    invoke-direct {v0, v10, v1}, Lcom/otatracker/vivo/OtaClient;->noPackageMessage(Lcom/otatracker/vivo/CheckMode;Lcom/otatracker/vivo/CheckOutcome;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v3, v12, v1}, Lcom/otatracker/vivo/TrackerRun;-><init>(Ljava/util/List;Lcom/otatracker/vivo/TrackerResult;Ljava/lang/String;)V

    return-object v2

    .line 542
    :cond_5
    invoke-virtual {v4}, Lcom/otatracker/vivo/PatchInfo;->getPk()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_a

    .line 546
    const-string v3, "Resolving direct link\u2026"

    invoke-interface {v11, v3}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 547
    invoke-direct {v0, v9, v4}, Lcom/otatracker/vivo/OtaClient;->resolveDownload(Lcom/otatracker/vivo/DeviceProfile;Lcom/otatracker/vivo/PatchInfo;)Ljava/lang/String;

    move-result-object v5

    .line 549
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    if-eqz v2, :cond_6

    .line 551
    move-object v2, v3

    check-cast v2, Ljava/util/Collection;

    const-string v6, "Incremental check returned no update; the server was asked for the full package instead."

    invoke-interface {v2, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 553
    :cond_6
    invoke-virtual {v4}, Lcom/otatracker/vivo/PatchInfo;->getVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual/range {p1 .. p1}, Lcom/otatracker/vivo/DeviceProfile;->getSwVersion()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 554
    move-object v2, v3

    check-cast v2, Ljava/util/Collection;

    const-string v6, "Same build as installed \u2014 this is a full reinstall package, not a newer update."

    invoke-interface {v2, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 555
    :cond_7
    invoke-virtual {v4}, Lcom/otatracker/vivo/PatchInfo;->getVersion()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_8

    .line 556
    move-object v2, v3

    check-cast v2, Ljava/util/Collection;

    const-string v6, "Offered version differs from the installed build."

    invoke-interface {v2, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 559
    :cond_8
    :goto_2
    new-instance v2, Lcom/otatracker/vivo/TrackerRun;

    .line 560
    check-cast v13, Ljava/lang/Iterable;

    invoke-static {v13}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v10

    .line 561
    new-instance v11, Lcom/otatracker/vivo/TrackerResult;

    .line 564
    move-object v6, v3

    check-cast v6, Ljava/util/List;

    .line 565
    invoke-virtual {v4}, Lcom/otatracker/vivo/PatchInfo;->getVersion()Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Lcom/otatracker/vivo/DeviceProfile;->getSwVersion()Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    .line 566
    invoke-virtual {v4}, Lcom/otatracker/vivo/PatchInfo;->getVersion()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_9

    invoke-virtual {v4}, Lcom/otatracker/vivo/PatchInfo;->getVersion()Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Lcom/otatracker/vivo/DeviceProfile;->getSwVersion()Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    move v8, v14

    goto :goto_3

    :cond_9
    move v8, v15

    .line 567
    :goto_3
    invoke-virtual {v1}, Lcom/otatracker/vivo/CheckOutcome;->getFullRequested()Z

    move-result v9

    move-object v3, v11

    .line 561
    invoke-direct/range {v3 .. v9}, Lcom/otatracker/vivo/TrackerResult;-><init>(Lcom/otatracker/vivo/PatchInfo;Ljava/lang/String;Ljava/util/List;ZZZ)V

    .line 559
    invoke-direct {v2, v10, v11, v12}, Lcom/otatracker/vivo/TrackerRun;-><init>(Ljava/util/List;Lcom/otatracker/vivo/TrackerResult;Ljava/lang/String;)V

    return-object v2

    .line 543
    :cond_a
    new-instance v1, Lcom/otatracker/vivo/OtaException;

    const-string v2, "The server returned a package without a download reference."

    invoke-direct {v1, v2}, Lcom/otatracker/vivo/OtaException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
