.class public Lcom/foobnix/pdf/info/PageUrl;
.super Ljava/lang/Object;
.source "PageUrl.java"


# instance fields
.field private crop:Z

.field private cutp:I

.field private doText:Z

.field public hash:I

.field private height:I

.field private invert:Z

.field private isDouble:Z

.field private number:I

.field private page:I

.field private path:Ljava/lang/String;

.field private rotate:I

.field public tempWithWatermakr:Z

.field private unic:I

.field private width:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 28
    iput-boolean v0, p0, Lcom/foobnix/pdf/info/PageUrl;->tempWithWatermakr:Z

    const/4 v0, 0x1

    .line 63
    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/PageUrl;->init(Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIIZZIIZ)V
    .locals 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 28
    iput-boolean v0, p0, Lcom/foobnix/pdf/info/PageUrl;->tempWithWatermakr:Z

    .line 44
    iput-object p1, p0, Lcom/foobnix/pdf/info/PageUrl;->path:Ljava/lang/String;

    .line 45
    iput p2, p0, Lcom/foobnix/pdf/info/PageUrl;->page:I

    .line 46
    iput p3, p0, Lcom/foobnix/pdf/info/PageUrl;->width:I

    .line 47
    iput p4, p0, Lcom/foobnix/pdf/info/PageUrl;->number:I

    .line 48
    iput-boolean p5, p0, Lcom/foobnix/pdf/info/PageUrl;->invert:Z

    .line 49
    iput-boolean p6, p0, Lcom/foobnix/pdf/info/PageUrl;->crop:Z

    .line 50
    iput p7, p0, Lcom/foobnix/pdf/info/PageUrl;->rotate:I

    .line 51
    iput p8, p0, Lcom/foobnix/pdf/info/PageUrl;->height:I

    .line 52
    invoke-virtual {p0, p9}, Lcom/foobnix/pdf/info/PageUrl;->init(Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIIZZIZ)V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 28
    iput-boolean v0, p0, Lcom/foobnix/pdf/info/PageUrl;->tempWithWatermakr:Z

    .line 32
    iput-object p1, p0, Lcom/foobnix/pdf/info/PageUrl;->path:Ljava/lang/String;

    .line 33
    iput p2, p0, Lcom/foobnix/pdf/info/PageUrl;->page:I

    .line 34
    iput p3, p0, Lcom/foobnix/pdf/info/PageUrl;->width:I

    .line 35
    iput p4, p0, Lcom/foobnix/pdf/info/PageUrl;->number:I

    .line 36
    iput-boolean p5, p0, Lcom/foobnix/pdf/info/PageUrl;->invert:Z

    .line 37
    iput-boolean p6, p0, Lcom/foobnix/pdf/info/PageUrl;->crop:Z

    .line 38
    iput p7, p0, Lcom/foobnix/pdf/info/PageUrl;->rotate:I

    .line 39
    invoke-virtual {p0, p8}, Lcom/foobnix/pdf/info/PageUrl;->init(Z)V

    return-void
.end method

.method public static build(Ljava/lang/String;III)Lcom/foobnix/pdf/info/PageUrl;
    .locals 4

    .line 97
    new-instance v0, Lcom/foobnix/pdf/info/PageUrl;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/PageUrl;-><init>()V

    .line 98
    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/PageUrl;->setPath(Ljava/lang/String;)V

    .line 99
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppSP;->isCut:Z

    if-eqz v1, :cond_0

    div-int/lit8 v1, p1, 0x2

    goto :goto_0

    :cond_0
    move v1, p1

    :goto_0
    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/PageUrl;->setPage(I)V

    .line 100
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppSP;->isCut:Z

    if-eqz v1, :cond_1

    mul-int/lit8 v1, p2, 0x2

    goto :goto_1

    :cond_1
    move v1, p2

    :goto_1
    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/PageUrl;->setWidth(I)V

    .line 101
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppSP;->isCut:Z

    if-eqz v1, :cond_2

    mul-int/lit8 v1, p3, 0x2

    goto :goto_2

    :cond_2
    move v1, p3

    :goto_2
    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/PageUrl;->setHeight(I)V

    .line 102
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/PageUrl;->setInvert(Z)V

    .line 103
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppSP;->isCrop:Z

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/PageUrl;->setCrop(Z)V

    .line 104
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->rotate:I

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/PageUrl;->setRotate(I)V

    .line 105
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->cutP:I

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/PageUrl;->setCutp(I)V

    .line 107
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppSP;->isCut:Z

    const/4 v3, 0x2

    if-eqz v1, :cond_6

    .line 108
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isCutRTL:Z

    if-eqz v1, :cond_4

    .line 109
    rem-int/lit8 v1, p1, 0x2

    if-nez v1, :cond_3

    move v2, v3

    :cond_3
    invoke-virtual {v0, v2}, Lcom/foobnix/pdf/info/PageUrl;->setNumber(I)V

    goto :goto_4

    .line 111
    :cond_4
    rem-int/lit8 v1, p1, 0x2

    if-nez v1, :cond_5

    goto :goto_3

    :cond_5
    move v2, v3

    :goto_3
    invoke-virtual {v0, v2}, Lcom/foobnix/pdf/info/PageUrl;->setNumber(I)V

    .line 115
    :cond_6
    :goto_4
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppSP;->isDouble:Z

    if-eqz v1, :cond_8

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppSP;->isDoubleCoverAlone:Z

    if-eqz v1, :cond_7

    if-eqz p1, :cond_8

    :cond_7
    mul-int/2addr p1, v3

    .line 116
    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/info/PageUrl;->setPage(I)V

    .line 117
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppSP;->isDouble:Z

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/info/PageUrl;->setDouble(Z)V

    .line 119
    invoke-static {p0}, Lcom/foobnix/pdf/info/ExtUtils;->isTextFomat(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_8

    int-to-double p0, p2

    const-wide v1, 0x3fe6666666666666L    # 0.7

    mul-double/2addr p0, v1

    double-to-int p0, p0

    .line 120
    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/PageUrl;->setWidth(I)V

    int-to-double p0, p3

    mul-double/2addr p0, v1

    double-to-int p0, p0

    .line 121
    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/PageUrl;->setHeight(I)V

    :cond_8
    return-object v0
.end method

.method public static buildSmall(Ljava/lang/String;I)Lcom/foobnix/pdf/info/PageUrl;
    .locals 5

    .line 67
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->coverSmallSize:I

    invoke-static {v0}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v0

    int-to-double v1, v0

    const-wide/high16 v3, 0x3ff8000000000000L    # 1.5

    mul-double/2addr v1, v3

    double-to-int v1, v1

    .line 69
    invoke-static {p0, p1, v0, v1}, Lcom/foobnix/pdf/info/PageUrl;->build(Ljava/lang/String;III)Lcom/foobnix/pdf/info/PageUrl;

    move-result-object p0

    return-object p0
.end method

.method public static fakeToReal(I)I
    .locals 1

    .line 87
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isCut:Z

    if-eqz v0, :cond_0

    .line 88
    div-int/lit8 v0, p0, 0x2

    rem-int/lit8 p0, p0, 0x2

    add-int/2addr v0, p0

    return v0

    .line 90
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isDouble:Z

    if-eqz v0, :cond_1

    mul-int/lit8 p0, p0, 0x2

    :cond_1
    return p0
.end method

.method public static fromString(Ljava/lang/String;)Lcom/foobnix/pdf/info/PageUrl;
    .locals 2

    .line 160
    :try_start_0
    new-instance v0, Lorg/librera/LinkedJSONObject;

    invoke-direct {v0, p0}, Lorg/librera/LinkedJSONObject;-><init>(Ljava/lang/String;)V

    .line 161
    new-instance p0, Lcom/foobnix/pdf/info/PageUrl;

    invoke-direct {p0}, Lcom/foobnix/pdf/info/PageUrl;-><init>()V

    .line 162
    const-string v1, "path"

    invoke-virtual {v0, v1}, Lorg/librera/LinkedJSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/foobnix/pdf/info/PageUrl;->path:Ljava/lang/String;

    .line 163
    const-string v1, "page"

    invoke-virtual {v0, v1}, Lorg/librera/LinkedJSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/foobnix/pdf/info/PageUrl;->page:I

    .line 164
    const-string/jumbo v1, "width"

    invoke-virtual {v0, v1}, Lorg/librera/LinkedJSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/foobnix/pdf/info/PageUrl;->width:I

    .line 165
    const-string v1, "number"

    invoke-virtual {v0, v1}, Lorg/librera/LinkedJSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/foobnix/pdf/info/PageUrl;->number:I

    .line 166
    const-string v1, "rotate"

    invoke-virtual {v0, v1}, Lorg/librera/LinkedJSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/foobnix/pdf/info/PageUrl;->rotate:I

    .line 167
    const-string v1, "invert"

    invoke-virtual {v0, v1}, Lorg/librera/LinkedJSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/foobnix/pdf/info/PageUrl;->invert:Z

    .line 168
    const-string v1, "crop"

    invoke-virtual {v0, v1}, Lorg/librera/LinkedJSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/foobnix/pdf/info/PageUrl;->crop:Z

    .line 169
    const-string v1, "height"

    invoke-virtual {v0, v1}, Lorg/librera/LinkedJSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/foobnix/pdf/info/PageUrl;->height:I

    .line 170
    const-string v1, "unic"

    invoke-virtual {v0, v1}, Lorg/librera/LinkedJSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/foobnix/pdf/info/PageUrl;->unic:I

    .line 171
    const-string v1, "cutp"

    invoke-virtual {v0, v1}, Lorg/librera/LinkedJSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/foobnix/pdf/info/PageUrl;->cutp:I

    .line 172
    const-string v1, "isDouble"

    invoke-virtual {v0, v1}, Lorg/librera/LinkedJSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/foobnix/pdf/info/PageUrl;->isDouble:Z

    .line 173
    const-string v1, "doText"

    invoke-virtual {v0, v1}, Lorg/librera/LinkedJSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/foobnix/pdf/info/PageUrl;->doText:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static realToFake(I)I
    .locals 2

    .line 73
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isCut:Z

    if-eqz v0, :cond_0

    mul-int/lit8 p0, p0, 0x2

    return p0

    .line 76
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isDouble:Z

    if-eqz v0, :cond_2

    .line 77
    div-int/lit8 v0, p0, 0x2

    rem-int/lit8 p0, p0, 0x2

    add-int/2addr v0, p0

    .line 78
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppSP;->isDoubleCoverAlone:Z

    if-eqz v1, :cond_1

    if-nez p0, :cond_1

    add-int/lit8 v0, v0, 0x1

    :cond_1
    return v0

    :cond_2
    return p0
.end method


# virtual methods
.method public getCutp()I
    .locals 1

    .line 247
    iget v0, p0, Lcom/foobnix/pdf/info/PageUrl;->cutp:I

    return v0
.end method

.method public getHeight()I
    .locals 1

    .line 239
    iget v0, p0, Lcom/foobnix/pdf/info/PageUrl;->height:I

    return v0
.end method

.method public getNumber()I
    .locals 1

    .line 207
    iget v0, p0, Lcom/foobnix/pdf/info/PageUrl;->number:I

    return v0
.end method

.method public getPage()I
    .locals 1

    .line 191
    iget v0, p0, Lcom/foobnix/pdf/info/PageUrl;->page:I

    return v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .line 183
    iget-object v0, p0, Lcom/foobnix/pdf/info/PageUrl;->path:Ljava/lang/String;

    return-object v0
.end method

.method public getRotate()I
    .locals 1

    .line 231
    iget v0, p0, Lcom/foobnix/pdf/info/PageUrl;->rotate:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    .line 199
    iget v0, p0, Lcom/foobnix/pdf/info/PageUrl;->width:I

    return v0
.end method

.method public init(Z)V
    .locals 1

    .line 56
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result v0

    iput v0, p0, Lcom/foobnix/pdf/info/PageUrl;->unic:I

    if-eqz p1, :cond_0

    .line 58
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->hash()I

    move-result p1

    iput p1, p0, Lcom/foobnix/pdf/info/PageUrl;->hash:I

    :cond_0
    return-void
.end method

.method public isCrop()Z
    .locals 1

    .line 223
    iget-boolean v0, p0, Lcom/foobnix/pdf/info/PageUrl;->crop:Z

    return v0
.end method

.method public isDoText()Z
    .locals 1

    .line 267
    iget-boolean v0, p0, Lcom/foobnix/pdf/info/PageUrl;->doText:Z

    return v0
.end method

.method public isDouble()Z
    .locals 1

    .line 259
    iget-boolean v0, p0, Lcom/foobnix/pdf/info/PageUrl;->isDouble:Z

    return v0
.end method

.method public isInvert()Z
    .locals 1

    .line 215
    iget-boolean v0, p0, Lcom/foobnix/pdf/info/PageUrl;->invert:Z

    return v0
.end method

.method public setCrop(Z)V
    .locals 0

    .line 227
    iput-boolean p1, p0, Lcom/foobnix/pdf/info/PageUrl;->crop:Z

    return-void
.end method

.method public setCutp(I)V
    .locals 0

    .line 251
    iput p1, p0, Lcom/foobnix/pdf/info/PageUrl;->cutp:I

    return-void
.end method

.method public setDoText(Z)V
    .locals 0

    .line 271
    iput-boolean p1, p0, Lcom/foobnix/pdf/info/PageUrl;->doText:Z

    return-void
.end method

.method public setDouble(Z)V
    .locals 0

    .line 263
    iput-boolean p1, p0, Lcom/foobnix/pdf/info/PageUrl;->isDouble:Z

    return-void
.end method

.method public setHeight(I)V
    .locals 0

    .line 243
    iput p1, p0, Lcom/foobnix/pdf/info/PageUrl;->height:I

    return-void
.end method

.method public setInvert(Z)V
    .locals 0

    .line 219
    iput-boolean p1, p0, Lcom/foobnix/pdf/info/PageUrl;->invert:Z

    return-void
.end method

.method public setNumber(I)V
    .locals 0

    .line 211
    iput p1, p0, Lcom/foobnix/pdf/info/PageUrl;->number:I

    return-void
.end method

.method public setPage(I)V
    .locals 0

    .line 195
    iput p1, p0, Lcom/foobnix/pdf/info/PageUrl;->page:I

    return-void
.end method

.method public setPath(Ljava/lang/String;)V
    .locals 0

    .line 187
    iput-object p1, p0, Lcom/foobnix/pdf/info/PageUrl;->path:Ljava/lang/String;

    return-void
.end method

.method public setRotate(I)V
    .locals 0

    .line 235
    iput p1, p0, Lcom/foobnix/pdf/info/PageUrl;->rotate:I

    return-void
.end method

.method public setUnic(I)V
    .locals 0

    .line 255
    iput p1, p0, Lcom/foobnix/pdf/info/PageUrl;->unic:I

    return-void
.end method

.method public setWidth(I)V
    .locals 0

    .line 203
    iput p1, p0, Lcom/foobnix/pdf/info/PageUrl;->width:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 138
    :try_start_0
    new-instance v0, Lorg/librera/LinkedJSONObject;

    invoke-direct {v0}, Lorg/librera/LinkedJSONObject;-><init>()V

    .line 139
    const-string v1, "path"

    iget-object v2, p0, Lcom/foobnix/pdf/info/PageUrl;->path:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    .line 140
    const-string v1, "page"

    iget v2, p0, Lcom/foobnix/pdf/info/PageUrl;->page:I

    invoke-virtual {v0, v1, v2}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;I)Lorg/librera/LinkedJSONObject;

    .line 141
    const-string/jumbo v1, "width"

    iget v2, p0, Lcom/foobnix/pdf/info/PageUrl;->width:I

    invoke-virtual {v0, v1, v2}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;I)Lorg/librera/LinkedJSONObject;

    .line 142
    const-string v1, "number"

    iget v2, p0, Lcom/foobnix/pdf/info/PageUrl;->number:I

    invoke-virtual {v0, v1, v2}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;I)Lorg/librera/LinkedJSONObject;

    .line 143
    const-string v1, "rotate"

    iget v2, p0, Lcom/foobnix/pdf/info/PageUrl;->rotate:I

    invoke-virtual {v0, v1, v2}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;I)Lorg/librera/LinkedJSONObject;

    .line 144
    const-string v1, "invert"

    iget-boolean v2, p0, Lcom/foobnix/pdf/info/PageUrl;->invert:Z

    invoke-virtual {v0, v1, v2}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Z)Lorg/librera/LinkedJSONObject;

    .line 145
    const-string v1, "crop"

    iget-boolean v2, p0, Lcom/foobnix/pdf/info/PageUrl;->crop:Z

    invoke-virtual {v0, v1, v2}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Z)Lorg/librera/LinkedJSONObject;

    .line 146
    const-string v1, "height"

    iget v2, p0, Lcom/foobnix/pdf/info/PageUrl;->height:I

    invoke-virtual {v0, v1, v2}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;I)Lorg/librera/LinkedJSONObject;

    .line 147
    const-string v1, "unic"

    iget v2, p0, Lcom/foobnix/pdf/info/PageUrl;->unic:I

    invoke-virtual {v0, v1, v2}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;I)Lorg/librera/LinkedJSONObject;

    .line 148
    const-string v1, "cutp"

    iget v2, p0, Lcom/foobnix/pdf/info/PageUrl;->cutp:I

    invoke-virtual {v0, v1, v2}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;I)Lorg/librera/LinkedJSONObject;

    .line 149
    const-string v1, "hash"

    iget v2, p0, Lcom/foobnix/pdf/info/PageUrl;->hash:I

    invoke-virtual {v0, v1, v2}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;I)Lorg/librera/LinkedJSONObject;

    .line 150
    const-string v1, "isDouble"

    iget-boolean v2, p0, Lcom/foobnix/pdf/info/PageUrl;->isDouble:Z

    invoke-virtual {v0, v1, v2}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Z)Lorg/librera/LinkedJSONObject;

    .line 151
    const-string v1, "doText"

    iget-boolean v2, p0, Lcom/foobnix/pdf/info/PageUrl;->doText:Z

    invoke-virtual {v0, v1, v2}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Z)Lorg/librera/LinkedJSONObject;

    .line 152
    invoke-virtual {v0}, Lorg/librera/LinkedJSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 154
    :catch_0
    const-string v0, ""

    return-object v0
.end method
