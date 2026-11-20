.class public Lcom/foobnix/android/utils/MemoryUtils;
.super Ljava/lang/Object;
.source "MemoryUtils.java"


# static fields
.field public static MAX_MEMORY_SIZE:J

.field public static RECOMENDED_MEMORY_SIZE:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 5
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v0

    sput-wide v0, Lcom/foobnix/android/utils/MemoryUtils;->MAX_MEMORY_SIZE:J

    .line 6
    invoke-static {}, Lcom/foobnix/android/utils/MemoryUtils;->getRecomendedAllocatedSizeInMB()J

    move-result-wide v0

    sput-wide v0, Lcom/foobnix/android/utils/MemoryUtils;->RECOMENDED_MEMORY_SIZE:J

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getMaxSizeInMB()J
    .locals 4

    .line 22
    sget-wide v0, Lcom/foobnix/android/utils/MemoryUtils;->MAX_MEMORY_SIZE:J

    const-wide/16 v2, 0x400

    div-long/2addr v0, v2

    div-long/2addr v0, v2

    return-wide v0
.end method

.method public static getRecomendedAllocatedSizeInMB()J
    .locals 5

    .line 9
    invoke-static {}, Lcom/foobnix/android/utils/MemoryUtils;->getMaxSizeInMB()J

    move-result-wide v0

    const-wide/16 v2, 0x2

    div-long/2addr v0, v2

    const-wide/16 v2, 0x40

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    return-wide v2

    :cond_0
    const-wide/16 v2, 0x100

    cmp-long v4, v0, v2

    if-ltz v4, :cond_1

    return-wide v2

    :cond_1
    return-wide v0
.end method
