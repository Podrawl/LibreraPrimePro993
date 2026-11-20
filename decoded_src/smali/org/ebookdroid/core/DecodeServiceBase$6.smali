.class Lorg/ebookdroid/core/DecodeServiceBase$6;
.super Lorg/ebookdroid/core/DecodeServiceBase$Task;
.source "DecodeServiceBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/ebookdroid/core/DecodeServiceBase;->getOutline(Lcom/foobnix/android/utils/ResultResponse;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/ebookdroid/core/DecodeServiceBase;

.field final synthetic val$response:Lcom/foobnix/android/utils/ResultResponse;


# direct methods
.method constructor <init>(Lorg/ebookdroid/core/DecodeServiceBase;ILcom/foobnix/android/utils/ResultResponse;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x10,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 498
    iput-object p1, p0, Lorg/ebookdroid/core/DecodeServiceBase$6;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iput-object p3, p0, Lorg/ebookdroid/core/DecodeServiceBase$6;->val$response:Lcom/foobnix/android/utils/ResultResponse;

    invoke-direct {p0, p1, p2}, Lorg/ebookdroid/core/DecodeServiceBase$Task;-><init>(Lorg/ebookdroid/core/DecodeServiceBase;I)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 502
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase$6;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    invoke-static {v0}, Lorg/ebookdroid/core/DecodeServiceBase;->-$$Nest$fgetcodecDocument(Lorg/ebookdroid/core/DecodeServiceBase;)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object v0

    if-nez v0, :cond_0

    .line 503
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase$6;->val$response:Lcom/foobnix/android/utils/ResultResponse;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    return-void

    .line 506
    :cond_0
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase$6;->val$response:Lcom/foobnix/android/utils/ResultResponse;

    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$6;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    invoke-static {v1}, Lorg/ebookdroid/core/DecodeServiceBase;->-$$Nest$fgetcodecDocument(Lorg/ebookdroid/core/DecodeServiceBase;)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object v1

    invoke-interface {v1}, Lorg/ebookdroid/core/codec/CodecDocument;->getOutline()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    return-void
.end method
