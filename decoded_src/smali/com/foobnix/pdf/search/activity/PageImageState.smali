.class public Lcom/foobnix/pdf/search/activity/PageImageState;
.super Ljava/lang/Object;
.source "PageImageState.java"


# static fields
.field private static final M9:I = 0x9

.field public static volatile currentPage:I

.field private static final instance:Lcom/foobnix/pdf/search/activity/PageImageState;


# instance fields
.field public isAutoFit:Z

.field public isShowCuttingLine:Z

.field private matrix:Landroid/graphics/Matrix;

.field public needAutoFit:Z

.field public final pagesAnnotation:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/Annotation;",
            ">;>;"
        }
    .end annotation
.end field

.field public final pagesLinks:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/PageLink;",
            ">;>;"
        }
    .end annotation
.end field

.field public final pagesText:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "[[",
            "Lorg/ebookdroid/droids/mupdf/codec/TextWord;",
            ">;"
        }
    .end annotation
.end field

.field private selectedWords:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/util/List<",
            "Lorg/ebookdroid/droids/mupdf/codec/TextWord;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 19
    new-instance v0, Lcom/foobnix/pdf/search/activity/PageImageState;

    invoke-direct {v0}, Lcom/foobnix/pdf/search/activity/PageImageState;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/search/activity/PageImageState;->instance:Lcom/foobnix/pdf/search/activity/PageImageState;

    const/4 v0, 0x0

    .line 27
    sput v0, Lcom/foobnix/pdf/search/activity/PageImageState;->currentPage:I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImageState;->selectedWords:Landroid/util/SparseArray;

    .line 22
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImageState;->pagesText:Landroid/util/SparseArray;

    .line 23
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImageState;->pagesLinks:Landroid/util/SparseArray;

    .line 24
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImageState;->pagesAnnotation:Landroid/util/SparseArray;

    .line 25
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImageState;->matrix:Landroid/graphics/Matrix;

    const/4 v0, 0x1

    .line 29
    iput-boolean v0, p0, Lcom/foobnix/pdf/search/activity/PageImageState;->isAutoFit:Z

    const/4 v0, 0x0

    .line 30
    iput-boolean v0, p0, Lcom/foobnix/pdf/search/activity/PageImageState;->isShowCuttingLine:Z

    .line 32
    iput-boolean v0, p0, Lcom/foobnix/pdf/search/activity/PageImageState;->needAutoFit:Z

    return-void
.end method

.method public static fromMatrix(Landroid/graphics/Matrix;)Ljava/lang/String;
    .locals 4

    const/16 v0, 0x9

    .line 98
    new-array v1, v0, [F

    .line 99
    invoke-virtual {p0, v1}, Landroid/graphics/Matrix;->getValues([F)V

    .line 100
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 102
    aget v3, v1, v2

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const/16 v3, 0x8

    if-eq v2, v3, :cond_0

    .line 104
    const-string v3, ","

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 107
    :cond_1
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static fromString(Ljava/lang/String;)Landroid/graphics/Matrix;
    .locals 6

    .line 79
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 80
    invoke-static {p0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_0
    const/4 v1, 0x0

    const/16 v2, 0x9

    .line 85
    :try_start_0
    new-array v3, v2, [F

    .line 86
    const-string v4, ","

    invoke-virtual {p0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    move v4, v1

    :goto_0
    if-ge v4, v2, :cond_1

    .line 88
    aget-object v5, p0, v4

    invoke-static {v5}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    aput v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 90
    :cond_1
    invoke-virtual {v0, v3}, Landroid/graphics/Matrix;->setValues([F)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    .line 92
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-object v0
.end method

.method public static get()Lcom/foobnix/pdf/search/activity/PageImageState;
    .locals 1

    .line 35
    sget-object v0, Lcom/foobnix/pdf/search/activity/PageImageState;->instance:Lcom/foobnix/pdf/search/activity/PageImageState;

    return-object v0
.end method


# virtual methods
.method public addWord(ILorg/ebookdroid/droids/mupdf/codec/TextWord;)V
    .locals 2

    .line 53
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImageState;->selectedWords:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_0

    .line 55
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 56
    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/PageImageState;->selectedWords:Landroid/util/SparseArray;

    invoke-virtual {v1, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 58
    :cond_0
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public cleanSelectedWords()V
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImageState;->selectedWords:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    return-void
.end method

.method public clearResouces()V
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImageState;->selectedWords:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 40
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImageState;->pagesText:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 41
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImageState;->pagesLinks:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    return-void
.end method

.method public getMatrix()Landroid/graphics/Matrix;
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImageState;->matrix:Landroid/graphics/Matrix;

    return-object v0
.end method

.method public getMatrixAsString()Ljava/lang/String;
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImageState;->matrix:Landroid/graphics/Matrix;

    invoke-static {v0}, Lcom/foobnix/pdf/search/activity/PageImageState;->fromMatrix(Landroid/graphics/Matrix;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSelectedWords(I)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lorg/ebookdroid/droids/mupdf/codec/TextWord;",
            ">;"
        }
    .end annotation

    .line 45
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImageState;->selectedWords:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public hasSelectedWords()Z
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImageState;->selectedWords:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public putWords(ILjava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lorg/ebookdroid/droids/mupdf/codec/TextWord;",
            ">;)V"
        }
    .end annotation

    .line 49
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImageState;->selectedWords:Landroid/util/SparseArray;

    invoke-virtual {v0, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method
