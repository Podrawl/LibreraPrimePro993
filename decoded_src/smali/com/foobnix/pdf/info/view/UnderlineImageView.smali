.class public Lcom/foobnix/pdf/info/view/UnderlineImageView;
.super Landroid/widget/ImageView;
.source "UnderlineImageView.java"


# instance fields
.field dp1:I

.field private isUnderline:Z

.field leftPadding:Z

.field p:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 16
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/foobnix/pdf/info/view/UnderlineImageView;->p:Landroid/graphics/Paint;

    const/4 p1, 0x2

    .line 17
    invoke-static {p1}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result p1

    iput p1, p0, Lcom/foobnix/pdf/info/view/UnderlineImageView;->dp1:I

    const/4 p1, 0x1

    .line 18
    iput-boolean p1, p0, Lcom/foobnix/pdf/info/view/UnderlineImageView;->leftPadding:Z

    const/4 p1, 0x0

    .line 19
    iput-boolean p1, p0, Lcom/foobnix/pdf/info/view/UnderlineImageView;->isUnderline:Z

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 40
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V

    .line 41
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 42
    iget-boolean v0, p0, Lcom/foobnix/pdf/info/view/UnderlineImageView;->isUnderline:Z

    if-eqz v0, :cond_1

    .line 44
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/UnderlineImageView;->p:Landroid/graphics/Paint;

    iget v1, p0, Lcom/foobnix/pdf/info/view/UnderlineImageView;->dp1:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 46
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getTextOrIconColor()I

    move-result v0

    .line 48
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/UnderlineImageView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 50
    iget-boolean v0, p0, Lcom/foobnix/pdf/info/view/UnderlineImageView;->leftPadding:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/foobnix/pdf/info/view/UnderlineImageView;->dp1:I

    mul-int/lit8 v0, v0, 0x2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    int-to-float v2, v0

    .line 51
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/view/UnderlineImageView;->getHeight()I

    move-result v1

    iget v3, p0, Lcom/foobnix/pdf/info/view/UnderlineImageView;->dp1:I

    sub-int/2addr v1, v3

    int-to-float v3, v1

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/view/UnderlineImageView;->getWidth()I

    move-result v1

    sub-int/2addr v1, v0

    int-to-float v4, v1

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/view/UnderlineImageView;->getHeight()I

    move-result v0

    iget v1, p0, Lcom/foobnix/pdf/info/view/UnderlineImageView;->dp1:I

    sub-int/2addr v0, v1

    int-to-float v5, v0

    iget-object v6, p0, Lcom/foobnix/pdf/info/view/UnderlineImageView;->p:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_1

    :cond_1
    move-object v1, p1

    .line 53
    :goto_1
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public setLeftPadding(Z)V
    .locals 0

    .line 30
    iput-boolean p1, p0, Lcom/foobnix/pdf/info/view/UnderlineImageView;->leftPadding:Z

    return-void
.end method

.method public setUnderlineValue(I)V
    .locals 0

    .line 26
    iput p1, p0, Lcom/foobnix/pdf/info/view/UnderlineImageView;->dp1:I

    return-void
.end method

.method public underline(Z)V
    .locals 0

    .line 34
    iput-boolean p1, p0, Lcom/foobnix/pdf/info/view/UnderlineImageView;->isUnderline:Z

    .line 35
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/view/UnderlineImageView;->invalidate()V

    return-void
.end method
