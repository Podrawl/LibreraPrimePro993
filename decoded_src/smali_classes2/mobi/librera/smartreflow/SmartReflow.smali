.class public Lmobi/librera/smartreflow/SmartReflow;
.super Ljava/lang/Object;
.source "SmartReflow.java"

# interfaces
.implements Lmobi/librera/smartreflow/SmartReflowInterface;


# static fields
.field public static final MIN_LINE_HEIGHT:I = 0xa

.field public static final MIN_WORD_SIZE:I = 0x5

.field public static PADDING:I = 0xf


# instance fields
.field averageTop:F

.field averageTopCount:I

.field columns:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lmobi/librera/smartreflow/model/Column;",
            ">;"
        }
    .end annotation
.end field

.field image:Lmobi/librera/smartreflow/PlatformImage;

.field public isDrawChars:Z

.field public isDrawColums:Z

.field public isDrawLines:Z

.field isDrawResult:Z

.field public isDrawResultUsingWords:Z

.field public isDrawWords:Z

.field public isDrawWordsOffsetLeft:Z

.field lines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lmobi/librera/smartreflow/model/Line;",
            ">;"
        }
    .end annotation
.end field

.field words:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lmobi/librera/smartreflow/model/Word;",
            ">;"
        }
    .end annotation
.end field

.field wordsLong:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lmobi/librera/smartreflow/model/Word;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lmobi/librera/smartreflow/PlatformImage;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 22
    iput-boolean v0, p0, Lmobi/librera/smartreflow/SmartReflow;->isDrawResultUsingWords:Z

    const/4 v1, 0x0

    .line 23
    iput v1, p0, Lmobi/librera/smartreflow/SmartReflow;->averageTop:F

    const/4 v1, 0x0

    .line 24
    iput v1, p0, Lmobi/librera/smartreflow/SmartReflow;->averageTopCount:I

    .line 25
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lmobi/librera/smartreflow/SmartReflow;->columns:Ljava/util/List;

    .line 26
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lmobi/librera/smartreflow/SmartReflow;->lines:Ljava/util/List;

    .line 27
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lmobi/librera/smartreflow/SmartReflow;->words:Ljava/util/List;

    .line 28
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lmobi/librera/smartreflow/SmartReflow;->wordsLong:Ljava/util/List;

    .line 29
    iput-boolean v0, p0, Lmobi/librera/smartreflow/SmartReflow;->isDrawResult:Z

    .line 34
    iput-object p1, p0, Lmobi/librera/smartreflow/SmartReflow;->image:Lmobi/librera/smartreflow/PlatformImage;

    .line 35
    invoke-virtual {p0, p1}, Lmobi/librera/smartreflow/SmartReflow;->process(Lmobi/librera/smartreflow/PlatformImage;)V

    return-void
.end method


# virtual methods
.method public drawObjects(Lmobi/librera/smartreflow/PlatformImage;)V
    .locals 14

    .line 263
    iget-object v0, p0, Lmobi/librera/smartreflow/SmartReflow;->image:Lmobi/librera/smartreflow/PlatformImage;

    invoke-interface {v0}, Lmobi/librera/smartreflow/PlatformImage;->getWidth()I

    move-result v0

    iget-object v1, p0, Lmobi/librera/smartreflow/SmartReflow;->image:Lmobi/librera/smartreflow/PlatformImage;

    invoke-interface {v1}, Lmobi/librera/smartreflow/PlatformImage;->getHeight()I

    move-result v1

    invoke-interface {p1, v0, v1}, Lmobi/librera/smartreflow/PlatformImage;->create(II)V

    .line 265
    iget-object v0, p0, Lmobi/librera/smartreflow/SmartReflow;->columns:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "Columns:"

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lmobi/librera/smartreflow/ImageUtils;->log([Ljava/lang/Object;)V

    .line 266
    iget-object v0, p0, Lmobi/librera/smartreflow/SmartReflow;->lines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "Lines:"

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lmobi/librera/smartreflow/ImageUtils;->log([Ljava/lang/Object;)V

    .line 267
    iget-object v0, p0, Lmobi/librera/smartreflow/SmartReflow;->words:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "Words:"

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lmobi/librera/smartreflow/ImageUtils;->log([Ljava/lang/Object;)V

    const/4 v0, 0x0

    move v1, v0

    .line 269
    :goto_0
    iget-object v2, p0, Lmobi/librera/smartreflow/SmartReflow;->image:Lmobi/librera/smartreflow/PlatformImage;

    invoke-interface {v2}, Lmobi/librera/smartreflow/PlatformImage;->getHeight()I

    move-result v2

    if-ge v1, v2, :cond_1

    move v2, v0

    .line 270
    :goto_1
    iget-object v3, p0, Lmobi/librera/smartreflow/SmartReflow;->image:Lmobi/librera/smartreflow/PlatformImage;

    invoke-interface {v3}, Lmobi/librera/smartreflow/PlatformImage;->getWidth()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 271
    iget-object v3, p0, Lmobi/librera/smartreflow/SmartReflow;->image:Lmobi/librera/smartreflow/PlatformImage;

    invoke-interface {v3, v2, v1}, Lmobi/librera/smartreflow/PlatformImage;->getPixel(II)[I

    move-result-object v3

    invoke-interface {p1, v2, v1, v3}, Lmobi/librera/smartreflow/PlatformImage;->setPixel(II[I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 275
    :cond_1
    iget-boolean v0, p0, Lmobi/librera/smartreflow/SmartReflow;->isDrawColums:Z

    if-eqz v0, :cond_2

    .line 276
    iget-object v0, p0, Lmobi/librera/smartreflow/SmartReflow;->columns:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmobi/librera/smartreflow/model/Column;

    .line 277
    iget v3, v1, Lmobi/librera/smartreflow/model/Column;->x1:I

    iget v4, v1, Lmobi/librera/smartreflow/model/Column;->y1:I

    iget v5, v1, Lmobi/librera/smartreflow/model/Column;->x2:I

    iget v6, v1, Lmobi/librera/smartreflow/model/Column;->y2:I

    sget-object v7, Lmobi/librera/smartreflow/PlatformImage;->GREEN:[I

    move-object v2, p1

    invoke-static/range {v2 .. v7}, Lmobi/librera/smartreflow/ImageUtils;->drawRect(Lmobi/librera/smartreflow/PlatformImage;IIII[I)V

    goto :goto_2

    :cond_2
    move-object v8, p1

    .line 281
    iget-boolean p1, p0, Lmobi/librera/smartreflow/SmartReflow;->isDrawLines:Z

    if-eqz p1, :cond_3

    .line 282
    iget-object p1, p0, Lmobi/librera/smartreflow/SmartReflow;->lines:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmobi/librera/smartreflow/model/Line;

    .line 283
    iget v9, v0, Lmobi/librera/smartreflow/model/Line;->x1:I

    iget v10, v0, Lmobi/librera/smartreflow/model/Line;->y1:I

    iget v11, v0, Lmobi/librera/smartreflow/model/Line;->x2:I

    iget v12, v0, Lmobi/librera/smartreflow/model/Line;->y2:I

    sget-object v13, Lmobi/librera/smartreflow/PlatformImage;->RED:[I

    invoke-static/range {v8 .. v13}, Lmobi/librera/smartreflow/ImageUtils;->drawRect(Lmobi/librera/smartreflow/PlatformImage;IIII[I)V

    goto :goto_3

    .line 288
    :cond_3
    iget-object p1, p0, Lmobi/librera/smartreflow/SmartReflow;->words:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmobi/librera/smartreflow/model/Word;

    .line 289
    iget-boolean v1, p0, Lmobi/librera/smartreflow/SmartReflow;->isDrawChars:Z

    if-eqz v1, :cond_4

    .line 290
    iget v9, v0, Lmobi/librera/smartreflow/model/Word;->x1:I

    iget v10, v0, Lmobi/librera/smartreflow/model/Word;->y1:I

    iget v11, v0, Lmobi/librera/smartreflow/model/Word;->x2:I

    iget v12, v0, Lmobi/librera/smartreflow/model/Word;->y2:I

    sget-object v13, Lmobi/librera/smartreflow/PlatformImage;->BLUE:[I

    invoke-static/range {v8 .. v13}, Lmobi/librera/smartreflow/ImageUtils;->drawRect(Lmobi/librera/smartreflow/PlatformImage;IIII[I)V

    .line 292
    :cond_4
    iget v10, v0, Lmobi/librera/smartreflow/model/Word;->y1:I

    .line 293
    iget v1, v0, Lmobi/librera/smartreflow/model/Word;->x1:I

    iget v2, v0, Lmobi/librera/smartreflow/model/Word;->offsetLeft:I

    sub-int v9, v1, v2

    iget v11, v0, Lmobi/librera/smartreflow/model/Word;->x1:I

    add-int/lit8 v12, v10, 0x2

    sget-object v13, Lmobi/librera/smartreflow/PlatformImage;->YELLOW:[I

    invoke-static/range {v8 .. v13}, Lmobi/librera/smartreflow/ImageUtils;->drawRect(Lmobi/librera/smartreflow/PlatformImage;IIII[I)V

    goto :goto_4

    .line 298
    :cond_5
    iget-object p1, p0, Lmobi/librera/smartreflow/SmartReflow;->wordsLong:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmobi/librera/smartreflow/model/Word;

    .line 299
    iget v9, v0, Lmobi/librera/smartreflow/model/Word;->x1:I

    iget v10, v0, Lmobi/librera/smartreflow/model/Word;->y1:I

    iget v11, v0, Lmobi/librera/smartreflow/model/Word;->x2:I

    iget v12, v0, Lmobi/librera/smartreflow/model/Word;->y2:I

    sget-object v13, Lmobi/librera/smartreflow/PlatformImage;->MAROON:[I

    invoke-static/range {v8 .. v13}, Lmobi/librera/smartreflow/ImageUtils;->drawRect(Lmobi/librera/smartreflow/PlatformImage;IIII[I)V

    goto :goto_5

    :cond_6
    return-void
.end method

.method public drawWordAt(Lmobi/librera/smartreflow/model/Word;IILmobi/librera/smartreflow/PlatformImage;Lmobi/librera/smartreflow/PlatformImage;)V
    .locals 5

    .line 382
    iget v0, p1, Lmobi/librera/smartreflow/model/Word;->x1:I

    :goto_0
    iget v1, p1, Lmobi/librera/smartreflow/model/Word;->x2:I

    if-ge v0, v1, :cond_1

    .line 383
    iget v1, p1, Lmobi/librera/smartreflow/model/Word;->y1:I

    :goto_1
    iget v2, p1, Lmobi/librera/smartreflow/model/Word;->y2:I

    if-ge v1, v2, :cond_0

    .line 384
    invoke-interface {p4, v0, v1}, Lmobi/librera/smartreflow/PlatformImage;->getPixel(II)[I

    move-result-object v2

    .line 385
    iget v3, p1, Lmobi/librera/smartreflow/model/Word;->x1:I

    sub-int v3, v0, v3

    add-int/2addr v3, p2

    .line 386
    iget v4, p1, Lmobi/librera/smartreflow/model/Word;->y1:I

    sub-int v4, v1, v4

    add-int/2addr v4, p3

    .line 388
    invoke-interface {p5, v3, v4, v2}, Lmobi/librera/smartreflow/PlatformImage;->setPixel(II[I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public getStatistics()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 44
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 45
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Columns :"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lmobi/librera/smartreflow/SmartReflow;->columns:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 46
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Lines   :"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lmobi/librera/smartreflow/SmartReflow;->lines:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 47
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Words   :"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lmobi/librera/smartreflow/SmartReflow;->words:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 48
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Padding :"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v2, Lmobi/librera/smartreflow/SmartReflow;->PADDING:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 50
    iget-object v1, p0, Lmobi/librera/smartreflow/SmartReflow;->wordsLong:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lmobi/librera/smartreflow/model/Word;

    .line 51
    iget v3, v3, Lmobi/librera/smartreflow/model/Word;->offsetLeft:I

    add-int/2addr v2, v3

    goto :goto_0

    .line 53
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Mid offset :"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lmobi/librera/smartreflow/SmartReflow;->wordsLong:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    div-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public isBlackHorizontal(Lmobi/librera/smartreflow/PlatformImage;III)Z
    .locals 1

    :goto_0
    if-ge p3, p4, :cond_1

    .line 402
    invoke-interface {p1, p3, p2}, Lmobi/librera/smartreflow/PlatformImage;->isBlackPixel(II)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public isBlankVertical(Lmobi/librera/smartreflow/PlatformImage;III)Z
    .locals 1

    :goto_0
    if-ge p3, p4, :cond_1

    .line 415
    invoke-interface {p1, p2, p3}, Lmobi/librera/smartreflow/PlatformImage;->isBlackPixel(II)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public isMultyColumn()Z
    .locals 2

    .line 39
    iget-object v0, p0, Lmobi/librera/smartreflow/SmartReflow;->columns:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public proccessColumn(Lmobi/librera/smartreflow/PlatformImage;Lmobi/librera/smartreflow/model/Column;)V
    .locals 12

    const/4 v0, 0x0

    .line 171
    iput v0, p0, Lmobi/librera/smartreflow/SmartReflow;->averageTopCount:I

    const/4 v1, 0x0

    .line 172
    iput v1, p0, Lmobi/librera/smartreflow/SmartReflow;->averageTop:F

    .line 177
    iget v1, p2, Lmobi/librera/smartreflow/model/Column;->y1:I

    const/4 v2, 0x0

    move-object v3, v2

    :goto_0
    iget v4, p2, Lmobi/librera/smartreflow/model/Column;->y2:I

    if-ge v1, v4, :cond_2

    .line 179
    iget v4, p2, Lmobi/librera/smartreflow/model/Column;->x1:I

    iget v5, p2, Lmobi/librera/smartreflow/model/Column;->x2:I

    invoke-virtual {p0, p1, v1, v4, v5}, Lmobi/librera/smartreflow/SmartReflow;->isBlackHorizontal(Lmobi/librera/smartreflow/PlatformImage;III)Z

    move-result v4

    if-nez v4, :cond_0

    if-nez v3, :cond_0

    .line 182
    new-instance v3, Lmobi/librera/smartreflow/model/Line;

    invoke-direct {v3}, Lmobi/librera/smartreflow/model/Line;-><init>()V

    .line 183
    iget v4, p2, Lmobi/librera/smartreflow/model/Column;->number:I

    iput v4, v3, Lmobi/librera/smartreflow/model/Line;->columnNumber:I

    .line 184
    iput v1, v3, Lmobi/librera/smartreflow/model/Line;->y1:I

    .line 185
    iget v4, p2, Lmobi/librera/smartreflow/model/Column;->x1:I

    iput v4, v3, Lmobi/librera/smartreflow/model/Line;->x1:I

    goto :goto_1

    :cond_0
    if-eqz v4, :cond_1

    if-eqz v3, :cond_1

    .line 187
    iput v1, v3, Lmobi/librera/smartreflow/model/Line;->y2:I

    .line 188
    iget v4, p2, Lmobi/librera/smartreflow/model/Column;->x2:I

    iput v4, v3, Lmobi/librera/smartreflow/model/Line;->x2:I

    .line 189
    invoke-virtual {v3}, Lmobi/librera/smartreflow/model/Line;->height()I

    move-result v4

    const/16 v5, 0xa

    if-le v4, v5, :cond_1

    .line 190
    iget-object v4, p0, Lmobi/librera/smartreflow/SmartReflow;->lines:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v3, v2

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    if-eqz v3, :cond_3

    .line 197
    iget v1, p2, Lmobi/librera/smartreflow/model/Column;->y2:I

    iput v1, v3, Lmobi/librera/smartreflow/model/Line;->y2:I

    .line 198
    iget v1, p2, Lmobi/librera/smartreflow/model/Column;->x2:I

    iput v1, v3, Lmobi/librera/smartreflow/model/Line;->x2:I

    .line 199
    iget-object v1, p0, Lmobi/librera/smartreflow/SmartReflow;->lines:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 203
    :cond_3
    new-instance v1, Lmobi/librera/smartreflow/model/Line;

    invoke-direct {v1}, Lmobi/librera/smartreflow/model/Line;-><init>()V

    .line 204
    iget v3, p2, Lmobi/librera/smartreflow/model/Column;->y1:I

    iput v3, v1, Lmobi/librera/smartreflow/model/Line;->y2:I

    .line 206
    iget-object v3, p0, Lmobi/librera/smartreflow/SmartReflow;->lines:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lmobi/librera/smartreflow/model/Line;

    .line 207
    iget v5, v4, Lmobi/librera/smartreflow/model/Line;->columnNumber:I

    iget v6, p2, Lmobi/librera/smartreflow/model/Column;->number:I

    if-eq v5, v6, :cond_4

    goto :goto_2

    .line 212
    :cond_4
    new-instance v5, Lmobi/librera/smartreflow/model/Word;

    invoke-direct {v5}, Lmobi/librera/smartreflow/model/Word;-><init>()V

    .line 213
    iget v6, p2, Lmobi/librera/smartreflow/model/Column;->x1:I

    iput v6, v5, Lmobi/librera/smartreflow/model/Word;->x2:I

    .line 216
    iget v6, p2, Lmobi/librera/smartreflow/model/Column;->x1:I

    const/4 v7, 0x1

    move-object v8, v2

    move v9, v7

    :goto_3
    iget v10, p2, Lmobi/librera/smartreflow/model/Column;->x2:I

    if-ge v6, v10, :cond_a

    .line 217
    iget v10, v4, Lmobi/librera/smartreflow/model/Line;->y1:I

    iget v11, v4, Lmobi/librera/smartreflow/model/Line;->y2:I

    invoke-virtual {p0, p1, v6, v10, v11}, Lmobi/librera/smartreflow/SmartReflow;->isBlankVertical(Lmobi/librera/smartreflow/PlatformImage;III)Z

    move-result v10

    if-nez v10, :cond_6

    if-nez v8, :cond_6

    .line 221
    new-instance v8, Lmobi/librera/smartreflow/model/Word;

    invoke-direct {v8}, Lmobi/librera/smartreflow/model/Word;-><init>()V

    .line 222
    iput v6, v8, Lmobi/librera/smartreflow/model/Word;->x1:I

    .line 223
    iget v10, v4, Lmobi/librera/smartreflow/model/Line;->y1:I

    iput v10, v8, Lmobi/librera/smartreflow/model/Word;->y1:I

    .line 225
    iput-boolean v9, v8, Lmobi/librera/smartreflow/model/Word;->isFirstWord:Z

    .line 228
    iget v10, v8, Lmobi/librera/smartreflow/model/Word;->x1:I

    iget v11, v5, Lmobi/librera/smartreflow/model/Word;->x2:I

    sub-int/2addr v10, v11

    iput v10, v8, Lmobi/librera/smartreflow/model/Word;->offsetLeft:I

    .line 229
    iget v10, v4, Lmobi/librera/smartreflow/model/Line;->y1:I

    iget v11, v1, Lmobi/librera/smartreflow/model/Line;->y2:I

    sub-int/2addr v10, v11

    iput v10, v8, Lmobi/librera/smartreflow/model/Word;->offsetTop:I

    if-eqz v9, :cond_5

    .line 232
    iget v9, p0, Lmobi/librera/smartreflow/SmartReflow;->averageTop:F

    iget v10, v8, Lmobi/librera/smartreflow/model/Word;->offsetTop:I

    int-to-float v10, v10

    add-float/2addr v9, v10

    iput v9, p0, Lmobi/librera/smartreflow/SmartReflow;->averageTop:F

    .line 233
    iget v9, p0, Lmobi/librera/smartreflow/SmartReflow;->averageTopCount:I

    add-int/2addr v9, v7

    iput v9, p0, Lmobi/librera/smartreflow/SmartReflow;->averageTopCount:I

    :cond_5
    move v9, v0

    goto :goto_4

    :cond_6
    if-eqz v10, :cond_9

    if-eqz v8, :cond_9

    .line 239
    iput v6, v8, Lmobi/librera/smartreflow/model/Word;->x2:I

    .line 240
    iget v10, v4, Lmobi/librera/smartreflow/model/Line;->y2:I

    iput v10, v8, Lmobi/librera/smartreflow/model/Word;->y2:I

    .line 242
    invoke-virtual {v8}, Lmobi/librera/smartreflow/model/Word;->width()I

    move-result v10

    const/4 v11, 0x5

    if-gt v10, v11, :cond_7

    invoke-virtual {v8}, Lmobi/librera/smartreflow/model/Word;->height()I

    move-result v10

    if-le v10, v11, :cond_8

    .line 243
    :cond_7
    iget-object v5, p0, Lmobi/librera/smartreflow/SmartReflow;->words:Ljava/util/List;

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v5, v8

    :cond_8
    move-object v8, v2

    :cond_9
    :goto_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_a
    if-eqz v8, :cond_b

    .line 250
    iget v1, p2, Lmobi/librera/smartreflow/model/Column;->x2:I

    iput v1, v8, Lmobi/librera/smartreflow/model/Word;->x2:I

    .line 251
    iget v1, v4, Lmobi/librera/smartreflow/model/Line;->y2:I

    iput v1, v8, Lmobi/librera/smartreflow/model/Word;->y2:I

    .line 252
    iget-object v1, p0, Lmobi/librera/smartreflow/SmartReflow;->words:Ljava/util/List;

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 254
    :cond_b
    iget-object v1, p0, Lmobi/librera/smartreflow/SmartReflow;->words:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    sub-int/2addr v5, v7

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmobi/librera/smartreflow/model/Word;

    iput-boolean v7, v1, Lmobi/librera/smartreflow/model/Word;->isLastWord:Z

    move-object v1, v4

    goto/16 :goto_2

    .line 257
    :cond_c
    iget p1, p0, Lmobi/librera/smartreflow/SmartReflow;->averageTop:F

    iget p2, p0, Lmobi/librera/smartreflow/SmartReflow;->averageTopCount:I

    int-to-float p2, p2

    div-float/2addr p1, p2

    iput p1, p0, Lmobi/librera/smartreflow/SmartReflow;->averageTop:F

    return-void
.end method

.method public process(Lmobi/librera/smartreflow/PlatformImage;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 62
    invoke-interface {p1}, Lmobi/librera/smartreflow/PlatformImage;->getWidth()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1}, Lmobi/librera/smartreflow/PlatformImage;->getHeight()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "img"

    const-string v3, "w"

    const-string v4, "h"

    filled-new-array {v2, v3, v0, v4, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lmobi/librera/smartreflow/ImageUtils;->log([Ljava/lang/Object;)V

    .line 63
    invoke-interface {p1}, Lmobi/librera/smartreflow/PlatformImage;->getWidth()I

    move-result v0

    div-int/lit16 v0, v0, 0xc8

    sput v0, Lmobi/librera/smartreflow/SmartReflow;->PADDING:I

    .line 64
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "PADDING "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v2, Lmobi/librera/smartreflow/SmartReflow;->PADDING:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " k= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {p1}, Lmobi/librera/smartreflow/PlatformImage;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0xf

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 66
    iget-object v0, p0, Lmobi/librera/smartreflow/SmartReflow;->columns:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 67
    iget-object v0, p0, Lmobi/librera/smartreflow/SmartReflow;->lines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 68
    iget-object v0, p0, Lmobi/librera/smartreflow/SmartReflow;->words:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 73
    invoke-interface {p1}, Lmobi/librera/smartreflow/PlatformImage;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    .line 74
    sget v1, Lmobi/librera/smartreflow/SmartReflow;->PADDING:I

    neg-int v1, v1

    div-int/lit8 v1, v1, 0x2

    const/4 v2, 0x1

    move v3, v2

    :goto_0
    sget v4, Lmobi/librera/smartreflow/SmartReflow;->PADDING:I

    div-int/lit8 v4, v4, 0x2

    const/4 v5, 0x0

    if-ge v1, v4, :cond_3

    move v4, v5

    .line 75
    :goto_1
    invoke-interface {p1}, Lmobi/librera/smartreflow/PlatformImage;->getHeight()I

    move-result v6

    if-ge v4, v6, :cond_1

    add-int v6, v0, v1

    .line 76
    invoke-interface {p1, v6, v4}, Lmobi/librera/smartreflow/PlatformImage;->isBlackPixel(II)Z

    move-result v6

    if-eqz v6, :cond_0

    move v3, v5

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    if-eqz v3, :cond_2

    goto :goto_2

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    :goto_2
    const/4 v0, 0x0

    move-object v3, v0

    move v1, v5

    move v4, v1

    .line 88
    :goto_3
    invoke-interface {p1}, Lmobi/librera/smartreflow/PlatformImage;->getWidth()I

    move-result v6

    if-ge v1, v6, :cond_8

    move v6, v5

    move v7, v6

    .line 90
    :goto_4
    invoke-interface {p1}, Lmobi/librera/smartreflow/PlatformImage;->getHeight()I

    move-result v8

    if-ge v6, v8, :cond_6

    .line 91
    invoke-interface {p1, v1, v6}, Lmobi/librera/smartreflow/PlatformImage;->isBlackPixel(II)Z

    move-result v8

    if-eqz v8, :cond_4

    move v7, v2

    :cond_4
    if-eqz v7, :cond_5

    if-nez v3, :cond_5

    .line 95
    new-instance v3, Lmobi/librera/smartreflow/model/Column;

    invoke-direct {v3}, Lmobi/librera/smartreflow/model/Column;-><init>()V

    add-int/lit8 v6, v4, 0x1

    .line 96
    iput v4, v3, Lmobi/librera/smartreflow/model/Column;->number:I

    .line 97
    iput v1, v3, Lmobi/librera/smartreflow/model/Column;->x1:I

    .line 98
    iput v5, v3, Lmobi/librera/smartreflow/model/Column;->y1:I

    move v4, v6

    goto :goto_5

    :cond_5
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    :cond_6
    :goto_5
    if-eqz v3, :cond_7

    if-nez v7, :cond_7

    .line 103
    iput v1, v3, Lmobi/librera/smartreflow/model/Column;->x2:I

    .line 104
    invoke-interface {p1}, Lmobi/librera/smartreflow/PlatformImage;->getHeight()I

    move-result v6

    sub-int/2addr v6, v2

    iput v6, v3, Lmobi/librera/smartreflow/model/Column;->y2:I

    .line 105
    iget-object v6, p0, Lmobi/librera/smartreflow/SmartReflow;->columns:Ljava/util/List;

    invoke-interface {v6, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v3, v0

    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 109
    :cond_8
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Columns size"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lmobi/librera/smartreflow/SmartReflow;->columns:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 111
    iget-object v1, p0, Lmobi/librera/smartreflow/SmartReflow;->columns:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmobi/librera/smartreflow/model/Column;

    goto :goto_6

    .line 121
    :cond_9
    iget-object v1, p0, Lmobi/librera/smartreflow/SmartReflow;->columns:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmobi/librera/smartreflow/model/Column;

    .line 122
    invoke-virtual {p0, p1, v2}, Lmobi/librera/smartreflow/SmartReflow;->proccessColumn(Lmobi/librera/smartreflow/PlatformImage;Lmobi/librera/smartreflow/model/Column;)V

    goto :goto_7

    .line 128
    :cond_a
    new-instance p1, Lmobi/librera/smartreflow/model/Word;

    invoke-direct {p1}, Lmobi/librera/smartreflow/model/Word;-><init>()V

    .line 129
    iget-object v1, p0, Lmobi/librera/smartreflow/SmartReflow;->words:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move-object v2, v0

    :goto_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lmobi/librera/smartreflow/model/Word;

    .line 130
    iget-boolean v4, v3, Lmobi/librera/smartreflow/model/Word;->isFirstWord:Z

    if-nez v4, :cond_c

    iget v4, v3, Lmobi/librera/smartreflow/model/Word;->offsetLeft:I

    sget v5, Lmobi/librera/smartreflow/SmartReflow;->PADDING:I

    if-le v4, v5, :cond_b

    goto :goto_9

    .line 155
    :cond_b
    iget-boolean p1, v3, Lmobi/librera/smartreflow/model/Word;->isLastWord:Z

    if-eqz p1, :cond_e

    .line 156
    iget p1, v3, Lmobi/librera/smartreflow/model/Word;->y2:I

    iput p1, v2, Lmobi/librera/smartreflow/model/Word;->y2:I

    .line 157
    iget p1, v3, Lmobi/librera/smartreflow/model/Word;->x2:I

    iput p1, v2, Lmobi/librera/smartreflow/model/Word;->x2:I

    .line 158
    iget-object p1, p0, Lmobi/librera/smartreflow/SmartReflow;->wordsLong:Ljava/util/List;

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v2, v0

    goto :goto_a

    :cond_c
    :goto_9
    if-nez v2, :cond_d

    .line 132
    new-instance v2, Lmobi/librera/smartreflow/model/Word;

    invoke-direct {v2}, Lmobi/librera/smartreflow/model/Word;-><init>()V

    .line 134
    iget-boolean p1, v3, Lmobi/librera/smartreflow/model/Word;->isFirstWord:Z

    iput-boolean p1, v2, Lmobi/librera/smartreflow/model/Word;->isFirstWord:Z

    .line 135
    iget p1, v3, Lmobi/librera/smartreflow/model/Word;->offsetLeft:I

    iput p1, v2, Lmobi/librera/smartreflow/model/Word;->offsetLeft:I

    .line 136
    iget p1, v3, Lmobi/librera/smartreflow/model/Word;->offsetTop:I

    iput p1, v2, Lmobi/librera/smartreflow/model/Word;->offsetTop:I

    .line 138
    iget p1, v3, Lmobi/librera/smartreflow/model/Word;->x1:I

    iput p1, v2, Lmobi/librera/smartreflow/model/Word;->x1:I

    .line 139
    iget p1, v3, Lmobi/librera/smartreflow/model/Word;->y1:I

    iput p1, v2, Lmobi/librera/smartreflow/model/Word;->y1:I

    goto :goto_a

    :cond_d
    if-eqz v2, :cond_e

    .line 141
    iget v4, p1, Lmobi/librera/smartreflow/model/Word;->y2:I

    iput v4, v2, Lmobi/librera/smartreflow/model/Word;->y2:I

    .line 142
    iget p1, p1, Lmobi/librera/smartreflow/model/Word;->x2:I

    iput p1, v2, Lmobi/librera/smartreflow/model/Word;->x2:I

    .line 144
    iget-object p1, p0, Lmobi/librera/smartreflow/SmartReflow;->wordsLong:Ljava/util/List;

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 146
    new-instance v2, Lmobi/librera/smartreflow/model/Word;

    invoke-direct {v2}, Lmobi/librera/smartreflow/model/Word;-><init>()V

    .line 147
    iget p1, v3, Lmobi/librera/smartreflow/model/Word;->x1:I

    iput p1, v2, Lmobi/librera/smartreflow/model/Word;->x1:I

    .line 148
    iget p1, v3, Lmobi/librera/smartreflow/model/Word;->y1:I

    iput p1, v2, Lmobi/librera/smartreflow/model/Word;->y1:I

    .line 150
    iget-boolean p1, v3, Lmobi/librera/smartreflow/model/Word;->isFirstWord:Z

    iput-boolean p1, v2, Lmobi/librera/smartreflow/model/Word;->isFirstWord:Z

    .line 151
    iget p1, v3, Lmobi/librera/smartreflow/model/Word;->offsetLeft:I

    iput p1, v2, Lmobi/librera/smartreflow/model/Word;->offsetLeft:I

    .line 152
    iget p1, v3, Lmobi/librera/smartreflow/model/Word;->offsetTop:I

    iput p1, v2, Lmobi/librera/smartreflow/model/Word;->offsetTop:I

    :cond_e
    :goto_a
    move-object p1, v3

    goto :goto_8

    :cond_f
    if-eqz v2, :cond_10

    .line 164
    iget-object v0, p0, Lmobi/librera/smartreflow/SmartReflow;->wordsLong:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_10
    return-void
.end method

.method public reflow(Lmobi/librera/smartreflow/PlatformImage;)V
    .locals 11

    .line 307
    iget-object v0, p0, Lmobi/librera/smartreflow/SmartReflow;->columns:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 308
    iget-object v0, p0, Lmobi/librera/smartreflow/SmartReflow;->image:Lmobi/librera/smartreflow/PlatformImage;

    invoke-interface {v0}, Lmobi/librera/smartreflow/PlatformImage;->getWidth()I

    move-result v0

    iget-object v2, p0, Lmobi/librera/smartreflow/SmartReflow;->image:Lmobi/librera/smartreflow/PlatformImage;

    invoke-interface {v2}, Lmobi/librera/smartreflow/PlatformImage;->getHeight()I

    move-result v2

    invoke-interface {p1, v0, v2}, Lmobi/librera/smartreflow/PlatformImage;->create(II)V

    move v0, v1

    .line 309
    :goto_0
    invoke-interface {p1}, Lmobi/librera/smartreflow/PlatformImage;->getWidth()I

    move-result v2

    if-ge v0, v2, :cond_8

    move v2, v1

    .line 310
    :goto_1
    invoke-interface {p1}, Lmobi/librera/smartreflow/PlatformImage;->getHeight()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 311
    iget-object v3, p0, Lmobi/librera/smartreflow/SmartReflow;->image:Lmobi/librera/smartreflow/PlatformImage;

    invoke-interface {v3, v0, v2}, Lmobi/librera/smartreflow/PlatformImage;->getPixel(II)[I

    move-result-object v3

    invoke-interface {p1, v0, v2, v3}, Lmobi/librera/smartreflow/PlatformImage;->setPixel(II[I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 318
    :cond_1
    sget-object v0, Lmobi/librera/smartreflow/PlatformImage;->WHITE:[I

    invoke-static {p1, v0}, Lmobi/librera/smartreflow/ImageUtils;->setBackgroundColor(Lmobi/librera/smartreflow/PlatformImage;[I)V

    .line 321
    sget v0, Lmobi/librera/smartreflow/SmartReflow;->PADDING:I

    .line 324
    new-instance v2, Lmobi/librera/smartreflow/model/Word;

    invoke-direct {v2}, Lmobi/librera/smartreflow/model/Word;-><init>()V

    .line 331
    iget-boolean v3, p0, Lmobi/librera/smartreflow/SmartReflow;->isDrawResultUsingWords:Z

    if-eqz v3, :cond_2

    .line 332
    iget-object v3, p0, Lmobi/librera/smartreflow/SmartReflow;->wordsLong:Ljava/util/List;

    goto :goto_2

    .line 334
    :cond_2
    iget-object v3, p0, Lmobi/librera/smartreflow/SmartReflow;->words:Ljava/util/List;

    .line 336
    :goto_2
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Lmobi/librera/smartreflow/model/Word;

    .line 337
    invoke-virtual {v6}, Lmobi/librera/smartreflow/model/Word;->height()I

    invoke-interface {p1}, Lmobi/librera/smartreflow/PlatformImage;->getHeight()I

    .line 340
    invoke-virtual {v6}, Lmobi/librera/smartreflow/model/Word;->width()I

    invoke-interface {p1}, Lmobi/librera/smartreflow/PlatformImage;->getWidth()I

    .line 343
    iget v4, v6, Lmobi/librera/smartreflow/model/Word;->offsetLeft:I

    add-int/2addr v0, v4

    .line 345
    invoke-virtual {v6}, Lmobi/librera/smartreflow/model/Word;->height()I

    move-result v4

    invoke-virtual {v2}, Lmobi/librera/smartreflow/model/Word;->height()I

    move-result v5

    if-eq v4, v5, :cond_3

    invoke-virtual {v2}, Lmobi/librera/smartreflow/model/Word;->height()I

    move-result v4

    if-lez v4, :cond_3

    .line 346
    invoke-virtual {v6}, Lmobi/librera/smartreflow/model/Word;->height()I

    move-result v4

    invoke-virtual {v2}, Lmobi/librera/smartreflow/model/Word;->height()I

    move-result v2

    sub-int/2addr v4, v2

    sub-int/2addr v1, v4

    .line 350
    :cond_3
    iget-boolean v2, v6, Lmobi/librera/smartreflow/model/Word;->isFirstWord:Z

    .line 354
    iget-boolean v2, v6, Lmobi/librera/smartreflow/model/Word;->isFirstWord:Z

    if-eqz v2, :cond_5

    iget v2, v6, Lmobi/librera/smartreflow/model/Word;->offsetLeft:I

    sget v4, Lmobi/librera/smartreflow/SmartReflow;->PADDING:I

    mul-int/lit8 v4, v4, 0x2

    if-gt v2, v4, :cond_4

    iget v2, v6, Lmobi/librera/smartreflow/model/Word;->offsetTop:I

    sget v4, Lmobi/librera/smartreflow/SmartReflow;->PADDING:I

    add-int/lit8 v4, v4, 0x5

    if-le v2, v4, :cond_5

    .line 355
    :cond_4
    iget v0, v6, Lmobi/librera/smartreflow/model/Word;->offsetLeft:I

    sget v2, Lmobi/librera/smartreflow/SmartReflow;->PADDING:I

    add-int/2addr v0, v2

    .line 356
    invoke-virtual {v6}, Lmobi/librera/smartreflow/model/Word;->height()I

    move-result v2

    iget v4, v6, Lmobi/librera/smartreflow/model/Word;->offsetTop:I

    add-int/2addr v2, v4

    add-int/2addr v1, v2

    goto :goto_4

    .line 357
    :cond_5
    iget-boolean v2, v6, Lmobi/librera/smartreflow/model/Word;->isFirstWord:Z

    if-eqz v2, :cond_6

    .line 358
    iget v2, v6, Lmobi/librera/smartreflow/model/Word;->offsetLeft:I

    sget v4, Lmobi/librera/smartreflow/SmartReflow;->PADDING:I

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int/2addr v0, v2

    .line 362
    :cond_6
    :goto_4
    invoke-virtual {v6}, Lmobi/librera/smartreflow/model/Word;->width()I

    move-result v2

    add-int/2addr v2, v0

    invoke-interface {p1}, Lmobi/librera/smartreflow/PlatformImage;->getWidth()I

    move-result v4

    sget v5, Lmobi/librera/smartreflow/SmartReflow;->PADDING:I

    sub-int/2addr v4, v5

    if-le v2, v4, :cond_7

    int-to-float v0, v1

    .line 364
    invoke-virtual {v6}, Lmobi/librera/smartreflow/model/Word;->height()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Lmobi/librera/smartreflow/SmartReflow;->averageTop:F

    add-float/2addr v1, v2

    add-float/2addr v0, v1

    float-to-int v1, v0

    move v7, v5

    goto :goto_5

    :cond_7
    move v7, v0

    :goto_5
    move v8, v1

    .line 368
    :try_start_0
    iget-object v9, p0, Lmobi/librera/smartreflow/SmartReflow;->image:Lmobi/librera/smartreflow/PlatformImage;

    move-object v5, p0

    move-object v10, p1

    invoke-virtual/range {v5 .. v10}, Lmobi/librera/smartreflow/SmartReflow;->drawWordAt(Lmobi/librera/smartreflow/model/Word;IILmobi/librera/smartreflow/PlatformImage;Lmobi/librera/smartreflow/PlatformImage;)V

    .line 369
    invoke-virtual {v6}, Lmobi/librera/smartreflow/model/Word;->width()I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int v0, v7, p1

    move-object v2, v6

    move v1, v8

    move-object p1, v10

    goto/16 :goto_3

    :catch_0
    :cond_8
    return-void
.end method
