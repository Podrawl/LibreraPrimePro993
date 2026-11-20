.class public Lcom/foobnix/pdf/info/TintUtil;
.super Ljava/lang/Object;
.source "TintUtil.java"


# static fields
.field public static COLOR_ORANGE:I

.field public static COLOR_TINT_GRAY:I

.field public static final RADIUS:I

.field public static final STROKE:I

.field public static cloudSyncColor:I

.field public static color:I

.field public static colorSecondTab:I

.field private static drawableFill:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/drawable/GradientDrawable;",
            ">;"
        }
    .end annotation
.end field

.field private static drawables:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field private static drawables1:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field public static itAlpha:I

.field static random:Ljava/util/Random;

.field public static starColorEmpty:I

.field public static starColorFull:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x2

    .line 34
    invoke-static {v0}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v0

    sput v0, Lcom/foobnix/pdf/info/TintUtil;->RADIUS:I

    const/4 v0, 0x1

    .line 35
    invoke-static {v0}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v0

    sput v0, Lcom/foobnix/pdf/info/TintUtil;->STROKE:I

    const/16 v0, 0xf5

    .line 36
    sput v0, Lcom/foobnix/pdf/info/TintUtil;->itAlpha:I

    .line 37
    const-string v0, "#ddffffff"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/foobnix/pdf/info/TintUtil;->colorSecondTab:I

    .line 38
    const-string v0, "#66bb6a"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/foobnix/pdf/info/TintUtil;->cloudSyncColor:I

    .line 39
    sget-object v0, Lcom/foobnix/model/AppState;->STYLE_COLORS:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/foobnix/pdf/info/TintUtil;->color:I

    .line 40
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/TintUtil;->drawables:Ljava/util/List;

    .line 41
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/TintUtil;->drawableFill:Ljava/util/List;

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/TintUtil;->drawables1:Ljava/util/List;

    .line 44
    const-string v0, "#009688"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/foobnix/pdf/info/TintUtil;->COLOR_TINT_GRAY:I

    .line 45
    const-string v0, "#FF8C00"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/foobnix/pdf/info/TintUtil;->COLOR_ORANGE:I

    .line 61
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/TintUtil;->random:Ljava/util/Random;

    .line 335
    const-string v0, "#eeFFFFFF"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/foobnix/pdf/info/TintUtil;->starColorEmpty:I

    .line 336
    const-string v0, "#eeFFFF00"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/foobnix/pdf/info/TintUtil;->starColorFull:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 2

    .line 154
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 155
    sget-object v0, Lcom/foobnix/pdf/info/TintUtil;->drawables:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 156
    sget-object v0, Lcom/foobnix/pdf/info/TintUtil;->drawables:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 158
    :cond_0
    instance-of v0, p0, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v0, :cond_1

    .line 160
    check-cast p0, Landroid/graphics/drawable/GradientDrawable;

    sget v0, Lcom/foobnix/pdf/info/TintUtil;->STROKE:I

    sget v1, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-virtual {p0, v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 161
    sget v0, Lcom/foobnix/pdf/info/TintUtil;->RADIUS:I

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-void

    .line 163
    :cond_1
    sget v0, Lcom/foobnix/pdf/info/TintUtil;->color:I

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p0, v0, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    return-void
.end method

.method public static addGradiendDrawableFill(Landroid/graphics/drawable/GradientDrawable;)V
    .locals 1

    .line 102
    invoke-virtual {p0}, Landroid/graphics/drawable/GradientDrawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    check-cast p0, Landroid/graphics/drawable/GradientDrawable;

    .line 103
    sget-object v0, Lcom/foobnix/pdf/info/TintUtil;->drawableFill:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 104
    sget-object v0, Lcom/foobnix/pdf/info/TintUtil;->drawableFill:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 107
    :cond_0
    sget v0, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-virtual {p0, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 108
    sget v0, Lcom/foobnix/pdf/info/TintUtil;->RADIUS:I

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-void
.end method

.method public static addTingBg(Landroid/view/View;)V
    .locals 1

    .line 187
    sget-object v0, Lcom/foobnix/pdf/info/TintUtil;->drawables1:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 188
    sget-object v0, Lcom/foobnix/pdf/info/TintUtil;->drawables1:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 190
    :cond_0
    invoke-static {p0}, Lcom/foobnix/pdf/info/TintUtil;->setTintBg(Landroid/view/View;)V

    return-void
.end method

.method public static clean()V
    .locals 1

    .line 98
    sget-object v0, Lcom/foobnix/pdf/info/TintUtil;->drawables:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public static drawStar(Landroid/widget/ImageView;Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 340
    sget p1, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_49_star:I

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 341
    sget p1, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {p0, p1}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    return-void

    .line 343
    :cond_0
    sget p1, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_50_star_empty:I

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 344
    sget p1, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {p0, p1}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    return-void
.end method

.method public static getColorInDayNighth()I
    .locals 2

    .line 48
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->appTheme:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/high16 v0, -0x1000000

    return v0

    .line 51
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->appTheme:I

    if-nez v0, :cond_1

    sget v0, Lcom/foobnix/pdf/info/TintUtil;->color:I

    return v0

    :cond_1
    const v0, -0x333334

    return v0
.end method

.method public static getColorInDayNighthBook()I
    .locals 2

    .line 55
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->appTheme:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/high16 v0, -0x1000000

    return v0

    .line 58
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-eqz v0, :cond_1

    sget v0, Lcom/foobnix/pdf/info/TintUtil;->color:I

    return v0

    :cond_1
    const v0, -0x333334

    return v0
.end method

.method public static getStatusBarColor()I
    .locals 1

    .line 84
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->statusBarColorDay:I

    return v0

    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->statusBarColorNight:I

    return v0
.end method

.method public static grayScaleImageView(Landroid/widget/ImageView;)V
    .locals 2

    .line 329
    new-instance v0, Landroid/graphics/ColorMatrix;

    invoke-direct {v0}, Landroid/graphics/ColorMatrix;-><init>()V

    const/4 v1, 0x0

    .line 330
    invoke-virtual {v0, v1}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 331
    new-instance v1, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v1, v0}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    .line 332
    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    return-void
.end method

.method public static init()V
    .locals 1

    .line 94
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->tintColor:I

    sput v0, Lcom/foobnix/pdf/info/TintUtil;->color:I

    return-void
.end method

.method public static randomColor()I
    .locals 5

    .line 64
    sget-object v0, Lcom/foobnix/pdf/info/TintUtil;->random:Ljava/util/Random;

    const/16 v1, 0x168

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    int-to-float v0, v0

    sget-object v1, Lcom/foobnix/pdf/info/TintUtil;->random:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextFloat()F

    move-result v1

    sget-object v2, Lcom/foobnix/pdf/info/TintUtil;->random:Ljava/util/Random;

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x40400000    # 3.0f

    add-float/2addr v2, v3

    const/high16 v3, 0x41200000    # 10.0f

    div-float/2addr v2, v3

    const/4 v3, 0x3

    new-array v3, v3, [F

    const/4 v4, 0x0

    aput v0, v3, v4

    const/4 v0, 0x1

    aput v1, v3, v0

    const/4 v0, 0x2

    aput v2, v3, v0

    invoke-static {v3}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0

    return v0
.end method

.method public static randomColor(I)I
    .locals 12

    .line 69
    const-string v0, "randomColor"

    .line 0
    const-string v1, ""

    const/4 v2, 0x4

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x3

    const/4 v6, 0x2

    .line 69
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v0, v7}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 70
    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    .line 71
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 72
    invoke-virtual {v1, v4, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v7

    const/high16 v8, 0x43b40000    # 360.0f

    mul-float/2addr v7, v8

    const/high16 v8, 0x42c80000    # 100.0f

    div-float/2addr v7, v8

    .line 73
    invoke-virtual {v1, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v9

    div-float/2addr v9, v8

    .line 74
    invoke-virtual {v1, v6, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    div-float/2addr v1, v8

    .line 76
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    filled-new-array {p0, v8, v10, v11}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    const p0, 0x3dcccccd    # 0.1f

    .line 77
    invoke-static {p0, v1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-static {p0, v0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    new-array v0, v5, [F

    aput v7, v0, v4

    aput v9, v0, v3

    aput p0, v0, v6

    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 79
    :catch_0
    new-instance p0, Ljava/util/Random;

    invoke-direct {p0}, Ljava/util/Random;-><init>()V

    const/16 v0, 0x168

    invoke-virtual {p0, v0}, Ljava/util/Random;->nextInt(I)I

    move-result p0

    int-to-float p0, p0

    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v0

    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40400000    # 3.0f

    add-float/2addr v1, v2

    const/high16 v2, 0x41200000    # 10.0f

    div-float/2addr v1, v2

    new-array v2, v5, [F

    aput p0, v2, v4

    aput v0, v2, v3

    aput v1, v2, v6

    invoke-static {v2}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result p0

    return p0
.end method

.method public static setBackgroundFillColor(Landroid/view/View;I)V
    .locals 0

    .line 114
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    check-cast p0, Landroid/graphics/drawable/GradientDrawable;

    .line 115
    invoke-virtual {p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 116
    sget p1, Lcom/foobnix/pdf/info/TintUtil;->RADIUS:I

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const/4 p1, 0x0

    .line 118
    new-array p1, p1, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public static setBackgroundFillColorBottomRight(Landroid/view/View;I)V
    .locals 5

    .line 124
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    check-cast p0, Landroid/graphics/drawable/GradientDrawable;

    .line 125
    invoke-virtual {p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 126
    sget p1, Lcom/foobnix/pdf/info/TintUtil;->RADIUS:I

    mul-int/lit8 v0, p1, 0x2

    int-to-float v0, v0

    const/4 v1, 0x2

    mul-int/2addr p1, v1

    int-to-float p1, p1

    const/16 v2, 0x8

    new-array v2, v2, [F

    const/4 v3, 0x0

    const/4 v4, 0x0

    aput v4, v2, v3

    const/4 v3, 0x1

    aput v4, v2, v3

    aput v4, v2, v1

    const/4 v1, 0x3

    aput v4, v2, v1

    const/4 v1, 0x4

    aput v0, v2, v1

    const/4 v0, 0x5

    aput p1, v2, v0

    const/4 p1, 0x6

    aput v4, v2, p1

    const/4 p1, 0x7

    aput v4, v2, p1

    invoke-virtual {p0, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    return-void
.end method

.method public static setDrawableTint(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 178
    :try_start_0
    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p0, p1, v0}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 180
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-object p0
.end method

.method public static setDrawableTint(Landroid/graphics/drawable/Drawable;II)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 169
    :try_start_0
    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p0, p1, v0}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 170
    invoke-virtual {p0, p2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p1

    const/4 p2, 0x0

    .line 172
    new-array p2, p2, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-object p0
.end method

.method public static setNoTintImage(Landroid/widget/ImageView;)Landroid/widget/ImageView;
    .locals 1

    const/4 v0, 0x0

    .line 223
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    return-object p0
.end method

.method public static setStatusBarColor(Landroid/app/Activity;)V
    .locals 1

    .line 320
    sget v0, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {p0, v0}, Lcom/foobnix/pdf/info/TintUtil;->setStatusBarColor(Landroid/app/Activity;I)V

    return-void
.end method

.method public static setStatusBarColor(Landroid/app/Activity;I)V
    .locals 0

    return-void
.end method

.method public static setStrokeColor(Landroid/view/View;I)V
    .locals 1

    .line 130
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    check-cast p0, Landroid/graphics/drawable/GradientDrawable;

    .line 131
    sget v0, Lcom/foobnix/pdf/info/TintUtil;->STROKE:I

    invoke-virtual {p0, v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 132
    sget p1, Lcom/foobnix/pdf/info/TintUtil;->RADIUS:I

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-void
.end method

.method public static setStrokeColorWithDash(Landroid/view/View;I)Landroid/graphics/drawable/GradientDrawable;
    .locals 3

    .line 136
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    check-cast p0, Landroid/graphics/drawable/GradientDrawable;

    .line 137
    sget v0, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v1, Lcom/foobnix/android/utils/Dips;->DP_6:I

    int-to-float v1, v1

    sget v2, Lcom/foobnix/android/utils/Dips;->DP_6:I

    int-to-float v2, v2

    invoke-virtual {p0, v0, p1, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(IIFF)V

    .line 138
    sget p1, Lcom/foobnix/pdf/info/TintUtil;->RADIUS:I

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object p0
.end method

.method public static setTintBg(Landroid/view/View;)V
    .locals 2

    if-eqz p0, :cond_1

    .line 281
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 284
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    sget v0, Lcom/foobnix/pdf/info/TintUtil;->color:I

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p0, v0, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static setTintBgOld(Landroid/view/View;)V
    .locals 7

    if-eqz p0, :cond_1

    .line 290
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 293
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/TintUtil;->color:I

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 295
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 297
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 298
    sget v2, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 299
    sget v2, Lcom/foobnix/pdf/info/TintUtil;->itAlpha:I

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setAlpha(I)V

    .line 300
    sget v2, Lcom/foobnix/pdf/info/TintUtil;->RADIUS:I

    int-to-float v3, v2

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 301
    sget v3, Lcom/foobnix/pdf/info/TintUtil;->STROKE:I

    const-string v4, "#eeffffff"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v1, v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 303
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 304
    sget v6, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v6, 0xc8

    .line 305
    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setAlpha(I)V

    int-to-float v2, v2

    .line 306
    invoke-virtual {v5, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 307
    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v5, v3, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const v2, 0x10100a7

    .line 309
    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {v0, v2, v5}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const/4 v2, 0x0

    .line 310
    new-array v2, v2, [I

    invoke-virtual {v0, v2, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 312
    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static setTintBgSimple(Landroid/view/View;I)V
    .locals 2

    .line 259
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    sget v1, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 260
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/ColorDrawable;->setAlpha(I)V

    .line 262
    invoke-virtual {v0}, Landroid/graphics/drawable/ColorDrawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public static setTintBgSimple(Landroid/view/View;II)V
    .locals 1

    .line 270
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v0, p2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 271
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/ColorDrawable;->setAlpha(I)V

    .line 273
    invoke-virtual {v0}, Landroid/graphics/drawable/ColorDrawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public static setTintImageNoAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;
    .locals 0

    .line 245
    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-static {p0, p1}, Landroidx/core/widget/ImageViewCompat;->setImageTintList(Landroid/widget/ImageView;Landroid/content/res/ColorStateList;)V

    return-object p0
.end method

.method public static setTintImageWithAlpha(Landroid/widget/ImageView;)Landroid/widget/ImageView;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 217
    :cond_0
    sget v0, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-static {p0, v0}, Landroidx/core/widget/ImageViewCompat;->setImageTintList(Landroid/widget/ImageView;Landroid/content/res/ColorStateList;)V

    const/16 v0, 0xe6

    .line 218
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageAlpha(I)V

    return-object p0
.end method

.method public static setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;
    .locals 1

    .line 228
    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p0, p1, v0}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    const/16 p1, 0xe6

    .line 230
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageAlpha(I)V

    return-object p0
.end method

.method public static setTintImageWithAlpha(Landroid/widget/ImageView;II)Landroid/widget/ImageView;
    .locals 1

    .line 235
    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p0, p1, v0}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    if-lez p2, :cond_0

    .line 238
    invoke-virtual {p0, p2}, Landroid/widget/ImageView;->setImageAlpha(I)V

    :cond_0
    return-object p0
.end method

.method public static setTintText(Landroid/widget/TextView;)V
    .locals 1

    .line 250
    sget v0, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method public static setTintText(Landroid/widget/TextView;I)V
    .locals 0

    .line 254
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method public static setUITextColor(Landroid/widget/TextView;I)V
    .locals 0

    if-nez p0, :cond_0

    return-void

    .line 149
    :cond_0
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 150
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setHintTextColor(I)V

    return-void
.end method

.method public static tintRandomColor()I
    .locals 6

    .line 88
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    const/16 v2, 0x168

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    int-to-float v1, v1

    new-instance v2, Ljava/util/Random;

    invoke-direct {v2}, Ljava/util/Random;-><init>()V

    invoke-virtual {v2}, Ljava/util/Random;->nextFloat()F

    move-result v2

    new-instance v3, Ljava/util/Random;

    invoke-direct {v3}, Ljava/util/Random;-><init>()V

    const/4 v4, 0x4

    invoke-virtual {v3, v4}, Ljava/util/Random;->nextInt(I)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40400000    # 3.0f

    add-float/2addr v3, v4

    const/high16 v4, 0x41200000    # 10.0f

    div-float/2addr v3, v4

    const/4 v4, 0x3

    new-array v4, v4, [F

    const/4 v5, 0x0

    aput v1, v4, v5

    const/4 v1, 0x1

    aput v2, v4, v1

    const/4 v1, 0x2

    aput v3, v4, v1

    invoke-static {v4}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v1

    iput v1, v0, Lcom/foobnix/model/AppState;->tintColor:I

    .line 89
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->tintColor:I

    sput v0, Lcom/foobnix/pdf/info/TintUtil;->color:I

    .line 90
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->tintColor:I

    return v0
.end method

.method public static updateAll()V
    .locals 4

    .line 194
    sget-object v0, Lcom/foobnix/pdf/info/TintUtil;->drawables:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable;

    .line 195
    instance-of v2, v1, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v2, :cond_0

    .line 196
    check-cast v1, Landroid/graphics/drawable/GradientDrawable;

    sget v2, Lcom/foobnix/pdf/info/TintUtil;->STROKE:I

    sget v3, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 197
    sget v2, Lcom/foobnix/pdf/info/TintUtil;->RADIUS:I

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    goto :goto_0

    .line 199
    :cond_0
    sget v2, Lcom/foobnix/pdf/info/TintUtil;->color:I

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_0

    .line 202
    :cond_1
    sget-object v0, Lcom/foobnix/pdf/info/TintUtil;->drawableFill:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/GradientDrawable;

    .line 203
    sget v2, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 204
    sget v2, Lcom/foobnix/pdf/info/TintUtil;->RADIUS:I

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    goto :goto_1

    .line 207
    :cond_2
    sget-object v0, Lcom/foobnix/pdf/info/TintUtil;->drawables1:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 208
    invoke-static {v1}, Lcom/foobnix/pdf/info/TintUtil;->setTintBg(Landroid/view/View;)V

    goto :goto_2

    :cond_3
    return-void
.end method
