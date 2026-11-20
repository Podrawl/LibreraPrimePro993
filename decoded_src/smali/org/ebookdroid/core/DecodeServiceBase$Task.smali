.class abstract Lorg/ebookdroid/core/DecodeServiceBase$Task;
.super Ljava/lang/Object;
.source "DecodeServiceBase.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ebookdroid/core/DecodeServiceBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x400
    name = "Task"
.end annotation


# instance fields
.field final cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final id:J

.field final priority:I


# direct methods
.method constructor <init>(Lorg/ebookdroid/core/DecodeServiceBase;I)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x10
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 893
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 889
    sget-object p1, Lorg/ebookdroid/core/DecodeServiceBase;->TASK_ID_SEQ:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/ebookdroid/core/DecodeServiceBase$Task;->id:J

    .line 890
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object p1, p0, Lorg/ebookdroid/core/DecodeServiceBase$Task;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 894
    iput p2, p0, Lorg/ebookdroid/core/DecodeServiceBase$Task;->priority:I

    return-void
.end method
