.class public Lorg/ebookdroid/core/codec/Annotation;
.super Landroid/graphics/RectF;
.source "Annotation.java"


# instance fields
.field private index:I

.field private page:I

.field private pageHandler:J

.field public final text:Ljava/lang/String;

.field public final type:Lcom/foobnix/pdf/info/model/AnnotationType;


# direct methods
.method public constructor <init>(FFFFI[B)V
    .locals 0

    .line 17
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 p1, -0x1

    if-ne p5, p1, :cond_0

    .line 18
    sget-object p1, Lcom/foobnix/pdf/info/model/AnnotationType;->UNKNOWN:Lcom/foobnix/pdf/info/model/AnnotationType;

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/foobnix/pdf/info/model/AnnotationType;->values()[Lcom/foobnix/pdf/info/model/AnnotationType;

    move-result-object p1

    aget-object p1, p1, p5

    :goto_0
    iput-object p1, p0, Lorg/ebookdroid/core/codec/Annotation;->type:Lcom/foobnix/pdf/info/model/AnnotationType;

    .line 19
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, p6}, Ljava/lang/String;-><init>([B)V

    iput-object p1, p0, Lorg/ebookdroid/core/codec/Annotation;->text:Ljava/lang/String;

    .line 20
    const-string p2, "Annotation-TEXT"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(II)V
    .locals 0

    .line 23
    invoke-direct {p0}, Landroid/graphics/RectF;-><init>()V

    .line 24
    iput p1, p0, Lorg/ebookdroid/core/codec/Annotation;->page:I

    .line 25
    iput p2, p0, Lorg/ebookdroid/core/codec/Annotation;->index:I

    .line 26
    sget-object p1, Lcom/foobnix/pdf/info/model/AnnotationType;->INK:Lcom/foobnix/pdf/info/model/AnnotationType;

    iput-object p1, p0, Lorg/ebookdroid/core/codec/Annotation;->type:Lcom/foobnix/pdf/info/model/AnnotationType;

    .line 27
    const-string p1, ""

    iput-object p1, p0, Lorg/ebookdroid/core/codec/Annotation;->text:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 2

    .line 32
    iget v0, p0, Lorg/ebookdroid/core/codec/Annotation;->index:I

    check-cast p1, Lorg/ebookdroid/core/codec/Annotation;

    iget v1, p1, Lorg/ebookdroid/core/codec/Annotation;->index:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lorg/ebookdroid/core/codec/Annotation;->page:I

    iget p1, p1, Lorg/ebookdroid/core/codec/Annotation;->page:I

    if-ne v0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getIndex()I
    .locals 1

    .line 36
    iget v0, p0, Lorg/ebookdroid/core/codec/Annotation;->index:I

    return v0
.end method

.method public getPage()I
    .locals 1

    .line 44
    iget v0, p0, Lorg/ebookdroid/core/codec/Annotation;->page:I

    return v0
.end method

.method public getPageHandler()J
    .locals 2

    .line 52
    iget-wide v0, p0, Lorg/ebookdroid/core/codec/Annotation;->pageHandler:J

    return-wide v0
.end method

.method public setIndex(I)V
    .locals 0

    .line 40
    iput p1, p0, Lorg/ebookdroid/core/codec/Annotation;->index:I

    return-void
.end method

.method public setPage(I)V
    .locals 0

    .line 48
    iput p1, p0, Lorg/ebookdroid/core/codec/Annotation;->page:I

    return-void
.end method

.method public setPageHandler(J)V
    .locals 0

    .line 56
    iput-wide p1, p0, Lorg/ebookdroid/core/codec/Annotation;->pageHandler:J

    return-void
.end method
