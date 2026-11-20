.class public Lcom/foobnix/pdf/info/view/ProgressDraw;
.super Landroid/view/View;
.source "ProgressDraw.java"


# static fields
.field private static final ALPHA:I = 0xf5


# instance fields
.field color:I

.field color1:I

.field dividers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;",
            ">;"
        }
    .end annotation
.end field

.field pageCount:I

.field paint:Landroid/graphics/Paint;

.field progress:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 45
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 26
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/foobnix/pdf/info/view/ProgressDraw;->paint:Landroid/graphics/Paint;

    const/16 p2, -0x100

    .line 29
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 30
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/ProgressDraw;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 31
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/ProgressDraw;->paint:Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-static {p2}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 32
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/ProgressDraw;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 33
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/ProgressDraw;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setDither(Z)V

    .line 37
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/foobnix/pdf/info/view/ProgressDraw;->dividers:Ljava/util/List;

    const/high16 p1, -0x1000000

    .line 40
    iput p1, p0, Lcom/foobnix/pdf/info/view/ProgressDraw;->color:I

    .line 41
    iput p1, p0, Lcom/foobnix/pdf/info/view/ProgressDraw;->color1:I

    .line 46
    invoke-virtual {p0, p2}, Lcom/foobnix/pdf/info/view/ProgressDraw;->setClickable(Z)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 22

    move-object/from16 v1, p0

    .line 80
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 82
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    const/4 v2, 0x0

    .line 84
    :try_start_0
    iget-object v0, v1, Lcom/foobnix/pdf/info/view/ProgressDraw;->paint:Landroid/graphics/Paint;

    iget v3, v1, Lcom/foobnix/pdf/info/view/ProgressDraw;->color:I

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 87
    invoke-virtual {v1}, Lcom/foobnix/pdf/info/view/ProgressDraw;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v3, v1, Lcom/foobnix/pdf/info/view/ProgressDraw;->pageCount:I

    int-to-float v3, v3

    div-float/2addr v0, v3

    .line 88
    invoke-virtual {v1}, Lcom/foobnix/pdf/info/view/ProgressDraw;->getHeight()I

    move-result v3

    .line 92
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget-boolean v4, v4, Lcom/foobnix/model/AppState;->isShowChaptersOnProgress:Z

    const/4 v5, 0x1

    if-eqz v4, :cond_4

    iget-object v4, v1, Lcom/foobnix/pdf/info/view/ProgressDraw;->dividers:Ljava/util/List;

    if-eqz v4, :cond_4

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4

    .line 93
    iget-object v4, v1, Lcom/foobnix/pdf/info/view/ProgressDraw;->dividers:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    iget v4, v4, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->level:I

    .line 94
    iget-object v6, v1, Lcom/foobnix/pdf/info/view/ProgressDraw;->dividers:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v7, -0x1

    move v8, v2

    :cond_0
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    .line 95
    iget v10, v9, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->targetPage:I

    sub-int/2addr v10, v5

    if-ltz v10, :cond_0

    .line 96
    iget v11, v9, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->level:I

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v12

    iget-boolean v12, v12, Lcom/foobnix/model/AppState;->isShowSubChaptersOnProgress:Z

    if-eqz v12, :cond_1

    const/4 v12, 0x3

    goto :goto_1

    :cond_1
    move v12, v5

    :goto_1
    add-int/2addr v12, v4

    if-ge v11, v12, :cond_0

    invoke-virtual {v9}, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->getTitleRaw()Ljava/lang/String;

    move-result-object v9

    const-string v11, "[!]"

    .line 97
    invoke-virtual {v9, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_2

    goto :goto_0

    .line 101
    :cond_2
    iget v9, v1, Lcom/foobnix/pdf/info/view/ProgressDraw;->progress:I

    if-gt v10, v9, :cond_3

    move v8, v10

    goto :goto_0

    :cond_3
    int-to-float v9, v10

    mul-float/2addr v9, v0

    float-to-int v9, v9

    if-eq v9, v7, :cond_0

    int-to-float v11, v9

    int-to-float v14, v3

    .line 106
    iget-object v15, v1, Lcom/foobnix/pdf/info/view/ProgressDraw;->paint:Landroid/graphics/Paint;

    const/4 v12, 0x0

    move v13, v11

    move-object/from16 v10, p1

    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 107
    const-string v7, "Skip-line"

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v7, v10}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    move v7, v9

    goto :goto_0

    :cond_4
    move v8, v2

    .line 114
    :cond_5
    iget v4, v1, Lcom/foobnix/pdf/info/view/ProgressDraw;->progress:I

    int-to-float v4, v4

    mul-float/2addr v4, v0

    if-eqz v8, :cond_6

    int-to-float v6, v8

    mul-float/2addr v6, v0

    .line 119
    invoke-static {v5}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v0

    int-to-float v0, v0

    sub-float v19, v6, v0

    int-to-float v0, v3

    iget-object v3, v1, Lcom/foobnix/pdf/info/view/ProgressDraw;->paint:Landroid/graphics/Paint;

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v16, p1

    move/from16 v20, v0

    move-object/from16 v21, v3

    invoke-virtual/range {v16 .. v21}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 120
    iget-object v0, v1, Lcom/foobnix/pdf/info/view/ProgressDraw;->paint:Landroid/graphics/Paint;

    const/16 v18, 0x0

    move-object/from16 v16, p1

    move-object/from16 v21, v0

    move/from16 v19, v4

    move/from16 v17, v6

    invoke-virtual/range {v16 .. v21}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_2

    :cond_6
    move/from16 v19, v4

    int-to-float v0, v3

    .line 122
    iget-object v3, v1, Lcom/foobnix/pdf/info/view/ProgressDraw;->paint:Landroid/graphics/Paint;

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v16, p1

    move/from16 v20, v0

    move-object/from16 v21, v3

    invoke-virtual/range {v16 .. v21}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 126
    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 128
    :goto_2
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public updateColor(I)V
    .locals 2

    const/16 v0, 0xf5

    .line 71
    invoke-static {p1, v0}, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result v0

    iput v0, p0, Lcom/foobnix/pdf/info/view/ProgressDraw;->color:I

    const/16 v0, 0x28

    .line 72
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getForegroundColor()I

    move-result v1

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->alpha(II)I

    move-result v0

    iput v0, p0, Lcom/foobnix/pdf/info/view/ProgressDraw;->color1:I

    .line 74
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/ProgressDraw;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 75
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/view/ProgressDraw;->invalidate()V

    return-void
.end method

.method public updateDivs(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;",
            ">;)V"
        }
    .end annotation

    .line 50
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/ProgressDraw;->dividers:Ljava/util/List;

    if-eqz p1, :cond_1

    .line 51
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 55
    :cond_0
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/view/ProgressDraw;->invalidate()V

    :cond_1
    :goto_0
    return-void
.end method

.method public updatePageCount(I)V
    .locals 2

    .line 65
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "updatePageCount"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    add-int/lit8 p1, p1, -0x1

    .line 66
    iput p1, p0, Lcom/foobnix/pdf/info/view/ProgressDraw;->pageCount:I

    .line 67
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/view/ProgressDraw;->invalidate()V

    return-void
.end method

.method public updateProgress(I)V
    .locals 2

    .line 59
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "updateProgress"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 60
    iput p1, p0, Lcom/foobnix/pdf/info/view/ProgressDraw;->progress:I

    .line 61
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/view/ProgressDraw;->invalidate()V

    return-void
.end method
