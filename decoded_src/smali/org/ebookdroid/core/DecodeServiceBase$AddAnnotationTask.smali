.class Lorg/ebookdroid/core/DecodeServiceBase$AddAnnotationTask;
.super Lorg/ebookdroid/core/DecodeServiceBase$Task;
.source "DecodeServiceBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ebookdroid/core/DecodeServiceBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "AddAnnotationTask"
.end annotation


# instance fields
.field private alpha:F

.field private color:I

.field private onResult:Lcom/foobnix/android/utils/ResultResponse;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/Annotation;",
            ">;>;>;"
        }
    .end annotation
.end field

.field private points:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Landroid/graphics/PointF;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lorg/ebookdroid/core/DecodeServiceBase;

.field private width:F


# direct methods
.method public constructor <init>(Lorg/ebookdroid/core/DecodeServiceBase;Ljava/util/Map;IFFLcom/foobnix/android/utils/ResultResponse;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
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

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Landroid/graphics/PointF;",
            ">;>;IFF",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/Annotation;",
            ">;>;>;)V"
        }
    .end annotation

    .line 919
    iput-object p1, p0, Lorg/ebookdroid/core/DecodeServiceBase$AddAnnotationTask;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    const/4 v0, 0x1

    .line 920
    invoke-direct {p0, p1, v0}, Lorg/ebookdroid/core/DecodeServiceBase$Task;-><init>(Lorg/ebookdroid/core/DecodeServiceBase;I)V

    .line 921
    iput-object p2, p0, Lorg/ebookdroid/core/DecodeServiceBase$AddAnnotationTask;->points:Ljava/util/Map;

    .line 922
    iput p4, p0, Lorg/ebookdroid/core/DecodeServiceBase$AddAnnotationTask;->width:F

    .line 923
    iput p5, p0, Lorg/ebookdroid/core/DecodeServiceBase$AddAnnotationTask;->alpha:F

    .line 924
    iput-object p6, p0, Lorg/ebookdroid/core/DecodeServiceBase$AddAnnotationTask;->onResult:Lcom/foobnix/android/utils/ResultResponse;

    .line 925
    iput p3, p0, Lorg/ebookdroid/core/DecodeServiceBase$AddAnnotationTask;->color:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 931
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase$AddAnnotationTask;->points:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    .line 932
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 933
    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$AddAnnotationTask;->points:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-nez v1, :cond_0

    goto :goto_0

    .line 937
    :cond_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v4, 0x2

    new-array v4, v4, [I

    const/4 v5, 0x1

    aput v2, v4, v5

    const/4 v2, 0x0

    aput v5, v4, v2

    const-class v5, Landroid/graphics/PointF;

    invoke-static {v5, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, [[Landroid/graphics/PointF;

    .line 938
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    new-array v4, v4, [Landroid/graphics/PointF;

    invoke-interface {v1, v4}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/graphics/PointF;

    aput-object v1, v5, v2

    .line 940
    iget-object v2, p0, Lorg/ebookdroid/core/DecodeServiceBase$AddAnnotationTask;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$AddAnnotationTask;->color:I

    invoke-static {v1}, Lcom/foobnix/sys/Colors;->toMupdfColor(I)[F

    move-result-object v4

    iget v6, p0, Lorg/ebookdroid/core/DecodeServiceBase$AddAnnotationTask;->width:F

    iget v7, p0, Lorg/ebookdroid/core/DecodeServiceBase$AddAnnotationTask;->alpha:F

    invoke-virtual/range {v2 .. v7}, Lorg/ebookdroid/core/DecodeServiceBase;->updateAnnotation(I[F[[Landroid/graphics/PointF;FF)V

    .line 941
    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$AddAnnotationTask;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    invoke-static {v1}, Lorg/ebookdroid/core/DecodeServiceBase;->-$$Nest$fgetpages(Lorg/ebookdroid/core/DecodeServiceBase;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 943
    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$AddAnnotationTask;->onResult:Lcom/foobnix/android/utils/ResultResponse;

    new-instance v2, Landroid/util/Pair;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v5, p0, Lorg/ebookdroid/core/DecodeServiceBase$AddAnnotationTask;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    invoke-virtual {v5, v3}, Lorg/ebookdroid/core/DecodeServiceBase;->getPage(I)Lorg/ebookdroid/core/codec/CodecPage;

    move-result-object v3

    invoke-interface {v3}, Lorg/ebookdroid/core/codec/CodecPage;->getAnnotations()Ljava/util/List;

    move-result-object v3

    invoke-direct {v2, v4, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v1, v2}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-void
.end method
