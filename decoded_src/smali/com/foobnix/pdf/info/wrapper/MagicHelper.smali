.class public Lcom/foobnix/pdf/info/wrapper/MagicHelper;
.super Ljava/lang/Object;
.source "MagicHelper.java"


# static fields
.field public static final IMAGE_BG_1:Ljava/lang/String; = "bg/bg1.jpg"

.field public static final IMAGE_BG_2:Ljava/lang/String; = "bg/bg2.jpg"

.field public static final IMAGE_BG_3:Ljava/lang/String; = "bg/bg3.jpg"

.field private static final LIGHT_VALUE:I = 0x1c2

.field public static final addB:I

.field public static final addG:I

.field public static final addR:I

.field static bg1:Landroid/graphics/Bitmap; = null

.field static bgPath:Ljava/lang/String; = null

.field static brightnessContrastMap:[I = null

.field static colorCache:I = 0x0

.field static colorCacheInput:I = 0x0

.field public static volatile isNeedBC:Z = true

.field static lastHash:I = 0x0

.field static mainColor:I = 0x0

.field public static myColorHSL:[F = null

.field public static final myColorIng:I = -0xffff01

.field static sharpenMap:[I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 253
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getImagePath()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->bgPath:Ljava/lang/String;

    const/4 v0, 0x0

    .line 254
    sput v0, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->mainColor:I

    .line 452
    sput v0, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->colorCacheInput:I

    .line 453
    sput v0, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->colorCache:I

    const v0, -0xffff01

    .line 479
    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    sput v1, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->addR:I

    .line 480
    invoke-static {v0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    sput v1, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->addG:I

    .line 481
    invoke-static {v0}, Landroid/graphics/Color;->blue(I)I

    move-result v1

    sput v1, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->addB:I

    const/4 v1, 0x3

    .line 483
    new-array v1, v1, [F

    sput-object v1, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->myColorHSL:[F

    .line 486
    invoke-static {v0, v1}, Landroidx/core/graphics/ColorUtils;->colorToHSL(I[F)V

    const/16 v0, 0x100

    .line 898
    new-array v0, v0, [I

    sput-object v0, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->brightnessContrastMap:[I

    const/4 v0, -0x1

    .line 900
    sput v0, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->lastHash:I

    const/4 v0, 0x0

    .line 950
    sput-object v0, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->sharpenMap:[I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static alpha(II)I
    .locals 2

    shr-int/lit8 v0, p1, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p1, 0x8

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 p1, p1, 0xff

    .line 441
    invoke-static {p0, v0, v1, p1}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method

.method public static applyBookEffect(Landroid/graphics/Bitmap;)V
    .locals 4

    .line 139
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isBookCoverEffect:Z

    if-eqz v0, :cond_0

    .line 140
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, p0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 141
    sget-object v1, Lcom/foobnix/pdf/info/IMG;->bookBGNoMark:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p0

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v3, v2, p0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 142
    sget-object p0, Lcom/foobnix/pdf/info/IMG;->bookBGNoMark:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v0}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_0
    return-void
.end method

.method public static applyBookEffectWithLogo(Landroid/graphics/Bitmap;)V
    .locals 4

    const/4 v0, 0x0

    .line 148
    :try_start_0
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, p0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 149
    sget-object v2, Lcom/foobnix/pdf/info/IMG;->bookBGWithMark:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p0

    invoke-virtual {v2, v0, v0, v3, p0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 150
    sget-object p0, Lcom/foobnix/pdf/info/IMG;->bookBGWithMark:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 152
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public static applyQuickContrastAndBrightness([III)V
    .locals 0

    .line 808
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppState;->isEnableBCOptional1:Z

    if-eqz p1, :cond_2

    .line 809
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppState;->contrastImage:I

    if-nez p1, :cond_0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppState;->brigtnessImage:I

    if-eqz p1, :cond_1

    .line 810
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppState;->contrastImage:I

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iget p2, p2, Lcom/foobnix/model/AppState;->brigtnessImage:I

    mul-int/lit8 p2, p2, -0x1

    invoke-static {p0, p1, p2}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->quickContrast3([III)V

    .line 812
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppState;->bolderTextOnImage:Z

    if-eqz p1, :cond_2

    .line 813
    invoke-static {p0}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->ivanEbolden([I)V

    :cond_2
    return-void
.end method

.method private static blendColors(IIF)I
    .locals 4

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p2

    .line 676
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p2

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    .line 677
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p2

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    .line 678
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

    .line 679
    invoke-static {p1, p2, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method private static calculateInSampleSize(JJ)I
    .locals 1

    cmp-long v0, p0, p2

    if-lez v0, :cond_0

    long-to-float p0, p0

    long-to-float p1, p2

    div-float/2addr p0, p1

    float-to-double p0, p0

    .line 326
    invoke-static {p0, p1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p0

    double-to-int p0, p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    .line 329
    :goto_0
    invoke-static {p0}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result p0

    return p0
.end method

.method public static colorToString(I)Ljava/lang/String;
    .locals 1

    const v0, 0xffffff

    and-int/2addr p0, v0

    .line 702
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "#%06X"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static darkerColor(I)I
    .locals 3

    const/4 v0, 0x3

    .line 54
    new-array v0, v0, [F

    .line 55
    invoke-static {p0, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    const/4 p0, 0x2

    .line 56
    aget v1, v0, p0

    const v2, 0x3dcccccd    # 0.1f

    sub-float/2addr v1, v2

    aput v1, v0, p0

    .line 57
    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result p0

    return p0
.end method

.method public static decodeScaledBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 6

    .line 297
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 298
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    .line 301
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const-wide/32 v3, 0x100000

    cmp-long v5, v0, v3

    if-lez v5, :cond_0

    const/4 v5, 0x1

    .line 305
    iput-boolean v5, v2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 306
    invoke-static {p0, v2}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 310
    invoke-static {v0, v1, v3, v4}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->calculateInSampleSize(JJ)I

    move-result v0

    iput v0, v2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    const/4 v0, 0x0

    .line 313
    iput-boolean v0, v2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 316
    :cond_0
    sget-object v0, Lcom/foobnix/pdf/info/AppsConfig;->CURRENT_BITMAP_ARGB:Landroid/graphics/Bitmap$Config;

    iput-object v0, v2, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 317
    invoke-static {p0, v2}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static embolden([I)V
    .locals 7

    .line 956
    sget-object v0, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->sharpenMap:[I

    const/4 v1, 0x0

    const/16 v2, 0xff

    if-nez v0, :cond_0

    const/16 v0, 0x100

    .line 957
    new-array v0, v0, [I

    sput-object v0, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->sharpenMap:[I

    move v0, v1

    :goto_0
    if-gt v0, v2, :cond_0

    rsub-int v3, v0, 0xff

    mul-int/2addr v3, v3

    .line 959
    div-int/2addr v3, v2

    rsub-int v3, v3, 0xff

    .line 960
    sget-object v4, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->sharpenMap:[I

    shl-int/lit8 v5, v3, 0x10

    shl-int/lit8 v6, v3, 0x8

    add-int/2addr v5, v6

    add-int/2addr v5, v3

    aput v5, v4, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 964
    :cond_0
    aget v0, p0, v1

    and-int/2addr v0, v2

    .line 965
    :goto_1
    array-length v3, p0

    add-int/lit8 v3, v3, -0x1

    if-ge v1, v3, :cond_1

    add-int/lit8 v3, v1, 0x1

    .line 966
    aget v4, p0, v3

    const/high16 v5, 0xff0000

    and-int/2addr v5, v4

    shr-int/lit8 v5, v5, 0x11

    const v6, 0xff00

    and-int/2addr v6, v4

    shr-int/lit8 v6, v6, 0xa

    add-int/2addr v5, v6

    and-int/2addr v4, v2

    shr-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v5

    mul-int/2addr v0, v4

    shr-int/lit8 v0, v0, 0x8

    .line 971
    sget-object v5, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->sharpenMap:[I

    aget v0, v5, v0

    aput v0, p0, v1

    move v1, v3

    move v0, v4

    goto :goto_1

    :cond_1
    return-void
.end method

.method public static fastblur([IIII)V
    .locals 36

    move/from16 v0, p1

    move/from16 v1, p2

    move/from16 v2, p3

    add-int/lit8 v3, v0, -0x1

    add-int/lit8 v4, v1, -0x1

    mul-int v5, v0, v1

    add-int v6, v2, v2

    add-int/lit8 v7, v6, 0x1

    .line 985
    new-array v8, v5, [I

    .line 986
    new-array v9, v5, [I

    .line 987
    new-array v5, v5, [I

    .line 989
    invoke-static/range {p1 .. p2}, Ljava/lang/Math;->max(II)I

    move-result v10

    new-array v10, v10, [I

    const/4 v11, 0x2

    add-int/2addr v6, v11

    const/4 v12, 0x1

    shr-int/2addr v6, v12

    mul-int/2addr v6, v6

    mul-int/lit16 v13, v6, 0x100

    .line 993
    new-array v14, v13, [I

    const/4 v15, 0x0

    move/from16 v16, v12

    move v12, v15

    :goto_0
    if-ge v12, v13, :cond_0

    .line 995
    div-int v17, v12, v6

    aput v17, v14, v12

    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    .line 1000
    :cond_0
    new-array v6, v11, [I

    const/4 v12, 0x3

    aput v12, v6, v16

    aput v7, v6, v15

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v12, v6}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [[I

    add-int/lit8 v12, v2, 0x1

    move v13, v15

    move/from16 v17, v13

    move/from16 v18, v17

    :goto_1
    if-ge v13, v1, :cond_5

    move/from16 v19, v11

    neg-int v11, v2

    move/from16 v20, v15

    move/from16 v21, v20

    move/from16 v22, v21

    move/from16 v23, v22

    move/from16 v24, v23

    move/from16 v25, v24

    move/from16 v26, v25

    move/from16 v27, v26

    move/from16 v28, v27

    :goto_2
    const v29, 0xff00

    const/high16 v30, 0xff0000

    if-gt v11, v2, :cond_2

    move-object/from16 v31, v5

    .line 1012
    invoke-static {v11, v15}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    add-int v5, v17, v5

    aget v5, p0, v5

    add-int v32, v11, v2

    .line 1013
    aget-object v32, v6, v32

    and-int v30, v5, v30

    shr-int/lit8 v30, v30, 0x10

    .line 1014
    aput v30, v32, v15

    and-int v29, v5, v29

    shr-int/lit8 v29, v29, 0x8

    .line 1015
    aput v29, v32, v16

    and-int/lit16 v5, v5, 0xff

    .line 1016
    aput v5, v32, v19

    .line 1017
    invoke-static {v11}, Ljava/lang/Math;->abs(I)I

    move-result v5

    sub-int v5, v12, v5

    .line 1018
    aget v29, v32, v15

    mul-int v30, v29, v5

    add-int v20, v20, v30

    .line 1019
    aget v30, v32, v16

    mul-int v33, v30, v5

    add-int v21, v21, v33

    .line 1020
    aget v32, v32, v19

    mul-int v5, v5, v32

    add-int v22, v22, v5

    if-lez v11, :cond_1

    add-int v26, v26, v29

    add-int v27, v27, v30

    add-int v28, v28, v32

    goto :goto_3

    :cond_1
    add-int v23, v23, v29

    add-int v24, v24, v30

    add-int v25, v25, v32

    :goto_3
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v5, v31

    goto :goto_2

    :cond_2
    move-object/from16 v31, v5

    move v11, v2

    move v5, v15

    :goto_4
    if-ge v5, v0, :cond_4

    .line 1035
    aget v32, v14, v20

    aput v32, v8, v17

    .line 1036
    aget v32, v14, v21

    aput v32, v9, v17

    .line 1037
    aget v32, v14, v22

    aput v32, v31, v17

    sub-int v20, v20, v23

    sub-int v21, v21, v24

    sub-int v22, v22, v25

    sub-int v32, v11, v2

    add-int v32, v32, v7

    .line 1044
    rem-int v32, v32, v7

    aget-object v32, v6, v32

    .line 1046
    aget v33, v32, v15

    sub-int v23, v23, v33

    .line 1047
    aget v33, v32, v16

    sub-int v24, v24, v33

    .line 1048
    aget v33, v32, v19

    sub-int v25, v25, v33

    if-nez v13, :cond_3

    add-int v33, v5, v2

    move/from16 v34, v15

    add-int/lit8 v15, v33, 0x1

    .line 1051
    invoke-static {v15, v3}, Ljava/lang/Math;->min(II)I

    move-result v15

    aput v15, v10, v5

    goto :goto_5

    :cond_3
    move/from16 v34, v15

    .line 1053
    :goto_5
    aget v15, v10, v5

    add-int v15, v18, v15

    aget v15, p0, v15

    and-int v33, v15, v30

    shr-int/lit8 v33, v33, 0x10

    .line 1055
    aput v33, v32, v34

    and-int v35, v15, v29

    shr-int/lit8 v35, v35, 0x8

    .line 1056
    aput v35, v32, v16

    and-int/lit16 v15, v15, 0xff

    .line 1057
    aput v15, v32, v19

    add-int v26, v26, v33

    add-int v27, v27, v35

    add-int v28, v28, v15

    add-int v20, v20, v26

    add-int v21, v21, v27

    add-int v22, v22, v28

    add-int/lit8 v11, v11, 0x1

    .line 1067
    rem-int/2addr v11, v7

    .line 1068
    rem-int v15, v11, v7

    aget-object v15, v6, v15

    .line 1070
    aget v32, v15, v34

    add-int v23, v23, v32

    .line 1071
    aget v33, v15, v16

    add-int v24, v24, v33

    .line 1072
    aget v15, v15, v19

    add-int v25, v25, v15

    sub-int v26, v26, v32

    sub-int v27, v27, v33

    sub-int v28, v28, v15

    add-int/lit8 v17, v17, 0x1

    add-int/lit8 v5, v5, 0x1

    move/from16 v15, v34

    goto :goto_4

    :cond_4
    move/from16 v34, v15

    add-int v18, v18, v0

    add-int/lit8 v13, v13, 0x1

    move/from16 v11, v19

    move-object/from16 v5, v31

    goto/16 :goto_1

    :cond_5
    move-object/from16 v31, v5

    move/from16 v19, v11

    move/from16 v34, v15

    move/from16 v3, v34

    :goto_6
    if-ge v3, v0, :cond_b

    neg-int v5, v2

    mul-int v11, v5, v0

    move/from16 v13, v34

    move v15, v13

    move/from16 v17, v15

    move/from16 v18, v17

    move/from16 v20, v18

    move/from16 v21, v20

    move/from16 v22, v21

    move/from16 v23, v22

    move/from16 v24, v23

    :goto_7
    if-gt v5, v2, :cond_8

    move/from16 v0, v34

    .line 1086
    invoke-static {v0, v11}, Ljava/lang/Math;->max(II)I

    move-result v25

    add-int v25, v25, v3

    add-int v26, v5, v2

    .line 1088
    aget-object v26, v6, v26

    .line 1090
    aget v27, v8, v25

    aput v27, v26, v0

    .line 1091
    aget v0, v9, v25

    aput v0, v26, v16

    .line 1092
    aget v0, v31, v25

    aput v0, v26, v19

    .line 1094
    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v0

    sub-int v0, v12, v0

    .line 1096
    aget v27, v8, v25

    mul-int v27, v27, v0

    add-int v13, v13, v27

    .line 1097
    aget v27, v9, v25

    mul-int v27, v27, v0

    add-int v15, v15, v27

    .line 1098
    aget v25, v31, v25

    mul-int v25, v25, v0

    add-int v17, v17, v25

    if-lez v5, :cond_6

    const/16 v34, 0x0

    .line 1101
    aget v0, v26, v34

    add-int v22, v22, v0

    .line 1102
    aget v0, v26, v16

    add-int v23, v23, v0

    .line 1103
    aget v0, v26, v19

    add-int v24, v24, v0

    goto :goto_8

    :cond_6
    const/16 v34, 0x0

    .line 1105
    aget v0, v26, v34

    add-int v18, v18, v0

    .line 1106
    aget v0, v26, v16

    add-int v20, v20, v0

    .line 1107
    aget v0, v26, v19

    add-int v21, v21, v0

    :goto_8
    if-ge v5, v4, :cond_7

    add-int v11, v11, p1

    :cond_7
    add-int/lit8 v5, v5, 0x1

    move/from16 v0, p1

    const/16 v34, 0x0

    goto :goto_7

    :cond_8
    move v11, v2

    move v5, v3

    const/4 v0, 0x0

    :goto_9
    if-ge v0, v1, :cond_a

    const/high16 v25, -0x1000000

    .line 1118
    aget v26, p0, v5

    and-int v25, v26, v25

    aget v26, v14, v13

    shl-int/lit8 v26, v26, 0x10

    or-int v25, v25, v26

    aget v26, v14, v15

    shl-int/lit8 v26, v26, 0x8

    or-int v25, v25, v26

    aget v26, v14, v17

    or-int v25, v25, v26

    aput v25, p0, v5

    sub-int v13, v13, v18

    sub-int v15, v15, v20

    sub-int v17, v17, v21

    sub-int v25, v11, v2

    add-int v25, v25, v7

    .line 1125
    rem-int v25, v25, v7

    aget-object v25, v6, v25

    const/16 v34, 0x0

    .line 1127
    aget v26, v25, v34

    sub-int v18, v18, v26

    .line 1128
    aget v26, v25, v16

    sub-int v20, v20, v26

    .line 1129
    aget v26, v25, v19

    sub-int v21, v21, v26

    move/from16 v26, v0

    if-nez v3, :cond_9

    add-int v0, v26, v12

    .line 1132
    invoke-static {v0, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    mul-int v0, v0, p1

    aput v0, v10, v26

    .line 1134
    :cond_9
    aget v0, v10, v26

    add-int/2addr v0, v3

    .line 1136
    aget v27, v8, v0

    const/16 v34, 0x0

    aput v27, v25, v34

    .line 1137
    aget v28, v9, v0

    aput v28, v25, v16

    .line 1138
    aget v0, v31, v0

    aput v0, v25, v19

    add-int v22, v22, v27

    add-int v23, v23, v28

    add-int v24, v24, v0

    add-int v13, v13, v22

    add-int v15, v15, v23

    add-int v17, v17, v24

    add-int/lit8 v11, v11, 0x1

    .line 1148
    rem-int/2addr v11, v7

    .line 1149
    aget-object v0, v6, v11

    const/16 v34, 0x0

    .line 1151
    aget v25, v0, v34

    add-int v18, v18, v25

    .line 1152
    aget v27, v0, v16

    add-int v20, v20, v27

    .line 1153
    aget v0, v0, v19

    add-int v21, v21, v0

    sub-int v22, v22, v25

    sub-int v23, v23, v27

    sub-int v24, v24, v0

    add-int v5, v5, p1

    add-int/lit8 v0, v26, 0x1

    goto :goto_9

    :cond_a
    const/16 v34, 0x0

    add-int/lit8 v3, v3, 0x1

    move/from16 v0, p1

    goto/16 :goto_6

    :cond_b
    return-void
.end method

.method public static getBackgroundImage()Landroid/graphics/Bitmap;
    .locals 2

    .line 257
    sget-object v0, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->bg1:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getImagePath()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->bgPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 258
    sget-object v0, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->bg1:Landroid/graphics/Bitmap;

    return-object v0

    .line 260
    :cond_0
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getImagePath()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->bgPath:Ljava/lang/String;

    .line 261
    invoke-static {v0}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    sput-object v0, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->bg1:Landroid/graphics/Bitmap;

    .line 262
    invoke-static {v0}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getDominantColor(Landroid/graphics/Bitmap;)I

    move-result v0

    sput v0, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->mainColor:I

    .line 263
    sget-object v0, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->bg1:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public static getBgColor()I
    .locals 1

    .line 412
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isUseBGImageDay:Z

    .line 415
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-nez v0, :cond_1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isUseBGImageNight:Z

    .line 419
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->colorDayBg:I

    return v0

    :cond_2
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->colorNigthBg:I

    return v0
.end method

.method public static getBgImageDayDrawable(Z)Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 235
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->bgImageDayPath:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz p0, :cond_0

    .line 236
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p0

    iget p0, p0, Lcom/foobnix/model/AppState;->bgImageDayTransparency:I

    goto :goto_0

    :cond_0
    const/16 p0, 0xc8

    :goto_0
    const/4 v1, -0x1

    .line 235
    invoke-static {v0, p0, v1}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->updateWithBackground(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object p0

    if-nez p0, :cond_1

    .line 238
    new-instance p0, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {p0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    return-object p0

    .line 240
    :cond_1
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object v0
.end method

.method public static getBgImageDrawable(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 219
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {p0}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 220
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p0

    iget p0, p0, Lcom/foobnix/model/AppState;->bgImageDayTransparency:I

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/BitmapDrawable;->setAlpha(I)V

    return-object v0
.end method

.method public static getBgImageNightDrawable(Z)Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 244
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->bgImageNightPath:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz p0, :cond_0

    .line 245
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p0

    iget p0, p0, Lcom/foobnix/model/AppState;->bgImageNightTransparency:I

    goto :goto_0

    :cond_0
    const/16 p0, 0xa0

    :goto_0
    const/high16 v1, -0x1000000

    .line 244
    invoke-static {v0, p0, v1}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->updateWithBackground(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object p0

    if-nez p0, :cond_1

    .line 247
    new-instance p0, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {p0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    return-object p0

    .line 249
    :cond_1
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object v0
.end method

.method public static getBitmapFromAsset(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 0

    .line 226
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    .line 227
    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 226
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    const/4 p1, 0x0

    .line 229
    new-array p1, p1, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static getDominantColor(Landroid/graphics/Bitmap;)I
    .locals 12

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 712
    :cond_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    mul-int/2addr v1, v2

    .line 713
    new-array v3, v1, [I

    .line 714
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 716
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p0

    move v4, v0

    move v5, v4

    move v6, v5

    move v7, v6

    :goto_0
    if-ge v4, p0, :cond_2

    .line 717
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    move v9, v0

    :goto_1
    if-ge v9, v8, :cond_1

    mul-int v10, v4, v8

    add-int/2addr v10, v9

    .line 718
    aget v10, v3, v10

    shr-int/lit8 v11, v10, 0x10

    and-int/lit16 v11, v11, 0xff

    add-int/2addr v5, v11

    shr-int/lit8 v11, v10, 0x8

    and-int/lit16 v11, v11, 0xff

    add-int/2addr v6, v11

    and-int/lit16 v10, v10, 0xff

    add-int/2addr v7, v10

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 725
    :cond_2
    div-int/2addr v5, v1

    div-int/2addr v6, v1

    div-int/2addr v7, v1

    invoke-static {v5, v6, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method public static getForegroundColor()I
    .locals 1

    .line 423
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->colorDayForeground:I

    return v0

    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->colorNigthForeground:I

    return v0
.end method

.method public static getHSV(I)[F
    .locals 1

    const/4 v0, 0x3

    .line 427
    new-array v0, v0, [F

    .line 428
    invoke-static {p0, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    return-object v0
.end method

.method public static getImagePath()Ljava/lang/String;
    .locals 1

    .line 181
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->bgImageNightPath:Ljava/lang/String;

    return-object v0

    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->bgImageDayPath:Ljava/lang/String;

    return-object v0
.end method

.method public static getImagePath(Z)Ljava/lang/String;
    .locals 0

    if-nez p0, :cond_0

    .line 185
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p0

    iget-object p0, p0, Lcom/foobnix/model/AppState;->bgImageNightPath:Ljava/lang/String;

    return-object p0

    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p0

    iget-object p0, p0, Lcom/foobnix/model/AppState;->bgImageDayPath:Ljava/lang/String;

    return-object p0
.end method

.method public static getTextColor()I
    .locals 1

    .line 408
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->colorDayText:I

    return v0

    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->colorNigthText:I

    return v0
.end method

.method public static getTextOrIconColor()I
    .locals 4

    .line 510
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isUiTextColor:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->uiTextColor:I

    goto :goto_0

    :cond_0
    move v0, v1

    .line 512
    :goto_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->uiTextColor:I

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppState;->tintColor:I

    if-ne v2, v3, :cond_1

    move v0, v1

    .line 515
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->appTheme:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_2

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isUiTextColor:Z

    if-nez v2, :cond_2

    return v1

    :cond_2
    return v0
.end method

.method public static getTintColor()I
    .locals 4

    .line 1167
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isUiTextColor:Z

    if-eqz v0, :cond_0

    .line 1168
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->uiTextColor:I

    goto :goto_0

    .line 1170
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->tintColor:I

    :goto_0
    const/high16 v1, -0x1000000

    const/4 v2, -0x1

    if-ne v0, v2, :cond_1

    .line 1172
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-eqz v3, :cond_1

    move v0, v1

    :cond_1
    if-ne v0, v1, :cond_2

    .line 1175
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-nez v1, :cond_2

    move v0, v2

    :cond_2
    if-ne v0, v2, :cond_3

    const v0, 0x3e4ccccd    # 0.2f

    .line 1179
    invoke-static {v2, v0}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->otherColor(IF)I

    move-result v0

    :cond_3
    return v0
.end method

.method public static getTransparencyInt()I
    .locals 1

    .line 189
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->bgImageDayTransparency:I

    return v0

    .line 190
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->bgImageNightTransparency:I

    return v0
.end method

.method public static hash()I
    .locals 2

    .line 43
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 45
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/foobnix/android/utils/Objects;->hashCode([Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 46
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/foobnix/android/utils/Objects;->hashCode([Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 48
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 49
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public static isColorDark(I)Z
    .locals 6

    .line 799
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    int-to-double v0, v0

    const-wide v2, 0x3fd322d0e5604189L    # 0.299

    mul-double/2addr v0, v2

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    int-to-double v2, v2

    const-wide v4, 0x3fe2c8b439581062L    # 0.587

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    int-to-double v2, p0

    const-wide v4, 0x3fbd2f1a9fbe76c9L    # 0.114

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    const-wide v2, 0x406fe00000000000L    # 255.0

    div-double/2addr v0, v2

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v2, v0

    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    cmpg-double p0, v2, v0

    if-gez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static isColorDarkSimple(I)Z
    .locals 2

    .line 790
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    add-int/2addr v0, v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    add-int/2addr v0, p0

    const/16 p0, 0x226

    if-le v0, p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method public static isDark(I)Z
    .locals 1

    if-ltz p0, :cond_0

    const/16 v0, 0x37

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isLight(I)Z
    .locals 1

    const/16 v0, 0xc8

    if-lt p0, v0, :cond_0

    const/16 v0, 0xff

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isNeedBookBackgroundImage()Z
    .locals 1

    .line 177
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isUseBGImageNight:Z

    if-nez v0, :cond_1

    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isUseBGImageDay:Z

    if-eqz v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    return v0

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method public static isNeedMagic()Z
    .locals 5

    .line 158
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 159
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->colorDayBg:I

    sget v3, Lcom/foobnix/model/AppState;->COLOR_WHITE:I

    if-ne v0, v3, :cond_0

    .line 160
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->colorDayText:I

    sget v3, Lcom/foobnix/model/AppState;->COLOR_BLACK:I

    if-eq v0, v3, :cond_1

    :cond_0
    move v0, v1

    goto :goto_0

    :cond_1
    move v0, v2

    .line 162
    :goto_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-nez v3, :cond_3

    .line 163
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppState;->colorNigthBg:I

    sget v4, Lcom/foobnix/model/AppState;->COLOR_BLACK:I

    if-ne v3, v4, :cond_2

    .line 164
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppState;->colorNigthText:I

    sget v4, Lcom/foobnix/model/AppState;->COLOR_WHITE:I

    if-eq v3, v4, :cond_3

    :cond_2
    move v3, v1

    goto :goto_1

    :cond_3
    move v3, v2

    :goto_1
    if-nez v0, :cond_5

    if-eqz v3, :cond_4

    goto :goto_2

    :cond_4
    return v2

    :cond_5
    :goto_2
    return v1
.end method

.method public static isNeedMagicSimple()Z
    .locals 2

    .line 170
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-eqz v0, :cond_1

    .line 171
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->colorDayBg:I

    sget v1, Lcom/foobnix/model/AppState;->COLOR_WHITE:I

    if-ne v0, v1, :cond_0

    .line 172
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->colorDayText:I

    sget v1, Lcom/foobnix/model/AppState;->COLOR_BLACK:I

    if-eq v0, v1, :cond_1

    :cond_0
    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public static ivanContrast([III)V
    .locals 7

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 851
    :goto_0
    array-length v3, p0

    if-ge v1, v3, :cond_6

    .line 852
    aget v3, p0, v1

    const/high16 v4, -0x1000000

    if-ne v3, v4, :cond_0

    move v2, v0

    goto :goto_5

    :cond_0
    const/4 v4, -0x1

    const/16 v5, 0xff

    if-ne v3, v4, :cond_1

    .line 858
    invoke-static {v2, v2, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    aput v2, p0, v1

    :goto_1
    move v2, v5

    goto :goto_5

    .line 863
    :cond_1
    invoke-static {v3}, Landroid/graphics/Color;->red(I)I

    move-result v4

    .line 864
    invoke-static {v3}, Landroid/graphics/Color;->green(I)I

    move-result v6

    .line 865
    invoke-static {v3}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    add-int/2addr v4, v6

    add-int/2addr v4, v3

    .line 867
    div-int/lit8 v4, v4, 0x3

    add-int/2addr v4, p2

    const/16 v3, 0x80

    if-le v4, v3, :cond_2

    add-int/2addr v4, p1

    goto :goto_2

    :cond_2
    sub-int/2addr v4, p1

    :goto_2
    if-le v4, v5, :cond_3

    goto :goto_3

    :cond_3
    if-gez v4, :cond_4

    move v5, v0

    goto :goto_3

    :cond_4
    move v5, v4

    .line 884
    :goto_3
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->bolderTextOnImage:Z

    if-eqz v3, :cond_5

    const/4 v3, 0x1

    if-le v1, v3, :cond_5

    .line 886
    invoke-static {v2, v5}, Ljava/lang/Math;->min(II)I

    move-result v2

    goto :goto_4

    :cond_5
    move v2, v5

    .line 892
    :goto_4
    invoke-static {v2, v2, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    aput v2, p0, v1

    goto :goto_1

    :goto_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_6
    return-void
.end method

.method public static ivanEbolden([I)V
    .locals 6

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 821
    :goto_0
    array-length v3, p0

    if-ge v1, v3, :cond_3

    .line 822
    aget v3, p0, v1

    const/high16 v4, -0x1000000

    if-ne v3, v4, :cond_0

    move v2, v0

    goto :goto_2

    :cond_0
    const/4 v4, -0x1

    if-ne v3, v4, :cond_1

    .line 828
    invoke-static {v2, v2, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    aput v2, p0, v1

    const/16 v2, 0xff

    goto :goto_2

    .line 833
    :cond_1
    invoke-static {v3}, Landroid/graphics/Color;->red(I)I

    move-result v4

    .line 834
    invoke-static {v3}, Landroid/graphics/Color;->green(I)I

    move-result v5

    .line 835
    invoke-static {v3}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    add-int/2addr v4, v5

    add-int/2addr v4, v3

    .line 837
    div-int/lit8 v4, v4, 0x3

    const/4 v3, 0x1

    if-le v1, v3, :cond_2

    .line 841
    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    goto :goto_1

    :cond_2
    move v2, v4

    .line 844
    :goto_1
    invoke-static {v2, v2, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    aput v2, p0, v1

    move v2, v4

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private static lightness(I)F
    .locals 6

    .line 445
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    .line 446
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    .line 447
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    const-wide v2, 0x3fcb367a0f9096bcL    # 0.2126

    int-to-double v4, v0

    mul-double/2addr v4, v2

    const-wide v2, 0x3fe6e2eb1c432ca5L    # 0.7152

    int-to-double v0, v1

    mul-double/2addr v0, v2

    add-double/2addr v4, v0

    const-wide v0, 0x3fb27bb2fec56d5dL    # 0.0722

    int-to-double v2, p0

    mul-double/2addr v2, v0

    add-double/2addr v4, v2

    double-to-float p0, v4

    return p0
.end method

.method public static ligtherColor(I)I
    .locals 4

    .line 456
    sget v0, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->colorCacheInput:I

    if-ne p0, v0, :cond_0

    .line 457
    sget p0, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->colorCache:I

    return p0

    :cond_0
    const/4 v0, -0x1

    if-ne p0, v0, :cond_1

    return v0

    :cond_1
    const/high16 v0, -0x1000000

    if-ne p0, v0, :cond_2

    return v0

    .line 466
    :cond_2
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    .line 467
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    .line 468
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result v2

    const/16 v3, 0x80

    if-le v0, v3, :cond_3

    add-int/lit8 v0, v0, -0x5

    goto :goto_0

    :cond_3
    add-int/lit8 v0, v0, 0x5

    :goto_0
    if-le v1, v3, :cond_4

    add-int/lit8 v1, v1, -0x5

    goto :goto_1

    :cond_4
    add-int/lit8 v1, v1, 0x5

    :goto_1
    if-le v2, v3, :cond_5

    add-int/lit8 v2, v2, -0x5

    goto :goto_2

    :cond_5
    add-int/lit8 v2, v2, 0x5

    .line 470
    :goto_2
    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    .line 471
    sput p0, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->colorCacheInput:I

    .line 472
    sput v0, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->colorCache:I

    return v0
.end method

.method public static loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 3

    .line 267
    const-string v0, "loadBitmap"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 268
    invoke-static {p0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "bg/bg1.jpg"

    if-eqz v0, :cond_0

    .line 269
    invoke-static {v1}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 272
    :cond_0
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1

    .line 273
    invoke-static {v1}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 v2, 0x0

    .line 278
    :try_start_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 281
    invoke-static {p0}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->decodeScaledBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 284
    :cond_2
    sget-object v0, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    .line 285
    invoke-virtual {v0, p0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 286
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 287
    sget-object v0, Lcom/foobnix/pdf/info/AppsConfig;->CURRENT_BITMAP_ARGB:Landroid/graphics/Bitmap$Config;

    invoke-virtual {p0, v0, v2}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 288
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    .line 291
    new-array v0, v2, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 292
    invoke-static {v1}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static mixColorsBg(II)I
    .locals 4

    .line 629
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    .line 630
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    .line 631
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    .line 633
    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v2

    .line 634
    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v3

    .line 635
    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    .line 637
    invoke-static {v0, v2}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->overlay(II)I

    move-result v0

    .line 638
    invoke-static {v1, v3}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->overlay(II)I

    move-result v1

    .line 639
    invoke-static {p0, p1}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->overlay(II)I

    move-result p0

    .line 641
    invoke-static {v0, v1, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method public static mixColorsFontColor(II)I
    .locals 4

    .line 647
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    .line 648
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    .line 649
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    .line 651
    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v2

    .line 652
    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v3

    .line 653
    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    .line 655
    invoke-static {v0, v2}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->multiply(II)I

    move-result v0

    .line 656
    invoke-static {v1, v3}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->multiply(II)I

    move-result v1

    .line 657
    invoke-static {p0, p1}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->multiply(II)I

    move-result p0

    .line 659
    invoke-static {v0, v1, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method public static mixTwoColors(IIF)I
    .locals 5

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p2

    shr-int/lit8 v1, p0, 0x18

    and-int/lit16 v1, v1, 0xff

    int-to-float v1, v1

    mul-float/2addr v1, p2

    shr-int/lit8 v2, p1, 0x18

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    float-to-int v1, v1

    and-int/lit16 v1, v1, 0xff

    shr-int/lit8 v2, p0, 0x10

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    mul-float/2addr v2, p2

    shr-int/lit8 v3, p1, 0x10

    and-int/lit16 v3, v3, 0xff

    int-to-float v3, v3

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    float-to-int v2, v2

    and-int/lit16 v2, v2, 0xff

    shr-int/lit8 v3, p0, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-float v3, v3

    mul-float/2addr v3, p2

    shr-int/lit8 v4, p1, 0x8

    and-int/lit16 v4, v4, 0xff

    int-to-float v4, v4

    mul-float/2addr v4, v0

    add-float/2addr v3, v4

    float-to-int v3, v3

    and-int/lit16 v3, v3, 0xff

    and-int/lit16 p0, p0, 0xff

    int-to-float p0, p0

    mul-float/2addr p0, p2

    and-int/lit16 p1, p1, 0xff

    int-to-float p1, p1

    mul-float/2addr p1, v0

    add-float/2addr p0, p1

    float-to-int p0, p0

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p1, v1, 0x18

    shl-int/lit8 p2, v2, 0x10

    or-int/2addr p1, p2

    shl-int/lit8 p2, v3, 0x8

    or-int/2addr p1, p2

    or-int/2addr p0, p1

    return p0
.end method

.method public static multiply(II)I
    .locals 0

    mul-int/2addr p0, p1

    .line 663
    div-int/lit16 p0, p0, 0xff

    return p0
.end method

.method public static otherColor(IF)I
    .locals 2

    const/4 v0, 0x3

    .line 62
    new-array v0, v0, [F

    .line 63
    invoke-static {p0, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    const/4 p0, 0x2

    .line 64
    aget v1, v0, p0

    sub-float/2addr v1, p1

    aput v1, v0, p0

    .line 65
    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result p0

    return p0
.end method

.method public static overlay(II)I
    .locals 1

    const/16 v0, 0x80

    if-ge p0, v0, :cond_0

    mul-int/lit8 p1, p1, 0x2

    mul-int/2addr p1, p0

    .line 671
    div-int/lit16 p1, p1, 0xff

    return p1

    :cond_0
    rsub-int p1, p1, 0xff

    mul-int/lit8 p1, p1, 0x2

    rsub-int p0, p0, 0xff

    mul-int/2addr p1, p0

    div-int/lit16 p1, p1, 0xff

    rsub-int p0, p1, 0xff

    return p0
.end method

.method public static quickContrast3([III)V
    .locals 10

    mul-int/lit8 v0, p1, 0x1f

    add-int/2addr v0, p2

    .line 906
    sget v1, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->lastHash:I

    const/4 v2, 0x0

    const/16 v3, 0xff

    if-eq v1, v0, :cond_3

    int-to-double v4, p1

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    add-double/2addr v4, v6

    div-double/2addr v4, v6

    move p1, v2

    :goto_0
    const/16 v1, 0x100

    if-ge p1, v1, :cond_2

    add-int v1, p1, p2

    add-int/lit8 v1, v1, -0x80

    int-to-double v6, v1

    mul-double/2addr v6, v4

    const-wide/high16 v8, 0x4060000000000000L    # 128.0

    add-double/2addr v6, v8

    double-to-int v1, v6

    if-gez v1, :cond_0

    move v1, v2

    goto :goto_1

    :cond_0
    if-le v1, v3, :cond_1

    move v1, v3

    .line 920
    :cond_1
    :goto_1
    sget-object v6, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->brightnessContrastMap:[I

    aput v1, v6, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 922
    :cond_2
    sput v0, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->lastHash:I

    .line 926
    :cond_3
    :goto_2
    array-length p1, p0

    if-ge v2, p1, :cond_6

    .line 927
    aget p1, p0, v2

    const/4 p2, -0x1

    if-eq p1, p2, :cond_5

    const/high16 p2, -0x1000000

    if-ne p1, p2, :cond_4

    goto :goto_3

    :cond_4
    shr-int/lit8 p2, p1, 0x18

    and-int/2addr p2, v3

    shr-int/lit8 v0, p1, 0x10

    and-int/2addr v0, v3

    shr-int/lit8 v1, p1, 0x8

    and-int/2addr v1, v3

    and-int/lit16 p1, p1, 0xff

    .line 940
    sget-object v4, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->brightnessContrastMap:[I

    aget v0, v4, v0

    .line 941
    aget v1, v4, v1

    .line 942
    aget p1, v4, p1

    shl-int/lit8 p2, p2, 0x18

    shl-int/lit8 v0, v0, 0x10

    or-int/2addr p2, v0

    shl-int/lit8 v0, v1, 0x8

    or-int/2addr p2, v0

    or-int/2addr p1, p2

    .line 945
    aput p1, p0, v2

    :cond_5
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_6
    return-void
.end method

.method public static scaleCenterCrop(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;
    .locals 6

    .line 83
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 84
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 86
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "scaleCenterCrop"

    invoke-static {v3, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    int-to-float v1, v1

    int-to-float v0, v0

    div-float v2, v1, v0

    .line 88
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "RATIO"

    invoke-static {v3, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    int-to-float v2, p2

    div-float v3, v2, v0

    int-to-float v4, p1

    div-float v5, v4, v1

    .line 97
    invoke-static {v3, v5}, Ljava/lang/Math;->max(FF)F

    move-result v3

    mul-float/2addr v0, v3

    mul-float/2addr v3, v1

    sub-float/2addr v2, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v2, v1

    sub-float/2addr v4, v3

    div-float/2addr v4, v1

    .line 112
    new-instance v1, Landroid/graphics/RectF;

    add-float/2addr v0, v2

    add-float/2addr v3, v4

    invoke-direct {v1, v2, v4, v0, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 118
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, p1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 119
    new-instance p2, Landroid/graphics/Canvas;

    invoke-direct {p2, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 121
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    const/4 v2, 0x1

    .line 122
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 123
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 124
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setDither(Z)V

    const/4 v2, 0x0

    .line 126
    invoke-virtual {p2, p0, v2, v1, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    if-eqz p3, :cond_0

    .line 129
    invoke-static {p1}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->applyBookEffect(Landroid/graphics/Bitmap;)V

    .line 132
    :cond_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    return-object p1
.end method

.method public static scaleCenterCrop([BII)Ljava/io/ByteArrayInputStream;
    .locals 1

    .line 69
    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p0

    const/4 v0, 0x1

    .line 71
    invoke-static {p0, p2, p1, v0}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->scaleCenterCrop(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 73
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 74
    sget-object p2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v0, 0x5f

    invoke-virtual {p0, p2, v0, p1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 76
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 78
    new-instance p0, Ljava/io/ByteArrayInputStream;

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    return-object p0
.end method

.method public static screen(II)I
    .locals 0

    rsub-int p0, p0, 0xff

    rsub-int p1, p1, 0xff

    mul-int/2addr p0, p1

    .line 667
    div-int/lit16 p0, p0, 0xff

    rsub-int p0, p0, 0xff

    return p0
.end method

.method public static trimBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 10

    .line 729
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getBgColor()I

    move-result v0

    .line 730
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 731
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_0
    if-ge v4, v2, :cond_2

    if-nez v5, :cond_2

    move v6, v3

    :goto_1
    if-ge v6, v1, :cond_1

    .line 738
    invoke-virtual {p0, v4, v6}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v7

    if-eq v7, v0, :cond_0

    move v5, v4

    goto :goto_2

    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    add-int/lit8 v4, v2, -0x1

    move v6, v3

    :goto_3
    if-ltz v4, :cond_5

    if-nez v6, :cond_5

    move v7, v3

    :goto_4
    if-ge v7, v1, :cond_4

    .line 751
    invoke-virtual {p0, v4, v7}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v8

    if-eq v8, v0, :cond_3

    move v6, v4

    goto :goto_5

    :cond_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    :cond_4
    :goto_5
    add-int/lit8 v4, v4, -0x1

    goto :goto_3

    :cond_5
    move v4, v3

    move v7, v4

    :goto_6
    if-ge v4, v1, :cond_8

    if-nez v7, :cond_8

    move v8, v3

    :goto_7
    if-ge v8, v2, :cond_7

    .line 764
    invoke-virtual {p0, v8, v4}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v9

    if-eq v9, v0, :cond_6

    move v7, v4

    goto :goto_8

    :cond_6
    add-int/lit8 v8, v8, 0x1

    goto :goto_7

    :cond_7
    :goto_8
    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    :cond_8
    add-int/lit8 v1, v1, -0x1

    move v4, v3

    :goto_9
    if-ltz v1, :cond_b

    if-nez v4, :cond_b

    move v8, v3

    :goto_a
    if-ge v8, v2, :cond_a

    .line 777
    invoke-virtual {p0, v8, v1}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v9

    if-eq v9, v0, :cond_9

    move v4, v1

    goto :goto_b

    :cond_9
    add-int/lit8 v8, v8, 0x1

    goto :goto_a

    :cond_a
    :goto_b
    add-int/lit8 v1, v1, -0x1

    goto :goto_9

    :cond_b
    sub-int/2addr v6, v5

    sub-int/2addr v4, v7

    .line 785
    invoke-static {p0, v5, v7, v6, v4}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static udpateColorsMagic([I)V
    .locals 8

    .line 591
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->isNeedMagic()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_4

    .line 595
    :cond_0
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getTextColor()I

    move-result v0

    .line 596
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getBgColor()I

    move-result v1

    const/4 v2, 0x0

    .line 597
    aget v3, p0, v2

    .line 598
    array-length v4, p0

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    aget v4, p0, v4

    if-ne v3, v4, :cond_1

    goto :goto_0

    :cond_1
    move v5, v2

    .line 600
    :goto_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v4, v6, v7}, [Ljava/lang/Object;

    move-result-object v4

    const-string v6, "MAGIC0ON"

    invoke-static {v6, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 602
    :goto_1
    array-length v4, p0

    if-ge v2, v4, :cond_6

    .line 603
    aget v4, p0, v2

    const/high16 v6, -0x1000000

    if-ne v4, v6, :cond_2

    .line 606
    aput v0, p0, v2

    goto :goto_3

    :cond_2
    const/4 v6, -0x1

    if-eq v4, v6, :cond_5

    if-eqz v5, :cond_3

    if-ne v4, v3, :cond_3

    goto :goto_2

    .line 615
    :cond_3
    invoke-static {v4}, Landroid/graphics/Color;->red(I)I

    move-result v6

    invoke-static {v4}, Landroid/graphics/Color;->green(I)I

    move-result v7

    add-int/2addr v6, v7

    invoke-static {v4}, Landroid/graphics/Color;->blue(I)I

    move-result v7

    add-int/2addr v6, v7

    const/16 v7, 0x1c2

    if-le v6, v7, :cond_4

    .line 618
    invoke-static {v4, v1}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->mixColorsFontColor(II)I

    move-result v4

    aput v4, p0, v2

    goto :goto_3

    :cond_4
    not-int v4, v4

    .line 621
    invoke-static {v4, v0}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->mixColorsFontColor(II)I

    move-result v4

    aput v4, p0, v2

    goto :goto_3

    .line 611
    :cond_5
    :goto_2
    aput v1, p0, v2

    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_6
    :goto_4
    return-void
.end method

.method public static udpateColorsMagic1([I)V
    .locals 9
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 532
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->isNeedMagic()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 536
    :cond_0
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getTextColor()I

    move-result v0

    .line 537
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getBgColor()I

    move-result v1

    .line 539
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isCustomizeBgAndColors:Z

    const/4 v3, 0x0

    .line 541
    :goto_0
    array-length v4, p0

    if-ge v3, v4, :cond_5

    if-eqz v2, :cond_1

    .line 543
    aget v4, p0, v3

    const/high16 v5, -0x1000000

    if-ne v4, v5, :cond_1

    .line 544
    aput v0, p0, v3

    goto :goto_1

    .line 548
    :cond_1
    aget v4, p0, v3

    const/4 v5, -0x1

    if-ne v4, v5, :cond_2

    .line 549
    aput v1, p0, v3

    goto :goto_1

    .line 554
    :cond_2
    invoke-static {v4}, Landroid/graphics/Color;->red(I)I

    move-result v5

    .line 555
    invoke-static {v4}, Landroid/graphics/Color;->green(I)I

    move-result v6

    .line 556
    invoke-static {v4}, Landroid/graphics/Color;->blue(I)I

    move-result v7

    .line 557
    invoke-static {v5}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->isLight(I)Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-static {v6}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->isLight(I)Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-static {v7}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->isLight(I)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 558
    invoke-static {v4, v1}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->mixColorsFontColor(II)I

    move-result v4

    aput v4, p0, v3

    goto :goto_1

    :cond_3
    if-eqz v2, :cond_4

    .line 561
    invoke-static {v5}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->isDark(I)Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-static {v6}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->isDark(I)Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-static {v7}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->isDark(I)Z

    move-result v5

    if-eqz v5, :cond_4

    not-int v4, v4

    .line 562
    invoke-static {v4, v0}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->mixColorsFontColor(II)I

    move-result v4

    aput v4, p0, v3

    :cond_4
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_5
    :goto_2
    return-void
.end method

.method public static udpateColorsMagicSimple([I)V
    .locals 7

    .line 571
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getBgColor()I

    move-result v0

    const/4 v1, 0x0

    .line 572
    aget v2, p0, v1

    .line 573
    array-length v3, p0

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    aget v3, p0, v3

    if-ne v2, v3, :cond_0

    goto :goto_0

    :cond_0
    move v4, v1

    .line 575
    :goto_0
    array-length v3, p0

    if-ge v1, v3, :cond_4

    .line 576
    aget v3, p0, v1

    const/4 v5, -0x1

    if-eq v3, v5, :cond_2

    if-eqz v4, :cond_1

    if-ne v3, v2, :cond_1

    goto :goto_1

    .line 582
    :cond_1
    invoke-static {v3}, Landroid/graphics/Color;->red(I)I

    move-result v5

    invoke-static {v3}, Landroid/graphics/Color;->green(I)I

    move-result v6

    add-int/2addr v5, v6

    invoke-static {v3}, Landroid/graphics/Color;->blue(I)I

    move-result v6

    add-int/2addr v5, v6

    const/16 v6, 0x1c2

    if-le v5, v6, :cond_3

    .line 585
    invoke-static {v3, v0}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->mixColorsFontColor(II)I

    move-result v3

    aput v3, p0, v1

    goto :goto_2

    .line 578
    :cond_2
    :goto_1
    aput v0, p0, v1

    :cond_3
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method public static updatePixelsFromTo(II[I)[I
    .locals 2

    const/4 v0, 0x0

    .line 500
    :goto_0
    array-length v1, p2

    if-ge v0, v1, :cond_1

    .line 501
    aget v1, p2, v0

    if-ne v1, p0, :cond_0

    .line 502
    aput p1, p2, v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-object p2
.end method

.method public static updateTextViewBG(Landroid/widget/TextView;ILjava/lang/String;)Landroid/graphics/Bitmap;
    .locals 3

    const/4 v0, 0x1

    .line 198
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setDrawingCacheEnabled(Z)V

    .line 199
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->buildDrawingCache(Z)V

    .line 201
    invoke-virtual {p0}, Landroid/widget/TextView;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    const/4 v2, 0x0

    .line 208
    :try_start_0
    invoke-static {p2}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    invoke-static {v0, p1, p2}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->updateWithBackground(Landroid/graphics/Bitmap;ILandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 210
    new-array p2, v2, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 213
    :goto_0
    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setDrawingCacheEnabled(Z)V

    return-object v1
.end method

.method public static updateWithBackground(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 2

    .line 333
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getTransparencyInt()I

    move-result v0

    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getBackgroundImage()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->updateWithBackground(Landroid/graphics/Bitmap;ILandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static updateWithBackground(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    .locals 3

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 396
    :cond_0
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    .line 397
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 399
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v2

    invoke-static {p1, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 400
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 402
    invoke-virtual {v1, p2}, Landroid/graphics/Canvas;->drawColor(I)V

    const/4 p2, 0x0

    .line 403
    invoke-virtual {v1, p0, p2, p2, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    return-object p1
.end method

.method public static updateWithBackground(Landroid/graphics/Bitmap;ILandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 6

    .line 337
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    .line 338
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 340
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v2

    invoke-static {p1, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 341
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 344
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    .line 345
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    .line 346
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    .line 347
    invoke-virtual {v2, v3, v4}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 348
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {v1, p2, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    const/4 p2, 0x0

    .line 349
    invoke-virtual {v1, p0, p2, p2, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 351
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    return-object p1
.end method

.method public static updateWithBackground_customBG(Landroid/graphics/Bitmap;ILandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 8

    .line 357
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    rsub-int v1, p1, 0xff

    .line 358
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 360
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 361
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result v2

    int-to-float v2, v2

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    .line 363
    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 365
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v1

    float-to-int v1, v3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v3

    invoke-static {v2, v1, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 366
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v3, -0x1

    .line 367
    invoke-virtual {v2, v3}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 370
    new-instance v4, Landroid/graphics/Matrix;

    invoke-direct {v4}, Landroid/graphics/Matrix;-><init>()V

    .line 371
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v5, v6

    .line 372
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v6, v7

    .line 373
    invoke-virtual {v4, v5, v6}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 374
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    sub-int/2addr v5, v6

    div-int/lit8 v5, v5, 0x2

    int-to-float v5, v5

    .line 376
    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6}, Landroid/graphics/Paint;-><init>()V

    const/4 v7, 0x0

    invoke-virtual {v2, p0, v7, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 377
    invoke-virtual {v2, p2, v4, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 379
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    .line 380
    invoke-virtual {p2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 381
    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 386
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    return-object v1
.end method


# virtual methods
.method public udpateColorsMagic(Landroid/graphics/Bitmap;)V
    .locals 9

    .line 490
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->isNeedMagic()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 493
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    mul-int/2addr v0, v1

    new-array v2, v0, [I

    .line 494
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 495
    invoke-static {v2}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->udpateColorsMagic([I)V

    .line 496
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    return-void
.end method
