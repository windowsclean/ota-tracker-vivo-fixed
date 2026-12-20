.class final Lcom/otatracker/vivo/ZipVerifier$Entry;
.super Ljava/lang/Object;
.source "ZipVerifier.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/otatracker/vivo/ZipVerifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Entry"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0010\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0012\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0005H\u00c6\u0003J1\u0010\u0014\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u0015\u001a\u00020\u00162\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0018\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u0019\u001a\u00020\u001aH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\rR\u0011\u0010\u0007\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\r\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/otatracker/vivo/ZipVerifier$Entry;",
        "",
        "comp",
        "",
        "csize",
        "",
        "usize",
        "lho",
        "<init>",
        "(IJJJ)V",
        "getComp",
        "()I",
        "getCsize",
        "()J",
        "getUsize",
        "getLho",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
        "",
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


# instance fields
.field private final comp:I

.field private final csize:J

.field private final lho:J

.field private final usize:J


# direct methods
.method public constructor <init>(IJJJ)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/otatracker/vivo/ZipVerifier$Entry;->comp:I

    iput-wide p2, p0, Lcom/otatracker/vivo/ZipVerifier$Entry;->csize:J

    iput-wide p4, p0, Lcom/otatracker/vivo/ZipVerifier$Entry;->usize:J

    iput-wide p6, p0, Lcom/otatracker/vivo/ZipVerifier$Entry;->lho:J

    return-void
.end method

.method public static synthetic copy$default(Lcom/otatracker/vivo/ZipVerifier$Entry;IJJJILjava/lang/Object;)Lcom/otatracker/vivo/ZipVerifier$Entry;
    .locals 4

    and-int/lit8 p9, p8, 0x1

    if-eqz p9, :cond_0

    iget p1, p0, Lcom/otatracker/vivo/ZipVerifier$Entry;->comp:I

    :cond_0
    and-int/lit8 p9, p8, 0x2

    if-eqz p9, :cond_1

    iget-wide p2, p0, Lcom/otatracker/vivo/ZipVerifier$Entry;->csize:J

    :cond_1
    move-wide v0, p2

    and-int/lit8 p2, p8, 0x4

    if-eqz p2, :cond_2

    iget-wide p4, p0, Lcom/otatracker/vivo/ZipVerifier$Entry;->usize:J

    :cond_2
    move-wide v2, p4

    and-int/lit8 p2, p8, 0x8

    if-eqz p2, :cond_3

    iget-wide p6, p0, Lcom/otatracker/vivo/ZipVerifier$Entry;->lho:J

    :cond_3
    move-wide p8, p6

    move-object p2, p0

    move p3, p1

    move-wide p4, v0

    move-wide p6, v2

    invoke-virtual/range {p2 .. p9}, Lcom/otatracker/vivo/ZipVerifier$Entry;->copy(IJJJ)Lcom/otatracker/vivo/ZipVerifier$Entry;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/otatracker/vivo/ZipVerifier$Entry;->comp:I

    return v0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/otatracker/vivo/ZipVerifier$Entry;->csize:J

    return-wide v0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/otatracker/vivo/ZipVerifier$Entry;->usize:J

    return-wide v0
.end method

.method public final component4()J
    .locals 2

    iget-wide v0, p0, Lcom/otatracker/vivo/ZipVerifier$Entry;->lho:J

    return-wide v0
.end method

.method public final copy(IJJJ)Lcom/otatracker/vivo/ZipVerifier$Entry;
    .locals 9

    new-instance v8, Lcom/otatracker/vivo/ZipVerifier$Entry;

    move-object v0, v8

    move v1, p1

    move-wide v2, p2

    move-wide v4, p4

    move-wide v6, p6

    invoke-direct/range {v0 .. v7}, Lcom/otatracker/vivo/ZipVerifier$Entry;-><init>(IJJJ)V

    return-object v8
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/otatracker/vivo/ZipVerifier$Entry;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/otatracker/vivo/ZipVerifier$Entry;

    iget v1, p0, Lcom/otatracker/vivo/ZipVerifier$Entry;->comp:I

    iget v3, p1, Lcom/otatracker/vivo/ZipVerifier$Entry;->comp:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/otatracker/vivo/ZipVerifier$Entry;->csize:J

    iget-wide v5, p1, Lcom/otatracker/vivo/ZipVerifier$Entry;->csize:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/otatracker/vivo/ZipVerifier$Entry;->usize:J

    iget-wide v5, p1, Lcom/otatracker/vivo/ZipVerifier$Entry;->usize:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget-wide v3, p0, Lcom/otatracker/vivo/ZipVerifier$Entry;->lho:J

    iget-wide v5, p1, Lcom/otatracker/vivo/ZipVerifier$Entry;->lho:J

    cmp-long p1, v3, v5

    if-eqz p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getComp()I
    .locals 1

    .line 34
    iget v0, p0, Lcom/otatracker/vivo/ZipVerifier$Entry;->comp:I

    return v0
.end method

.method public final getCsize()J
    .locals 2

    .line 34
    iget-wide v0, p0, Lcom/otatracker/vivo/ZipVerifier$Entry;->csize:J

    return-wide v0
.end method

.method public final getLho()J
    .locals 2

    .line 34
    iget-wide v0, p0, Lcom/otatracker/vivo/ZipVerifier$Entry;->lho:J

    return-wide v0
.end method

.method public final getUsize()J
    .locals 2

    .line 34
    iget-wide v0, p0, Lcom/otatracker/vivo/ZipVerifier$Entry;->usize:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/otatracker/vivo/ZipVerifier$Entry;->comp:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/otatracker/vivo/ZipVerifier$Entry;->csize:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/otatracker/vivo/ZipVerifier$Entry;->usize:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/otatracker/vivo/ZipVerifier$Entry;->lho:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    iget v0, p0, Lcom/otatracker/vivo/ZipVerifier$Entry;->comp:I

    iget-wide v1, p0, Lcom/otatracker/vivo/ZipVerifier$Entry;->csize:J

    iget-wide v3, p0, Lcom/otatracker/vivo/ZipVerifier$Entry;->usize:J

    iget-wide v5, p0, Lcom/otatracker/vivo/ZipVerifier$Entry;->lho:J

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Entry(comp="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, ", csize="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", usize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", lho="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
