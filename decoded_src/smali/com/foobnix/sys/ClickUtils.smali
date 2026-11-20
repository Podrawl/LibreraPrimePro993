.class public Lcom/foobnix/sys/ClickUtils;
.super Ljava/lang/Object;
.source "ClickUtils.java"


# instance fields
.field private HEIGHT_Y:I

.field private WIDHT_X:I

.field private border_side:F

.field private border_top:F


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 9
    iput v0, p0, Lcom/foobnix/sys/ClickUtils;->border_side:F

    .line 10
    iput v0, p0, Lcom/foobnix/sys/ClickUtils;->border_top:F

    .line 13
    invoke-virtual {p0}, Lcom/foobnix/sys/ClickUtils;->init()V

    return-void
.end method


# virtual methods
.method public init()V
    .locals 2

    .line 17
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result v0

    iput v0, p0, Lcom/foobnix/sys/ClickUtils;->WIDHT_X:I

    .line 18
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result v0

    iput v0, p0, Lcom/foobnix/sys/ClickUtils;->HEIGHT_Y:I

    .line 20
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x64

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->tapzoneSize:I

    mul-int/2addr v0, v1

    int-to-float v0, v0

    iput v0, p0, Lcom/foobnix/sys/ClickUtils;->border_side:F

    .line 21
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x64

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->tapzoneSize:I

    mul-int/2addr v0, v1

    int-to-float v0, v0

    iput v0, p0, Lcom/foobnix/sys/ClickUtils;->border_top:F

    return-void
.end method

.method public initMusician()V
    .locals 4

    .line 26
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result v0

    iput v0, p0, Lcom/foobnix/sys/ClickUtils;->WIDHT_X:I

    .line 27
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result v0

    iput v0, p0, Lcom/foobnix/sys/ClickUtils;->HEIGHT_Y:I

    .line 28
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppSP;->readingMode:I

    const/4 v1, 0x0

    const/4 v2, 0x3

    if-ne v0, v2, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x64

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppState;->tapzoneSize:I

    mul-int/2addr v0, v3

    int-to-float v0, v0

    :goto_0
    iput v0, p0, Lcom/foobnix/sys/ClickUtils;->border_side:F

    .line 29
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppSP;->readingMode:I

    if-ne v0, v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x64

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->tapzoneSize:I

    mul-int/2addr v0, v1

    int-to-float v1, v0

    :goto_1
    iput v1, p0, Lcom/foobnix/sys/ClickUtils;->border_top:F

    return-void
.end method

.method public isClickBottom(FF)Z
    .locals 1

    .line 44
    iget p1, p0, Lcom/foobnix/sys/ClickUtils;->HEIGHT_Y:I

    int-to-float p1, p1

    iget v0, p0, Lcom/foobnix/sys/ClickUtils;->border_top:F

    sub-float/2addr p1, v0

    cmpl-float p1, p2, p1

    if-lez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public isClickCenter(FF)Z
    .locals 4

    .line 33
    iget v0, p0, Lcom/foobnix/sys/ClickUtils;->border_side:F

    cmpg-float v1, v0, p1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-gez v1, :cond_0

    iget v1, p0, Lcom/foobnix/sys/ClickUtils;->WIDHT_X:I

    int-to-float v1, v1

    sub-float/2addr v1, v0

    cmpg-float p1, p1, v1

    if-gez p1, :cond_0

    move p1, v2

    goto :goto_0

    :cond_0
    move p1, v3

    .line 34
    :goto_0
    iget v0, p0, Lcom/foobnix/sys/ClickUtils;->border_top:F

    cmpg-float v1, v0, p2

    if-gez v1, :cond_1

    iget v1, p0, Lcom/foobnix/sys/ClickUtils;->HEIGHT_Y:I

    int-to-float v1, v1

    sub-float/2addr v1, v0

    cmpg-float p2, p2, v1

    if-gez p2, :cond_1

    move p2, v2

    goto :goto_1

    :cond_1
    move p2, v3

    :goto_1
    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    return v2

    :cond_2
    return v3
.end method

.method public isClickLeft(FF)Z
    .locals 0

    .line 48
    iget p2, p0, Lcom/foobnix/sys/ClickUtils;->border_side:F

    cmpg-float p1, p1, p2

    if-gez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public isClickRight(FF)Z
    .locals 1

    .line 52
    iget p2, p0, Lcom/foobnix/sys/ClickUtils;->WIDHT_X:I

    int-to-float p2, p2

    iget v0, p0, Lcom/foobnix/sys/ClickUtils;->border_side:F

    sub-float/2addr p2, v0

    cmpl-float p1, p1, p2

    if-lez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public isClickTop(FF)Z
    .locals 0

    .line 40
    iget p1, p0, Lcom/foobnix/sys/ClickUtils;->border_top:F

    cmpg-float p1, p2, p1

    if-gez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
