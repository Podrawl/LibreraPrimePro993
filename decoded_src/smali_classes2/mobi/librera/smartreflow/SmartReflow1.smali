.class public Lmobi/librera/smartreflow/SmartReflow1;
.super Ljava/lang/Object;
.source "SmartReflow1.java"

# interfaces
.implements Lmobi/librera/smartreflow/SmartReflowInterface;


# instance fields
.field img:Lmobi/librera/smartreflow/PlatformImage;

.field isTwoColumns:Z

.field lines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lmobi/librera/smartreflow/model/Rect;",
            ">;"
        }
    .end annotation
.end field

.field minLineHeight:I

.field minSpaceSize:I

.field words:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lmobi/librera/smartreflow/model/Word;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lmobi/librera/smartreflow/SmartReflow1;->lines:Ljava/util/List;

    .line 15
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lmobi/librera/smartreflow/SmartReflow1;->words:Ljava/util/List;

    const/4 v0, 0x5

    .line 17
    iput v0, p0, Lmobi/librera/smartreflow/SmartReflow1;->minLineHeight:I

    .line 18
    iput v0, p0, Lmobi/librera/smartreflow/SmartReflow1;->minSpaceSize:I

    const/4 v0, 0x1

    .line 19
    iput-boolean v0, p0, Lmobi/librera/smartreflow/SmartReflow1;->isTwoColumns:Z

    return-void
.end method


# virtual methods
.method public drawObjects(Lmobi/librera/smartreflow/PlatformImage;)V
    .locals 14

    .line 73
    iget-object v0, p0, Lmobi/librera/smartreflow/SmartReflow1;->img:Lmobi/librera/smartreflow/PlatformImage;

    invoke-interface {v0}, Lmobi/librera/smartreflow/PlatformImage;->getWidth()I

    move-result v0

    iget-object v1, p0, Lmobi/librera/smartreflow/SmartReflow1;->img:Lmobi/librera/smartreflow/PlatformImage;

    invoke-interface {v1}, Lmobi/librera/smartreflow/PlatformImage;->getHeight()I

    move-result v1

    invoke-interface {p1, v0, v1}, Lmobi/librera/smartreflow/PlatformImage;->create(II)V

    .line 74
    iget-object v2, p0, Lmobi/librera/smartreflow/SmartReflow1;->img:Lmobi/librera/smartreflow/PlatformImage;

    invoke-interface {v2}, Lmobi/librera/smartreflow/PlatformImage;->getWidth()I

    move-result v6

    iget-object v0, p0, Lmobi/librera/smartreflow/SmartReflow1;->img:Lmobi/librera/smartreflow/PlatformImage;

    invoke-interface {v0}, Lmobi/librera/smartreflow/PlatformImage;->getHeight()I

    move-result v7

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v3, p1

    invoke-static/range {v2 .. v7}, Lmobi/librera/smartreflow/ImageUtils;->copyRect(Lmobi/librera/smartreflow/PlatformImage;Lmobi/librera/smartreflow/PlatformImage;IIII)V

    move-object v8, v3

    .line 75
    iget-object p1, p0, Lmobi/librera/smartreflow/SmartReflow1;->lines:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmobi/librera/smartreflow/model/Rect;

    .line 76
    iget v9, v0, Lmobi/librera/smartreflow/model/Rect;->x1:I

    iget v10, v0, Lmobi/librera/smartreflow/model/Rect;->y1:I

    iget v11, v0, Lmobi/librera/smartreflow/model/Rect;->x2:I

    iget v12, v0, Lmobi/librera/smartreflow/model/Rect;->y2:I

    sget-object v13, Lmobi/librera/smartreflow/PlatformImage;->YELLOW:[I

    invoke-static/range {v8 .. v13}, Lmobi/librera/smartreflow/ImageUtils;->drawRect(Lmobi/librera/smartreflow/PlatformImage;IIII[I)V

    goto :goto_0

    .line 78
    :cond_0
    iget-object p1, p0, Lmobi/librera/smartreflow/SmartReflow1;->words:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmobi/librera/smartreflow/model/Rect;

    .line 79
    iget v9, v0, Lmobi/librera/smartreflow/model/Rect;->x1:I

    iget v10, v0, Lmobi/librera/smartreflow/model/Rect;->y1:I

    iget v11, v0, Lmobi/librera/smartreflow/model/Rect;->x2:I

    iget v12, v0, Lmobi/librera/smartreflow/model/Rect;->y2:I

    sget-object v13, Lmobi/librera/smartreflow/PlatformImage;->BLUE:[I

    invoke-static/range {v8 .. v13}, Lmobi/librera/smartreflow/ImageUtils;->drawRect(Lmobi/librera/smartreflow/PlatformImage;IIII[I)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method public getStatistics()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x1

    .line 140
    new-array v0, v0, [Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Lines: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lmobi/librera/smartreflow/SmartReflow1;->lines:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public process(Lmobi/librera/smartreflow/PlatformImage;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 23
    iput-object p1, p0, Lmobi/librera/smartreflow/SmartReflow1;->img:Lmobi/librera/smartreflow/PlatformImage;

    .line 25
    iget-object v0, p0, Lmobi/librera/smartreflow/SmartReflow1;->lines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 26
    iget-object v0, p0, Lmobi/librera/smartreflow/SmartReflow1;->words:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 29
    invoke-interface {p1}, Lmobi/librera/smartreflow/PlatformImage;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    .line 30
    iget v1, p0, Lmobi/librera/smartreflow/SmartReflow1;->minSpaceSize:I

    neg-int v1, v1

    :goto_0
    iget v2, p0, Lmobi/librera/smartreflow/SmartReflow1;->minSpaceSize:I

    const/4 v3, 0x0

    if-ge v1, v2, :cond_3

    move v2, v3

    .line 31
    :goto_1
    invoke-interface {p1}, Lmobi/librera/smartreflow/PlatformImage;->getHeight()I

    move-result v4

    if-ge v2, v4, :cond_1

    add-int v4, v0, v1

    .line 32
    invoke-interface {p1, v4, v2}, Lmobi/librera/smartreflow/PlatformImage;->isBlackPixel(II)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 33
    iput-boolean v3, p0, Lmobi/librera/smartreflow/SmartReflow1;->isTwoColumns:Z

    goto :goto_2

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 37
    :cond_1
    :goto_2
    iget-boolean v2, p0, Lmobi/librera/smartreflow/SmartReflow1;->isTwoColumns:Z

    if-eqz v2, :cond_2

    goto :goto_3

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 41
    :cond_3
    :goto_3
    iget-boolean v0, p0, Lmobi/librera/smartreflow/SmartReflow1;->isTwoColumns:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    .line 42
    iget-object v0, p0, Lmobi/librera/smartreflow/SmartReflow1;->lines:Ljava/util/List;

    new-instance v2, Lmobi/librera/smartreflow/model/Rect;

    invoke-interface {p1}, Lmobi/librera/smartreflow/PlatformImage;->getWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    invoke-interface {p1}, Lmobi/librera/smartreflow/PlatformImage;->getHeight()I

    move-result v5

    sub-int/2addr v5, v1

    invoke-direct {v2, v3, v3, v4, v5}, Lmobi/librera/smartreflow/model/Rect;-><init>(IIII)V

    iget v4, p0, Lmobi/librera/smartreflow/SmartReflow1;->minLineHeight:I

    invoke-static {p1, v2, v4}, Lmobi/librera/smartreflow/ImageUtils;->splitHorizontal(Lmobi/librera/smartreflow/PlatformImage;Lmobi/librera/smartreflow/model/Rect;I)Ljava/util/List;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 43
    iget-object v0, p0, Lmobi/librera/smartreflow/SmartReflow1;->lines:Ljava/util/List;

    new-instance v2, Lmobi/librera/smartreflow/model/Rect;

    invoke-interface {p1}, Lmobi/librera/smartreflow/PlatformImage;->getWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    invoke-interface {p1}, Lmobi/librera/smartreflow/PlatformImage;->getWidth()I

    move-result v5

    sub-int/2addr v5, v1

    invoke-interface {p1}, Lmobi/librera/smartreflow/PlatformImage;->getHeight()I

    move-result v6

    sub-int/2addr v6, v1

    invoke-direct {v2, v4, v3, v5, v6}, Lmobi/librera/smartreflow/model/Rect;-><init>(IIII)V

    iget v4, p0, Lmobi/librera/smartreflow/SmartReflow1;->minLineHeight:I

    invoke-static {p1, v2, v4}, Lmobi/librera/smartreflow/ImageUtils;->splitHorizontal(Lmobi/librera/smartreflow/PlatformImage;Lmobi/librera/smartreflow/model/Rect;I)Ljava/util/List;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_4

    .line 45
    :cond_4
    iget-object v0, p0, Lmobi/librera/smartreflow/SmartReflow1;->lines:Ljava/util/List;

    new-instance v2, Lmobi/librera/smartreflow/model/Rect;

    invoke-interface {p1}, Lmobi/librera/smartreflow/PlatformImage;->getWidth()I

    move-result v4

    sub-int/2addr v4, v1

    invoke-interface {p1}, Lmobi/librera/smartreflow/PlatformImage;->getHeight()I

    move-result v5

    sub-int/2addr v5, v1

    invoke-direct {v2, v3, v3, v4, v5}, Lmobi/librera/smartreflow/model/Rect;-><init>(IIII)V

    iget v4, p0, Lmobi/librera/smartreflow/SmartReflow1;->minLineHeight:I

    invoke-static {p1, v2, v4}, Lmobi/librera/smartreflow/ImageUtils;->splitHorizontal(Lmobi/librera/smartreflow/PlatformImage;Lmobi/librera/smartreflow/model/Rect;I)Ljava/util/List;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 50
    :goto_4
    iget-object v0, p0, Lmobi/librera/smartreflow/SmartReflow1;->lines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmobi/librera/smartreflow/model/Rect;

    .line 51
    invoke-static {p1, v2}, Lmobi/librera/smartreflow/ImageUtils;->removeWhiteBegin(Lmobi/librera/smartreflow/PlatformImage;Lmobi/librera/smartreflow/model/Rect;)V

    .line 52
    invoke-static {p1, v2}, Lmobi/librera/smartreflow/ImageUtils;->removeWhiteEnd(Lmobi/librera/smartreflow/PlatformImage;Lmobi/librera/smartreflow/model/Rect;)V

    goto :goto_5

    .line 55
    :cond_5
    iget-object v0, p0, Lmobi/librera/smartreflow/SmartReflow1;->lines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmobi/librera/smartreflow/model/Rect;

    .line 56
    iget v4, p0, Lmobi/librera/smartreflow/SmartReflow1;->minSpaceSize:I

    invoke-static {p1, v2, v4}, Lmobi/librera/smartreflow/ImageUtils;->splitVertical(Lmobi/librera/smartreflow/PlatformImage;Lmobi/librera/smartreflow/model/Rect;I)Ljava/util/List;

    move-result-object v2

    .line 57
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_6

    .line 58
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lmobi/librera/smartreflow/model/Word;

    .line 60
    iput-boolean v1, v4, Lmobi/librera/smartreflow/model/Word;->isFirstWord:Z

    .line 62
    :cond_6
    iget-object v4, p0, Lmobi/librera/smartreflow/SmartReflow1;->words:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_6

    .line 65
    :cond_7
    iget-object v0, p0, Lmobi/librera/smartreflow/SmartReflow1;->words:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmobi/librera/smartreflow/model/Rect;

    .line 66
    invoke-static {p1, v1}, Lmobi/librera/smartreflow/ImageUtils;->removeWhiteBegin(Lmobi/librera/smartreflow/PlatformImage;Lmobi/librera/smartreflow/model/Rect;)V

    .line 67
    invoke-static {p1, v1}, Lmobi/librera/smartreflow/ImageUtils;->removeWhiteEnd(Lmobi/librera/smartreflow/PlatformImage;Lmobi/librera/smartreflow/model/Rect;)V

    goto :goto_7

    :cond_8
    return-void
.end method

.method public reflow(Lmobi/librera/smartreflow/PlatformImage;)V
    .locals 8

    .line 93
    sget-object v0, Lmobi/librera/smartreflow/PlatformImage;->WHITE:[I

    invoke-static {p1, v0}, Lmobi/librera/smartreflow/ImageUtils;->setBackgroundColor(Lmobi/librera/smartreflow/PlatformImage;[I)V

    .line 96
    iget-object v0, p0, Lmobi/librera/smartreflow/SmartReflow1;->words:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmobi/librera/smartreflow/model/Word;

    .line 106
    iget-object v1, p0, Lmobi/librera/smartreflow/SmartReflow1;->words:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/16 v2, 0xa

    move v3, v2

    move v4, v3

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lmobi/librera/smartreflow/model/Word;

    .line 108
    iget-boolean v6, v5, Lmobi/librera/smartreflow/model/Word;->isFirstWord:Z

    if-eqz v6, :cond_0

    .line 109
    iget v6, v5, Lmobi/librera/smartreflow/model/Word;->y1:I

    iget v7, v0, Lmobi/librera/smartreflow/model/Word;->y2:I

    sub-int/2addr v6, v7

    .line 111
    invoke-virtual {v0}, Lmobi/librera/smartreflow/model/Word;->height()I

    move-result v7

    if-le v6, v7, :cond_0

    .line 112
    invoke-virtual {v0}, Lmobi/librera/smartreflow/model/Word;->height()I

    move-result v4

    add-int/2addr v6, v4

    add-int/2addr v3, v6

    move v4, v2

    .line 118
    :cond_0
    invoke-virtual {v5}, Lmobi/librera/smartreflow/model/Word;->height()I

    move-result v6

    invoke-virtual {v0}, Lmobi/librera/smartreflow/model/Word;->height()I

    move-result v7

    sub-int/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    invoke-virtual {v0}, Lmobi/librera/smartreflow/model/Word;->height()I

    move-result v7

    div-int/lit8 v7, v7, 0x2

    if-le v6, v7, :cond_1

    .line 120
    invoke-virtual {v0}, Lmobi/librera/smartreflow/model/Word;->height()I

    move-result v4

    add-int/2addr v3, v4

    move v4, v2

    .line 123
    :cond_1
    invoke-virtual {v5}, Lmobi/librera/smartreflow/model/Word;->width()I

    move-result v6

    add-int/2addr v6, v4

    add-int/2addr v6, v2

    invoke-interface {p1}, Lmobi/librera/smartreflow/PlatformImage;->getWidth()I

    move-result v7

    if-le v6, v7, :cond_2

    .line 125
    invoke-virtual {v0}, Lmobi/librera/smartreflow/model/Word;->height()I

    move-result v0

    add-int/lit8 v0, v0, 0x5

    add-int/2addr v3, v0

    move v4, v2

    .line 127
    :cond_2
    invoke-virtual {v5}, Lmobi/librera/smartreflow/model/Word;->height()I

    move-result v0

    add-int/2addr v0, v3

    add-int/2addr v0, v2

    invoke-interface {p1}, Lmobi/librera/smartreflow/PlatformImage;->getHeight()I

    move-result v6

    if-le v0, v6, :cond_3

    goto :goto_1

    .line 131
    :cond_3
    iget-object v0, p0, Lmobi/librera/smartreflow/SmartReflow1;->img:Lmobi/librera/smartreflow/PlatformImage;

    invoke-static {v5, v4, v3, v0, p1}, Lmobi/librera/smartreflow/ImageUtils;->drawWord(Lmobi/librera/smartreflow/model/Rect;IILmobi/librera/smartreflow/PlatformImage;Lmobi/librera/smartreflow/PlatformImage;)V

    .line 132
    invoke-virtual {v5}, Lmobi/librera/smartreflow/model/Word;->width()I

    move-result v0

    add-int/2addr v4, v0

    add-int/2addr v4, v2

    move-object v0, v5

    goto :goto_0

    :cond_4
    :goto_1
    return-void
.end method
