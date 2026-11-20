.class Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable$1;
.super Ljava/lang/Object;
.source "DecodeServiceBase.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->shutdown()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;


# direct methods
.method constructor <init>(Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 816
    iput-object p1, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable$1;->this$1:Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 820
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable$1;->this$1:Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;

    invoke-static {v0}, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->-$$Nest$mshutdownInner(Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;)V

    return-void
.end method
