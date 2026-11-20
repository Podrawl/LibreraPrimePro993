.class public Lcom/foobnix/pdf/SlidingTabStrip;
.super Landroid/widget/LinearLayout;
.source "SlidingTabStrip.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/foobnix/pdf/SlidingTabStrip$SimpleTabColorizer;
    }
.end annotation


# static fields
.field private static final DEFAULT_BOTTOM_BORDER_COLOR_ALPHA:I = 0x14

.field private static final DEFAULT_BOTTOM_BORDER_THICKNESS_DIPS:I = 0x0

.field private static final DEFAULT_DIVIDER_COLOR_ALPHA:I = 0x1a

.field private static final DEFAULT_DIVIDER_HEIGHT:F = 1.0f

.field private static final DEFAULT_DIVIDER_THICKNESS_DIPS:I = 0x1

.field private static final DEFAULT_SELECTED_INDICATOR_COLOR:I = 0x0

.field private static final SELECTED_INDICATOR_THICKNESS_DIPS:I = 0x3


# instance fields
.field private final mBottomBorderPaint:Landroid/graphics/Paint;

.field private final mBottomBorderThickness:I

.field private mCustomTabColorizer:Lcom/foobnix/pdf/SlidingTabLayout$TabColorizer;

.field private final mDefaultBottomBorderColor:I

.field private final mDefaultTabColorizer:Lcom/foobnix/pdf/SlidingTabStrip$SimpleTabColorizer;

.field private final mDividerHeight:F

.field private final mDividerPaint:Landroid/graphics/Paint;

.field private final mSelectedIndicatorPaint:Landroid/graphics/Paint;

.field private final mSelectedIndicatorThickness:I

.field private mSelectedPosition:I

.field private mSelectionOffset:F


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 59
    invoke-direct {p0, p1, v0}, Lcom/foobnix/pdf/SlidingTabStrip;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4

    .line 63
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 64
    invoke-virtual {p0, p2}, Lcom/foobnix/pdf/SlidingTabStrip;->setWillNotDraw(Z)V

    .line 66
    invoke-virtual {p0}, Lcom/foobnix/pdf/SlidingTabStrip;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 68
    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    .line 69
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    const v2, 0x1010030

    const/4 v3, 0x1

    invoke-virtual {p1, v2, v1, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 70
    iget p1, v1, Landroid/util/TypedValue;->data:I

    const/16 v1, 0x14

    .line 72
    invoke-static {p1, v1}, Lcom/foobnix/pdf/SlidingTabStrip;->setColorAlpha(II)I

    move-result v1

    iput v1, p0, Lcom/foobnix/pdf/SlidingTabStrip;->mDefaultBottomBorderColor:I

    .line 74
    new-instance v2, Lcom/foobnix/pdf/SlidingTabStrip$SimpleTabColorizer;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/foobnix/pdf/SlidingTabStrip$SimpleTabColorizer;-><init>(Lcom/foobnix/pdf/SlidingTabStrip-IA;)V

    iput-object v2, p0, Lcom/foobnix/pdf/SlidingTabStrip;->mDefaultTabColorizer:Lcom/foobnix/pdf/SlidingTabStrip$SimpleTabColorizer;

    .line 75
    filled-new-array {p2}, [I

    move-result-object p2

    invoke-virtual {v2, p2}, Lcom/foobnix/pdf/SlidingTabStrip$SimpleTabColorizer;->setIndicatorColors([I)V

    const/16 p2, 0x1a

    .line 76
    invoke-static {p1, p2}, Lcom/foobnix/pdf/SlidingTabStrip;->setColorAlpha(II)I

    move-result p1

    filled-new-array {p1}, [I

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/foobnix/pdf/SlidingTabStrip$SimpleTabColorizer;->setDividerColors([I)V

    const/4 p1, 0x0

    mul-float/2addr p1, v0

    float-to-int p1, p1

    .line 78
    iput p1, p0, Lcom/foobnix/pdf/SlidingTabStrip;->mBottomBorderThickness:I

    .line 79
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/foobnix/pdf/SlidingTabStrip;->mBottomBorderPaint:Landroid/graphics/Paint;

    .line 80
    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 p1, 0x40400000    # 3.0f

    mul-float/2addr p1, v0

    float-to-int p1, p1

    .line 82
    iput p1, p0, Lcom/foobnix/pdf/SlidingTabStrip;->mSelectedIndicatorThickness:I

    .line 83
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/foobnix/pdf/SlidingTabStrip;->mSelectedIndicatorPaint:Landroid/graphics/Paint;

    const/high16 p1, 0x3f800000    # 1.0f

    .line 85
    iput p1, p0, Lcom/foobnix/pdf/SlidingTabStrip;->mDividerHeight:F

    .line 86
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/foobnix/pdf/SlidingTabStrip;->mDividerPaint:Landroid/graphics/Paint;

    mul-float/2addr v0, p1

    float-to-int p1, v0

    int-to-float p1, p1

    .line 87
    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method

.method private static blendColors(IIF)I
    .locals 4

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p2

    .line 180
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p2

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    .line 181
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p2

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    .line 182
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr p0, p2

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, v0

    add-float/2addr p0, p1

    float-to-int p1, v1

    float-to-int p2, v2

    float-to-int p0, p0

    .line 183
    invoke-static {p1, p2, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method private static setColorAlpha(II)I
    .locals 2

    .line 168
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    invoke-static {p1, v0, v1, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 18

    move-object/from16 v0, p0

    .line 117
    invoke-virtual {v0}, Lcom/foobnix/pdf/SlidingTabStrip;->getHeight()I

    move-result v1

    .line 118
    invoke-virtual {v0}, Lcom/foobnix/pdf/SlidingTabStrip;->getChildCount()I

    move-result v2

    .line 119
    iget v3, v0, Lcom/foobnix/pdf/SlidingTabStrip;->mDividerHeight:F

    const/4 v4, 0x0

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v3, v5}, Ljava/lang/Math;->min(FF)F

    move-result v3

    int-to-float v10, v1

    mul-float/2addr v3, v10

    float-to-int v3, v3

    .line 120
    iget-object v6, v0, Lcom/foobnix/pdf/SlidingTabStrip;->mCustomTabColorizer:Lcom/foobnix/pdf/SlidingTabLayout$TabColorizer;

    if-eqz v6, :cond_0

    goto :goto_0

    :cond_0
    iget-object v6, v0, Lcom/foobnix/pdf/SlidingTabStrip;->mDefaultTabColorizer:Lcom/foobnix/pdf/SlidingTabStrip$SimpleTabColorizer;

    :goto_0
    sub-int v7, v1, v3

    .line 123
    div-int/lit8 v7, v7, 0x2

    const/4 v8, 0x0

    :goto_1
    add-int/lit8 v9, v2, -0x1

    if-ge v8, v9, :cond_2

    .line 125
    invoke-virtual {v0, v8}, Lcom/foobnix/pdf/SlidingTabStrip;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    if-nez v9, :cond_1

    goto :goto_2

    .line 129
    :cond_1
    iget-object v11, v0, Lcom/foobnix/pdf/SlidingTabStrip;->mDividerPaint:Landroid/graphics/Paint;

    invoke-interface {v6, v8}, Lcom/foobnix/pdf/SlidingTabLayout$TabColorizer;->getDividerColor(I)I

    move-result v12

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 130
    invoke-virtual {v9}, Landroid/view/View;->getRight()I

    move-result v11

    int-to-float v13, v11

    int-to-float v14, v7

    invoke-virtual {v9}, Landroid/view/View;->getRight()I

    move-result v9

    int-to-float v15, v9

    add-int v9, v7, v3

    int-to-float v9, v9

    iget-object v11, v0, Lcom/foobnix/pdf/SlidingTabStrip;->mDividerPaint:Landroid/graphics/Paint;

    move-object/from16 v12, p1

    move/from16 v16, v9

    move-object/from16 v17, v11

    invoke-virtual/range {v12 .. v17}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :goto_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_2
    if-lez v2, :cond_5

    .line 135
    iget v2, v0, Lcom/foobnix/pdf/SlidingTabStrip;->mSelectedPosition:I

    invoke-virtual {v0, v2}, Lcom/foobnix/pdf/SlidingTabStrip;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 136
    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v3

    .line 137
    invoke-virtual {v2}, Landroid/view/View;->getRight()I

    move-result v2

    .line 138
    iget v7, v0, Lcom/foobnix/pdf/SlidingTabStrip;->mSelectedPosition:I

    invoke-interface {v6, v7}, Lcom/foobnix/pdf/SlidingTabLayout$TabColorizer;->getIndicatorColor(I)I

    move-result v7

    .line 140
    iget v8, v0, Lcom/foobnix/pdf/SlidingTabStrip;->mSelectionOffset:F

    cmpl-float v4, v8, v4

    if-lez v4, :cond_4

    iget v4, v0, Lcom/foobnix/pdf/SlidingTabStrip;->mSelectedPosition:I

    invoke-virtual {v0}, Lcom/foobnix/pdf/SlidingTabStrip;->getChildCount()I

    move-result v8

    add-int/lit8 v8, v8, -0x1

    if-ge v4, v8, :cond_4

    .line 141
    iget v4, v0, Lcom/foobnix/pdf/SlidingTabStrip;->mSelectedPosition:I

    add-int/lit8 v4, v4, 0x1

    invoke-interface {v6, v4}, Lcom/foobnix/pdf/SlidingTabLayout$TabColorizer;->getIndicatorColor(I)I

    move-result v4

    if-eq v7, v4, :cond_3

    .line 143
    iget v6, v0, Lcom/foobnix/pdf/SlidingTabStrip;->mSelectionOffset:F

    invoke-static {v4, v7, v6}, Lcom/foobnix/pdf/SlidingTabStrip;->blendColors(IIF)I

    move-result v4

    move v7, v4

    .line 147
    :cond_3
    iget v4, v0, Lcom/foobnix/pdf/SlidingTabStrip;->mSelectedPosition:I

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v0, v4}, Lcom/foobnix/pdf/SlidingTabStrip;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 148
    iget v6, v0, Lcom/foobnix/pdf/SlidingTabStrip;->mSelectionOffset:F

    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v6, v8

    iget v8, v0, Lcom/foobnix/pdf/SlidingTabStrip;->mSelectionOffset:F

    sub-float v9, v5, v8

    int-to-float v3, v3

    mul-float/2addr v9, v3

    add-float/2addr v6, v9

    float-to-int v3, v6

    .line 149
    invoke-virtual {v4}, Landroid/view/View;->getRight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v8, v4

    iget v4, v0, Lcom/foobnix/pdf/SlidingTabStrip;->mSelectionOffset:F

    sub-float/2addr v5, v4

    int-to-float v2, v2

    mul-float/2addr v5, v2

    add-float/2addr v8, v5

    float-to-int v2, v8

    .line 152
    :cond_4
    iget-object v4, v0, Lcom/foobnix/pdf/SlidingTabStrip;->mSelectedIndicatorPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v7, v3

    .line 154
    iget v3, v0, Lcom/foobnix/pdf/SlidingTabStrip;->mSelectedIndicatorThickness:I

    sub-int v3, v1, v3

    int-to-float v8, v3

    int-to-float v9, v2

    iget-object v11, v0, Lcom/foobnix/pdf/SlidingTabStrip;->mSelectedIndicatorPaint:Landroid/graphics/Paint;

    move-object/from16 v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 158
    :cond_5
    iget v2, v0, Lcom/foobnix/pdf/SlidingTabStrip;->mBottomBorderThickness:I

    sub-int/2addr v1, v2

    int-to-float v8, v1

    invoke-virtual {v0}, Lcom/foobnix/pdf/SlidingTabStrip;->getWidth()I

    move-result v1

    int-to-float v9, v1

    iget-object v11, v0, Lcom/foobnix/pdf/SlidingTabStrip;->mBottomBorderPaint:Landroid/graphics/Paint;

    const/4 v7, 0x0

    move-object/from16 v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method onViewPagerPageChanged(IF)V
    .locals 0

    .line 110
    iput p1, p0, Lcom/foobnix/pdf/SlidingTabStrip;->mSelectedPosition:I

    .line 111
    iput p2, p0, Lcom/foobnix/pdf/SlidingTabStrip;->mSelectionOffset:F

    .line 112
    invoke-virtual {p0}, Lcom/foobnix/pdf/SlidingTabStrip;->invalidate()V

    return-void
.end method

.method setCustomTabColorizer(Lcom/foobnix/pdf/SlidingTabLayout$TabColorizer;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lcom/foobnix/pdf/SlidingTabStrip;->mCustomTabColorizer:Lcom/foobnix/pdf/SlidingTabLayout$TabColorizer;

    .line 92
    invoke-virtual {p0}, Lcom/foobnix/pdf/SlidingTabStrip;->invalidate()V

    return-void
.end method

.method varargs setDividerColors([I)V
    .locals 1

    const/4 v0, 0x0

    .line 104
    iput-object v0, p0, Lcom/foobnix/pdf/SlidingTabStrip;->mCustomTabColorizer:Lcom/foobnix/pdf/SlidingTabLayout$TabColorizer;

    .line 105
    iget-object v0, p0, Lcom/foobnix/pdf/SlidingTabStrip;->mDefaultTabColorizer:Lcom/foobnix/pdf/SlidingTabStrip$SimpleTabColorizer;

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/SlidingTabStrip$SimpleTabColorizer;->setDividerColors([I)V

    .line 106
    invoke-virtual {p0}, Lcom/foobnix/pdf/SlidingTabStrip;->invalidate()V

    return-void
.end method

.method varargs setSelectedIndicatorColors([I)V
    .locals 1

    const/4 v0, 0x0

    .line 97
    iput-object v0, p0, Lcom/foobnix/pdf/SlidingTabStrip;->mCustomTabColorizer:Lcom/foobnix/pdf/SlidingTabLayout$TabColorizer;

    .line 98
    iget-object v0, p0, Lcom/foobnix/pdf/SlidingTabStrip;->mDefaultTabColorizer:Lcom/foobnix/pdf/SlidingTabStrip$SimpleTabColorizer;

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/SlidingTabStrip$SimpleTabColorizer;->setIndicatorColors([I)V

    .line 99
    invoke-virtual {p0}, Lcom/foobnix/pdf/SlidingTabStrip;->invalidate()V

    return-void
.end method
