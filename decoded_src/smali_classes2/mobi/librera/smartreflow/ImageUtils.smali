.class public Lmobi/librera/smartreflow/ImageUtils;
.super Ljava/lang/Object;
.source "ImageUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmobi/librera/smartreflow/ImageUtils$Logger;,
        Lmobi/librera/smartreflow/ImageUtils$PrintLnLogger;
    }
.end annotation


# static fields
.field public static platformLogger:Lmobi/librera/smartreflow/ImageUtils$Logger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 13
    new-instance v0, Lmobi/librera/smartreflow/ImageUtils$PrintLnLogger;

    invoke-direct {v0}, Lmobi/librera/smartreflow/ImageUtils$PrintLnLogger;-><init>()V

    sput-object v0, Lmobi/librera/smartreflow/ImageUtils;->platformLogger:Lmobi/librera/smartreflow/ImageUtils$Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static copyRect(Lmobi/librera/smartreflow/PlatformImage;Lmobi/librera/smartreflow/PlatformImage;IIII)V
    .locals 2

    :goto_0
    if-ge p2, p4, :cond_1

    move v0, p3

    :goto_1
    if-ge v0, p5, :cond_0

    .line 120
    invoke-interface {p0, p2, v0}, Lmobi/librera/smartreflow/PlatformImage;->getPixel(II)[I

    move-result-object v1

    .line 121
    invoke-interface {p1, p2, v0, v1}, Lmobi/librera/smartreflow/PlatformImage;->setPixel(II[I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static drawRect(Lmobi/librera/smartreflow/PlatformImage;IIII[I)V
    .locals 1

    move v0, p1

    :goto_0
    if-ge v0, p3, :cond_0

    .line 108
    invoke-interface {p0, v0, p2, p5}, Lmobi/librera/smartreflow/PlatformImage;->setPixel(II[I)V

    .line 109
    invoke-interface {p0, v0, p4, p5}, Lmobi/librera/smartreflow/PlatformImage;->setPixel(II[I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    if-ge p2, p4, :cond_1

    .line 112
    invoke-interface {p0, p1, p2, p5}, Lmobi/librera/smartreflow/PlatformImage;->setPixel(II[I)V

    .line 113
    invoke-interface {p0, p3, p2, p5}, Lmobi/librera/smartreflow/PlatformImage;->setPixel(II[I)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method public static drawRect(Lmobi/librera/smartreflow/PlatformImage;Lmobi/librera/smartreflow/model/Rect;[I)V
    .locals 2

    .line 81
    iget v0, p1, Lmobi/librera/smartreflow/model/Rect;->x1:I

    :goto_0
    iget v1, p1, Lmobi/librera/smartreflow/model/Rect;->x2:I

    if-ge v0, v1, :cond_0

    .line 82
    iget v1, p1, Lmobi/librera/smartreflow/model/Rect;->y1:I

    invoke-interface {p0, v0, v1, p2}, Lmobi/librera/smartreflow/PlatformImage;->setPixel(II[I)V

    .line 83
    iget v1, p1, Lmobi/librera/smartreflow/model/Rect;->y2:I

    invoke-interface {p0, v0, v1, p2}, Lmobi/librera/smartreflow/PlatformImage;->setPixel(II[I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 85
    :cond_0
    iget v0, p1, Lmobi/librera/smartreflow/model/Rect;->y1:I

    :goto_1
    iget v1, p1, Lmobi/librera/smartreflow/model/Rect;->y2:I

    if-ge v0, v1, :cond_1

    .line 86
    iget v1, p1, Lmobi/librera/smartreflow/model/Rect;->x1:I

    invoke-interface {p0, v1, v0, p2}, Lmobi/librera/smartreflow/PlatformImage;->setPixel(II[I)V

    .line 87
    iget v1, p1, Lmobi/librera/smartreflow/model/Rect;->x2:I

    invoke-interface {p0, v1, v0, p2}, Lmobi/librera/smartreflow/PlatformImage;->setPixel(II[I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method

.method public static drawWord(Lmobi/librera/smartreflow/model/Rect;IILmobi/librera/smartreflow/PlatformImage;Lmobi/librera/smartreflow/PlatformImage;)V
    .locals 6

    .line 92
    iget v0, p0, Lmobi/librera/smartreflow/model/Rect;->x1:I

    :goto_0
    iget v1, p0, Lmobi/librera/smartreflow/model/Rect;->x2:I

    if-ge v0, v1, :cond_2

    .line 93
    iget v1, p0, Lmobi/librera/smartreflow/model/Rect;->y1:I

    :goto_1
    iget v2, p0, Lmobi/librera/smartreflow/model/Rect;->y2:I

    if-ge v1, v2, :cond_1

    .line 94
    invoke-interface {p3, v0, v1}, Lmobi/librera/smartreflow/PlatformImage;->getPixel(II)[I

    move-result-object v2

    .line 95
    iget v3, p0, Lmobi/librera/smartreflow/model/Rect;->x1:I

    sub-int v3, v0, v3

    add-int/2addr v3, p1

    .line 96
    iget v4, p0, Lmobi/librera/smartreflow/model/Rect;->y1:I

    sub-int v4, v1, v4

    add-int/2addr v4, p2

    .line 97
    invoke-interface {p4}, Lmobi/librera/smartreflow/PlatformImage;->getWidth()I

    move-result v5

    if-ge v3, v5, :cond_0

    invoke-interface {p4}, Lmobi/librera/smartreflow/PlatformImage;->getHeight()I

    move-result v5

    if-ge v4, v5, :cond_0

    .line 98
    invoke-interface {p4, v3, v4, v2}, Lmobi/librera/smartreflow/PlatformImage;->setPixel(II[I)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public static isBlackPixel(Lmobi/librera/smartreflow/PlatformImage;II)Z
    .locals 0

    .line 46
    invoke-interface {p0, p1, p2}, Lmobi/librera/smartreflow/PlatformImage;->getPixel(II)[I

    move-result-object p0

    const/4 p1, 0x0

    aget p0, p0, p1

    const/16 p2, 0xb4

    if-ge p0, p2, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return p1
.end method

.method public static isBlankVertical(Lmobi/librera/smartreflow/PlatformImage;IIII)Z
    .locals 1

    :goto_0
    if-ge p2, p3, :cond_1

    .line 72
    invoke-interface {p0, p1, p2}, Lmobi/librera/smartreflow/PlatformImage;->isBlackPixel(II)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    add-int/2addr p2, p4

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public static isWhiteHorizontal(Lmobi/librera/smartreflow/PlatformImage;III)Z
    .locals 1

    :goto_0
    if-ge p2, p3, :cond_1

    .line 52
    invoke-static {p0, p2, p1}, Lmobi/librera/smartreflow/ImageUtils;->isBlackPixel(Lmobi/librera/smartreflow/PlatformImage;II)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public static isWhiteVertical(Lmobi/librera/smartreflow/PlatformImage;III)Z
    .locals 1

    :goto_0
    if-ge p2, p3, :cond_1

    .line 61
    invoke-static {p0, p1, p2}, Lmobi/librera/smartreflow/ImageUtils;->isBlackPixel(Lmobi/librera/smartreflow/PlatformImage;II)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public static varargs log([Ljava/lang/Object;)V
    .locals 5

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 128
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p0, v2

    .line 129
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "|"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 131
    :cond_0
    sget-object p0, Lmobi/librera/smartreflow/ImageUtils;->platformLogger:Lmobi/librera/smartreflow/ImageUtils$Logger;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lmobi/librera/smartreflow/ImageUtils$Logger;->log(Ljava/lang/String;)V

    return-void
.end method

.method public static removeWhiteBegin(Lmobi/librera/smartreflow/PlatformImage;Lmobi/librera/smartreflow/model/Rect;)V
    .locals 3

    .line 24
    iget v0, p1, Lmobi/librera/smartreflow/model/Rect;->x1:I

    :goto_0
    iget v1, p1, Lmobi/librera/smartreflow/model/Rect;->x2:I

    if-ge v0, v1, :cond_2

    .line 25
    iget v1, p1, Lmobi/librera/smartreflow/model/Rect;->y1:I

    :goto_1
    iget v2, p1, Lmobi/librera/smartreflow/model/Rect;->y2:I

    if-ge v1, v2, :cond_1

    .line 26
    invoke-static {p0, v0, v1}, Lmobi/librera/smartreflow/ImageUtils;->isBlackPixel(Lmobi/librera/smartreflow/PlatformImage;II)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 27
    iput v0, p1, Lmobi/librera/smartreflow/model/Rect;->x1:I

    return-void

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public static removeWhiteEnd(Lmobi/librera/smartreflow/PlatformImage;Lmobi/librera/smartreflow/model/Rect;)V
    .locals 3

    .line 35
    iget v0, p1, Lmobi/librera/smartreflow/model/Rect;->x2:I

    :goto_0
    iget v1, p1, Lmobi/librera/smartreflow/model/Rect;->x1:I

    if-le v0, v1, :cond_2

    .line 36
    iget v1, p1, Lmobi/librera/smartreflow/model/Rect;->y1:I

    :goto_1
    iget v2, p1, Lmobi/librera/smartreflow/model/Rect;->y2:I

    if-ge v1, v2, :cond_1

    .line 37
    invoke-static {p0, v0, v1}, Lmobi/librera/smartreflow/ImageUtils;->isBlackPixel(Lmobi/librera/smartreflow/PlatformImage;II)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 38
    iput v0, p1, Lmobi/librera/smartreflow/model/Rect;->x2:I

    return-void

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public static setBackgroundColor(Lmobi/librera/smartreflow/PlatformImage;[I)V
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    .line 16
    :goto_0
    invoke-interface {p0}, Lmobi/librera/smartreflow/PlatformImage;->getWidth()I

    move-result v2

    if-ge v1, v2, :cond_1

    move v2, v0

    .line 17
    :goto_1
    invoke-interface {p0}, Lmobi/librera/smartreflow/PlatformImage;->getHeight()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 18
    invoke-interface {p0, v1, v2, p1}, Lmobi/librera/smartreflow/PlatformImage;->setPixel(II[I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static splitHorizontal(Lmobi/librera/smartreflow/PlatformImage;Lmobi/librera/smartreflow/model/Rect;I)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmobi/librera/smartreflow/PlatformImage;",
            "Lmobi/librera/smartreflow/model/Rect;",
            "I)",
            "Ljava/util/List<",
            "Lmobi/librera/smartreflow/model/Rect;",
            ">;"
        }
    .end annotation

    .line 136
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 138
    iget v1, p1, Lmobi/librera/smartreflow/model/Rect;->y1:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    move-object v4, v2

    :goto_0
    iget v5, p1, Lmobi/librera/smartreflow/model/Rect;->y2:I

    if-ge v1, v5, :cond_2

    .line 139
    iget v5, p1, Lmobi/librera/smartreflow/model/Rect;->x1:I

    iget v6, p1, Lmobi/librera/smartreflow/model/Rect;->x2:I

    invoke-static {p0, v1, v5, v6}, Lmobi/librera/smartreflow/ImageUtils;->isWhiteHorizontal(Lmobi/librera/smartreflow/PlatformImage;III)Z

    move-result v5

    if-eqz v3, :cond_0

    if-nez v5, :cond_0

    .line 142
    new-instance v4, Lmobi/librera/smartreflow/model/Line;

    iget v6, p1, Lmobi/librera/smartreflow/model/Rect;->x1:I

    invoke-direct {v4, v6, v1}, Lmobi/librera/smartreflow/model/Line;-><init>(II)V

    :cond_0
    if-eqz v5, :cond_1

    if-nez v3, :cond_1

    .line 145
    iget v3, v4, Lmobi/librera/smartreflow/model/Rect;->y1:I

    sub-int v3, v1, v3

    if-le v3, p2, :cond_1

    .line 146
    iget v3, p1, Lmobi/librera/smartreflow/model/Rect;->x2:I

    iput v3, v4, Lmobi/librera/smartreflow/model/Rect;->x2:I

    .line 147
    iput v1, v4, Lmobi/librera/smartreflow/model/Rect;->y2:I

    .line 148
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v4, v2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    move v3, v5

    goto :goto_0

    :cond_2
    if-eqz v4, :cond_3

    .line 155
    iget p0, p1, Lmobi/librera/smartreflow/model/Rect;->x2:I

    iput p0, v4, Lmobi/librera/smartreflow/model/Rect;->x2:I

    .line 156
    iget p0, p1, Lmobi/librera/smartreflow/model/Rect;->y2:I

    iput p0, v4, Lmobi/librera/smartreflow/model/Rect;->y2:I

    .line 157
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    return-object v0
.end method

.method public static splitVertical(Lmobi/librera/smartreflow/PlatformImage;Lmobi/librera/smartreflow/model/Rect;I)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmobi/librera/smartreflow/PlatformImage;",
            "Lmobi/librera/smartreflow/model/Rect;",
            "I)",
            "Ljava/util/List<",
            "Lmobi/librera/smartreflow/model/Word;",
            ">;"
        }
    .end annotation

    .line 165
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 169
    iget v1, p1, Lmobi/librera/smartreflow/model/Rect;->x1:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    move-object v5, v2

    move v7, v3

    move v6, v4

    :goto_0
    iget v8, p1, Lmobi/librera/smartreflow/model/Rect;->x2:I

    if-ge v1, v8, :cond_3

    .line 170
    iget v8, p1, Lmobi/librera/smartreflow/model/Rect;->y1:I

    iget v9, p1, Lmobi/librera/smartreflow/model/Rect;->y2:I

    invoke-static {p0, v1, v8, v9}, Lmobi/librera/smartreflow/ImageUtils;->isWhiteVertical(Lmobi/librera/smartreflow/PlatformImage;III)Z

    move-result v8

    if-eqz v8, :cond_0

    add-int/2addr v6, v3

    if-ge v6, p2, :cond_0

    goto :goto_1

    :cond_0
    if-eqz v7, :cond_1

    if-nez v8, :cond_1

    .line 181
    new-instance v5, Lmobi/librera/smartreflow/model/Word;

    iget v6, p1, Lmobi/librera/smartreflow/model/Rect;->y1:I

    invoke-direct {v5, v1, v6}, Lmobi/librera/smartreflow/model/Word;-><init>(II)V

    :cond_1
    if-eqz v8, :cond_2

    if-nez v7, :cond_2

    .line 185
    iget v6, p1, Lmobi/librera/smartreflow/model/Rect;->y2:I

    iput v6, v5, Lmobi/librera/smartreflow/model/Word;->y2:I

    .line 186
    iput v1, v5, Lmobi/librera/smartreflow/model/Word;->x2:I

    .line 187
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v5, v2

    :cond_2
    move v6, v4

    move v7, v8

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    if-eqz v5, :cond_4

    .line 194
    iget p0, p1, Lmobi/librera/smartreflow/model/Rect;->y2:I

    iput p0, v5, Lmobi/librera/smartreflow/model/Word;->y2:I

    .line 195
    iget p0, p1, Lmobi/librera/smartreflow/model/Rect;->x2:I

    iput p0, v5, Lmobi/librera/smartreflow/model/Word;->x2:I

    .line 196
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    return-object v0
.end method
