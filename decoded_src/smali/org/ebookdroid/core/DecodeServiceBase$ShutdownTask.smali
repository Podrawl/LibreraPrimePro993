.class Lorg/ebookdroid/core/DecodeServiceBase$ShutdownTask;
.super Lorg/ebookdroid/core/DecodeServiceBase$Task;
.source "DecodeServiceBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ebookdroid/core/DecodeServiceBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ShutdownTask"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/ebookdroid/core/DecodeServiceBase;


# direct methods
.method public constructor <init>(Lorg/ebookdroid/core/DecodeServiceBase;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 901
    iput-object p1, p0, Lorg/ebookdroid/core/DecodeServiceBase$ShutdownTask;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    const/4 v0, 0x0

    .line 902
    invoke-direct {p0, p1, v0}, Lorg/ebookdroid/core/DecodeServiceBase$Task;-><init>(Lorg/ebookdroid/core/DecodeServiceBase;I)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 907
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase$ShutdownTask;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget-object v0, v0, Lorg/ebookdroid/core/DecodeServiceBase;->executor:Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;

    invoke-virtual {v0}, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->shutdown()V

    return-void
.end method
