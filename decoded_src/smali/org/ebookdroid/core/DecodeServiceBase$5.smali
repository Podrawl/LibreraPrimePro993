.class Lorg/ebookdroid/core/DecodeServiceBase$5;
.super Lorg/ebookdroid/core/DecodeServiceBase$Task;
.source "DecodeServiceBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/ebookdroid/core/DecodeServiceBase;->underlineText(I[Landroid/graphics/PointF;ILcom/foobnix/pdf/info/model/AnnotationType;Lcom/foobnix/android/utils/ResultResponse;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/ebookdroid/core/DecodeServiceBase;

.field final synthetic val$callback:Lcom/foobnix/android/utils/ResultResponse;

.field final synthetic val$color:I

.field final synthetic val$page:I

.field final synthetic val$points:[Landroid/graphics/PointF;

.field final synthetic val$type:Lcom/foobnix/pdf/info/model/AnnotationType;


# direct methods
.method constructor <init>(Lorg/ebookdroid/core/DecodeServiceBase;II[Landroid/graphics/PointF;Lcom/foobnix/pdf/info/model/AnnotationType;ILcom/foobnix/android/utils/ResultResponse;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x10,
            0x1010,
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
            null,
            null
        }
    .end annotation

    .line 279
    iput-object p1, p0, Lorg/ebookdroid/core/DecodeServiceBase$5;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iput p3, p0, Lorg/ebookdroid/core/DecodeServiceBase$5;->val$page:I

    iput-object p4, p0, Lorg/ebookdroid/core/DecodeServiceBase$5;->val$points:[Landroid/graphics/PointF;

    iput-object p5, p0, Lorg/ebookdroid/core/DecodeServiceBase$5;->val$type:Lcom/foobnix/pdf/info/model/AnnotationType;

    iput p6, p0, Lorg/ebookdroid/core/DecodeServiceBase$5;->val$color:I

    iput-object p7, p0, Lorg/ebookdroid/core/DecodeServiceBase$5;->val$callback:Lcom/foobnix/android/utils/ResultResponse;

    invoke-direct {p0, p1, p2}, Lorg/ebookdroid/core/DecodeServiceBase$Task;-><init>(Lorg/ebookdroid/core/DecodeServiceBase;I)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 283
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase$5;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$5;->val$page:I

    invoke-virtual {v0, v1}, Lorg/ebookdroid/core/DecodeServiceBase;->getPage(I)Lorg/ebookdroid/core/codec/CodecPage;

    move-result-object v0

    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$5;->val$points:[Landroid/graphics/PointF;

    iget-object v2, p0, Lorg/ebookdroid/core/DecodeServiceBase$5;->val$type:Lcom/foobnix/pdf/info/model/AnnotationType;

    iget v3, p0, Lorg/ebookdroid/core/DecodeServiceBase$5;->val$color:I

    invoke-static {v3}, Lcom/foobnix/sys/Colors;->toMupdfColor(I)[F

    move-result-object v3

    invoke-interface {v0, v1, v2, v3}, Lorg/ebookdroid/core/codec/CodecPage;->addMarkupAnnotation([Landroid/graphics/PointF;Lcom/foobnix/pdf/info/model/AnnotationType;[F)V

    .line 284
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase$5;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    invoke-static {v0}, Lorg/ebookdroid/core/DecodeServiceBase;->-$$Nest$fgetpages(Lorg/ebookdroid/core/DecodeServiceBase;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 285
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase$5;->val$callback:Lcom/foobnix/android/utils/ResultResponse;

    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$5;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget v2, p0, Lorg/ebookdroid/core/DecodeServiceBase$5;->val$page:I

    invoke-virtual {v1, v2}, Lorg/ebookdroid/core/DecodeServiceBase;->getPage(I)Lorg/ebookdroid/core/codec/CodecPage;

    move-result-object v1

    invoke-interface {v1}, Lorg/ebookdroid/core/codec/CodecPage;->getAnnotations()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    return-void
.end method
