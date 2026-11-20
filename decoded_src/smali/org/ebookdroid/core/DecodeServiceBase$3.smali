.class Lorg/ebookdroid/core/DecodeServiceBase$3;
.super Lorg/ebookdroid/core/DecodeServiceBase$Task;
.source "DecodeServiceBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/ebookdroid/core/DecodeServiceBase;->deleteAnnotation(JIILcom/foobnix/android/utils/ResultResponse;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/ebookdroid/core/DecodeServiceBase;

.field final synthetic val$index:I

.field final synthetic val$page:I

.field final synthetic val$pageHandle:J

.field final synthetic val$response:Lcom/foobnix/android/utils/ResultResponse;


# direct methods
.method constructor <init>(Lorg/ebookdroid/core/DecodeServiceBase;IJILcom/foobnix/android/utils/ResultResponse;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x10,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 188
    iput-object p1, p0, Lorg/ebookdroid/core/DecodeServiceBase$3;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iput-wide p3, p0, Lorg/ebookdroid/core/DecodeServiceBase$3;->val$pageHandle:J

    iput p5, p0, Lorg/ebookdroid/core/DecodeServiceBase$3;->val$index:I

    iput-object p6, p0, Lorg/ebookdroid/core/DecodeServiceBase$3;->val$response:Lcom/foobnix/android/utils/ResultResponse;

    iput p7, p0, Lorg/ebookdroid/core/DecodeServiceBase$3;->val$page:I

    invoke-direct {p0, p1, p2}, Lorg/ebookdroid/core/DecodeServiceBase$Task;-><init>(Lorg/ebookdroid/core/DecodeServiceBase;I)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 192
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase$3;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    invoke-static {v0}, Lorg/ebookdroid/core/DecodeServiceBase;->-$$Nest$fgetcodecDocument(Lorg/ebookdroid/core/DecodeServiceBase;)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object v0

    iget-wide v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$3;->val$pageHandle:J

    iget v3, p0, Lorg/ebookdroid/core/DecodeServiceBase$3;->val$index:I

    invoke-interface {v0, v1, v2, v3}, Lorg/ebookdroid/core/codec/CodecDocument;->deleteAnnotation(JI)V

    .line 193
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase$3;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    invoke-static {v0}, Lorg/ebookdroid/core/DecodeServiceBase;->-$$Nest$fgetpages(Lorg/ebookdroid/core/DecodeServiceBase;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 194
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase$3;->val$response:Lcom/foobnix/android/utils/ResultResponse;

    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$3;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget v2, p0, Lorg/ebookdroid/core/DecodeServiceBase$3;->val$page:I

    invoke-virtual {v1, v2}, Lorg/ebookdroid/core/DecodeServiceBase;->getPage(I)Lorg/ebookdroid/core/codec/CodecPage;

    move-result-object v1

    invoke-interface {v1}, Lorg/ebookdroid/core/codec/CodecPage;->getAnnotations()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    return-void
.end method
