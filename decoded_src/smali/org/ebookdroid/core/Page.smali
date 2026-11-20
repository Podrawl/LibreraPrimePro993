.class public Lorg/ebookdroid/core/Page;
.super Ljava/lang/Object;
.source "Page.java"


# instance fields
.field public annotations:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/Annotation;",
            ">;"
        }
    .end annotation
.end field

.field aspectRatio:I

.field final base:Lorg/ebookdroid/ui/viewer/IActivityController;

.field bounds:Landroid/graphics/RectF;

.field public final cpi:Lorg/ebookdroid/core/codec/CodecPageInfo;

.field public final index:Lorg/ebookdroid/core/PageIndex;

.field public isLastPage:Z

.field links:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/PageLink;",
            ">;"
        }
    .end annotation
.end field

.field public final nodes:Lorg/ebookdroid/core/PageTree;

.field recycled:Z

.field public selectedText:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/ebookdroid/droids/mupdf/codec/TextWord;",
            ">;"
        }
    .end annotation
.end field

.field public selectionAnnotion:Landroid/graphics/RectF;

.field storedZoom:F

.field texts:[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

.field public final type:Lorg/ebookdroid/common/settings/types/PageType;

.field zoomedBounds:Landroid/graphics/RectF;


# direct methods
.method public constructor <init>(Lorg/ebookdroid/ui/viewer/IActivityController;Lorg/ebookdroid/core/PageIndex;Lorg/ebookdroid/common/settings/types/PageType;Lorg/ebookdroid/core/codec/CodecPageInfo;)V
    .locals 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/ebookdroid/core/Page;->selectedText:Ljava/util/List;

    const/4 v0, 0x0

    .line 46
    iput-boolean v0, p0, Lorg/ebookdroid/core/Page;->isLastPage:Z

    .line 50
    iput-object p1, p0, Lorg/ebookdroid/core/Page;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    .line 51
    iput-object p2, p0, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    .line 52
    iput-object p4, p0, Lorg/ebookdroid/core/Page;->cpi:Lorg/ebookdroid/core/codec/CodecPageInfo;

    if-eqz p3, :cond_0

    goto :goto_0

    .line 53
    :cond_0
    sget-object p3, Lorg/ebookdroid/common/settings/types/PageType;->FULL_PAGE:Lorg/ebookdroid/common/settings/types/PageType;

    :goto_0
    iput-object p3, p0, Lorg/ebookdroid/core/Page;->type:Lorg/ebookdroid/common/settings/types/PageType;

    .line 54
    new-instance p1, Landroid/graphics/RectF;

    iget p2, p4, Lorg/ebookdroid/core/codec/CodecPageInfo;->width:I

    int-to-float p2, p2

    invoke-virtual {p3}, Lorg/ebookdroid/common/settings/types/PageType;->getWidthScale()F

    move-result p3

    div-float/2addr p2, p3

    iget p3, p4, Lorg/ebookdroid/core/codec/CodecPageInfo;->height:I

    int-to-float p3, p3

    const/4 v0, 0x0

    invoke-direct {p1, v0, v0, p2, p3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object p1, p0, Lorg/ebookdroid/core/Page;->bounds:Landroid/graphics/RectF;

    .line 56
    invoke-virtual {p0, p4}, Lorg/ebookdroid/core/Page;->setAspectRatio(Lorg/ebookdroid/core/codec/CodecPageInfo;)Z

    .line 58
    new-instance p1, Lorg/ebookdroid/core/PageTree;

    invoke-direct {p1, p0}, Lorg/ebookdroid/core/PageTree;-><init>(Lorg/ebookdroid/core/Page;)V

    iput-object p1, p0, Lorg/ebookdroid/core/Page;->nodes:Lorg/ebookdroid/core/PageTree;

    return-void
.end method

.method public static findText(Ljava/lang/String;[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;)Ljava/util/List;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[[",
            "Lorg/ebookdroid/droids/mupdf/codec/TextWord;",
            ")",
            "Ljava/util/List<",
            "Lorg/ebookdroid/droids/mupdf/codec/TextWord;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p1

    .line 66
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-nez v0, :cond_0

    goto/16 :goto_6

    .line 70
    :cond_0
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    move-object/from16 v3, p0

    invoke-virtual {v3, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 72
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 78
    array-length v4, v0

    const-string v6, ""

    move-object v10, v6

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    :goto_0
    if-ge v8, v4, :cond_9

    aget-object v12, v0, v8

    .line 79
    invoke-interface {v3}, Ljava/util/List;->clear()V

    .line 81
    array-length v13, v12

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_1
    if-ge v14, v13, :cond_8

    aget-object v5, v12, v14

    .line 82
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v7

    iget-boolean v7, v7, Lcom/foobnix/model/AppState;->selectingByLetters:Z

    if-eqz v7, :cond_3

    .line 83
    invoke-virtual {v2, v15}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v7

    .line 84
    iget-object v0, v5, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    move/from16 v16, v4

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    add-int/lit8 v15, v15, 0x1

    .line 86
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 89
    :cond_1
    invoke-interface {v3}, Ljava/util/List;->clear()V

    const/4 v15, 0x0

    .line 92
    :goto_2
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    if-ne v15, v0, :cond_7

    .line 94
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    .line 95
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_2
    const/4 v15, 0x0

    goto/16 :goto_5

    :cond_3
    move/from16 v16, v4

    .line 98
    iget-object v0, v5, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 99
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 100
    :cond_4
    iget-object v0, v5, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v4, 0x3

    if-lt v0, v4, :cond_5

    iget-object v0, v5, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    const-string v4, "-"

    invoke-virtual {v0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 103
    iget-object v0, v5, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-virtual {v0, v4, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x1

    move-object v10, v0

    move v9, v4

    move-object v11, v5

    goto :goto_5

    :cond_5
    if-eqz v9, :cond_6

    .line 104
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v4, v5, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 105
    invoke-interface {v1, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 106
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v10, v6

    :goto_4
    const/4 v9, 0x0

    const/4 v11, 0x0

    goto :goto_5

    :cond_6
    if-eqz v9, :cond_7

    .line 110
    iget-object v0, v5, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_4

    :cond_7
    :goto_5
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v0, p1

    move/from16 v4, v16

    goto/16 :goto_1

    :cond_8
    move/from16 v16, v4

    add-int/lit8 v8, v8, 0x1

    move-object/from16 v0, p1

    goto/16 :goto_0

    :cond_9
    :goto_6
    return-object v1
.end method

.method public static getTargetRect(Lorg/ebookdroid/common/settings/types/PageType;Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;
    .locals 3

    .line 197
    invoke-static {}, Lorg/emdev/utils/MatrixUtils;->get()Landroid/graphics/Matrix;

    move-result-object v0

    .line 199
    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v1

    invoke-virtual {p0}, Lorg/ebookdroid/common/settings/types/PageType;->getWidthScale()F

    move-result v2

    mul-float/2addr v1, v2

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 200
    iget v1, p1, Landroid/graphics/RectF;->left:F

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v2

    invoke-virtual {p0}, Lorg/ebookdroid/common/settings/types/PageType;->getLeftPos()F

    move-result p0

    mul-float/2addr v2, p0

    sub-float/2addr v1, v2

    iget p0, p1, Landroid/graphics/RectF;->top:F

    invoke-virtual {v0, v1, p0}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 202
    new-instance p0, Landroid/graphics/RectF;

    invoke-direct {p0}, Landroid/graphics/RectF;-><init>()V

    .line 203
    invoke-virtual {v0, p0, p2}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    .line 205
    invoke-static {p0}, Lorg/emdev/utils/MathUtils;->floor(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    return-object p0
.end method

.method private setAspectRatio(F)Z
    .locals 2

    const/high16 v0, 0x43000000    # 128.0f

    mul-float/2addr p1, v0

    float-to-double v0, p1

    .line 134
    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int p1, v0

    .line 135
    iget v0, p0, Lorg/ebookdroid/core/Page;->aspectRatio:I

    if-eq v0, p1, :cond_0

    .line 136
    iput p1, p0, Lorg/ebookdroid/core/Page;->aspectRatio:I

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public findText(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lorg/ebookdroid/droids/mupdf/codec/TextWord;",
            ">;"
        }
    .end annotation

    .line 62
    iget-object v0, p0, Lorg/ebookdroid/core/Page;->texts:[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    invoke-static {p1, v0}, Lorg/ebookdroid/core/Page;->findText(Ljava/lang/String;[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public getAspectRatio()F
    .locals 2

    .line 130
    iget v0, p0, Lorg/ebookdroid/core/Page;->aspectRatio:I

    int-to-float v0, v0

    const/high16 v1, 0x43000000    # 128.0f

    div-float/2addr v0, v1

    return v0
.end method

.method public getBounds()Landroid/graphics/RectF;
    .locals 1

    .line 120
    iget-object v0, p0, Lorg/ebookdroid/core/Page;->bounds:Landroid/graphics/RectF;

    return-object v0
.end method

.method public getBounds(F)Landroid/graphics/RectF;
    .locals 1

    .line 173
    iget-object v0, p0, Lorg/ebookdroid/core/Page;->bounds:Landroid/graphics/RectF;

    invoke-static {v0, p1}, Lorg/emdev/utils/MathUtils;->zoom(Landroid/graphics/RectF;F)Landroid/graphics/RectF;

    move-result-object p1

    return-object p1
.end method

.method public getLinkSourceRect(Landroid/graphics/RectF;Lorg/ebookdroid/core/codec/PageLink;)Landroid/graphics/RectF;
    .locals 1

    if-eqz p2, :cond_1

    .line 211
    iget-object v0, p2, Lorg/ebookdroid/core/codec/PageLink;->sourceRect:Landroid/graphics/RectF;

    if-nez v0, :cond_0

    goto :goto_0

    .line 214
    :cond_0
    new-instance v0, Landroid/graphics/RectF;

    iget-object p2, p2, Lorg/ebookdroid/core/codec/PageLink;->sourceRect:Landroid/graphics/RectF;

    invoke-direct {v0, p2}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    invoke-virtual {p0, p1, v0}, Lorg/ebookdroid/core/Page;->getPageRegion(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getPageRegion(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;
    .locals 6

    .line 218
    invoke-static {}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings()Lcom/foobnix/model/AppBook;

    move-result-object v0

    .line 219
    iget-object v1, p0, Lorg/ebookdroid/core/Page;->nodes:Lorg/ebookdroid/core/PageTree;

    iget-object v1, v1, Lorg/ebookdroid/core/PageTree;->root:Lorg/ebookdroid/core/PageTreeNode;

    iget-object v1, v1, Lorg/ebookdroid/core/PageTreeNode;->croppedBounds:Landroid/graphics/RectF;

    if-eqz v0, :cond_0

    .line 220
    iget-boolean v0, v0, Lcom/foobnix/model/AppBook;->cp:Z

    if-eqz v0, :cond_0

    if-eqz v1, :cond_0

    .line 221
    invoke-static {}, Lorg/emdev/utils/MatrixUtils;->get()Landroid/graphics/Matrix;

    move-result-object v0

    .line 222
    iget-object v2, p0, Lorg/ebookdroid/core/Page;->nodes:Lorg/ebookdroid/core/PageTree;

    iget-object v2, v2, Lorg/ebookdroid/core/PageTree;->root:Lorg/ebookdroid/core/PageTreeNode;

    iget-object v2, v2, Lorg/ebookdroid/core/PageTreeNode;->pageSliceBounds:Landroid/graphics/RectF;

    .line 223
    iget v3, v2, Landroid/graphics/RectF;->left:F

    iget v4, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v3, v4

    iget v4, v2, Landroid/graphics/RectF;->top:F

    iget v5, v1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v4, v5

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 224
    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v3

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v4

    div-float/2addr v3, v4

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    div-float/2addr v2, v1

    invoke-virtual {v0, v3, v2}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 225
    invoke-virtual {v0, p2}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 228
    :cond_0
    iget-object v0, p0, Lorg/ebookdroid/core/Page;->type:Lorg/ebookdroid/common/settings/types/PageType;

    sget-object v1, Lorg/ebookdroid/common/settings/types/PageType;->LEFT_PAGE:Lorg/ebookdroid/common/settings/types/PageType;

    const/4 v2, 0x0

    const/high16 v3, 0x3f000000    # 0.5f

    if-ne v0, v1, :cond_1

    iget v0, p2, Landroid/graphics/RectF;->left:F

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_1

    return-object v2

    .line 232
    :cond_1
    iget-object v0, p0, Lorg/ebookdroid/core/Page;->type:Lorg/ebookdroid/common/settings/types/PageType;

    sget-object v1, Lorg/ebookdroid/common/settings/types/PageType;->RIGHT_PAGE:Lorg/ebookdroid/common/settings/types/PageType;

    if-ne v0, v1, :cond_2

    iget v0, p2, Landroid/graphics/RectF;->right:F

    cmpg-float v0, v0, v3

    if-gez v0, :cond_2

    return-object v2

    .line 236
    :cond_2
    iget-object v0, p0, Lorg/ebookdroid/core/Page;->type:Lorg/ebookdroid/common/settings/types/PageType;

    invoke-static {v0, p1, p2}, Lorg/ebookdroid/core/Page;->getTargetRect(Lorg/ebookdroid/common/settings/types/PageType;Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p1

    return-object p1
.end method

.method public getTargetRectScale()F
    .locals 1

    .line 177
    iget-object v0, p0, Lorg/ebookdroid/core/Page;->type:Lorg/ebookdroid/common/settings/types/PageType;

    invoke-virtual {v0}, Lorg/ebookdroid/common/settings/types/PageType;->getWidthScale()F

    move-result v0

    return v0
.end method

.method public recycle(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/ebookdroid/common/bitmaps/Bitmaps;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 124
    iput-object v0, p0, Lorg/ebookdroid/core/Page;->texts:[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    const/4 v0, 0x1

    .line 125
    iput-boolean v0, p0, Lorg/ebookdroid/core/Page;->recycled:Z

    .line 126
    iget-object v1, p0, Lorg/ebookdroid/core/Page;->nodes:Lorg/ebookdroid/core/PageTree;

    invoke-virtual {v1, p1, v0}, Lorg/ebookdroid/core/PageTree;->recycleAll(Ljava/util/List;Z)Z

    return-void
.end method

.method public setAspectRatio(FF)Z
    .locals 0

    div-float/2addr p1, p2

    .line 150
    invoke-direct {p0, p1}, Lorg/ebookdroid/core/Page;->setAspectRatio(F)Z

    move-result p1

    return p1
.end method

.method public setAspectRatio(Lorg/ebookdroid/core/codec/CodecPageInfo;)Z
    .locals 2

    if-eqz p1, :cond_0

    .line 144
    iget v0, p1, Lorg/ebookdroid/core/codec/CodecPageInfo;->width:I

    int-to-float v0, v0

    iget-object v1, p0, Lorg/ebookdroid/core/Page;->type:Lorg/ebookdroid/common/settings/types/PageType;

    invoke-virtual {v1}, Lorg/ebookdroid/common/settings/types/PageType;->getWidthScale()F

    move-result v1

    div-float/2addr v0, v1

    iget p1, p1, Lorg/ebookdroid/core/codec/CodecPageInfo;->height:I

    int-to-float p1, p1

    invoke-virtual {p0, v0, p1}, Lorg/ebookdroid/core/Page;->setAspectRatio(FF)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public setBounds(FFFF)V
    .locals 1

    .line 160
    iget-object v0, p0, Lorg/ebookdroid/core/Page;->bounds:Landroid/graphics/RectF;

    if-nez v0, :cond_0

    .line 161
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, p1, p2, p3, p4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lorg/ebookdroid/core/Page;->bounds:Landroid/graphics/RectF;

    return-void

    .line 163
    :cond_0
    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method public setBounds(Landroid/graphics/RectF;)V
    .locals 1

    const/4 v0, 0x0

    .line 154
    iput v0, p0, Lorg/ebookdroid/core/Page;->storedZoom:F

    const/4 v0, 0x0

    .line 155
    iput-object v0, p0, Lorg/ebookdroid/core/Page;->zoomedBounds:Landroid/graphics/RectF;

    .line 156
    iput-object p1, p0, Lorg/ebookdroid/core/Page;->bounds:Landroid/graphics/RectF;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 182
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Page[index="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 185
    iget-object v1, p0, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 186
    const-string v1, ", bounds="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 187
    iget-object v1, p0, Lorg/ebookdroid/core/Page;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 188
    const-string v1, ", aspectRatio="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 189
    iget v1, p0, Lorg/ebookdroid/core/Page;->aspectRatio:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 190
    const-string v1, ", type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 191
    iget-object v1, p0, Lorg/ebookdroid/core/Page;->type:Lorg/ebookdroid/common/settings/types/PageType;

    invoke-virtual {v1}, Lorg/ebookdroid/common/settings/types/PageType;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 192
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 193
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
