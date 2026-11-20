.class public Lorg/ebookdroid/core/crop/PageCropper;
.super Ljava/lang/Object;
.source "PageCropper.java"


# static fields
.field public static final MAX_HEIGHT:I

.field public static final MAX_WIDTH:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 14
    sget v0, Lcom/foobnix/android/utils/Dips;->DP_300:I

    sput v0, Lorg/ebookdroid/core/crop/PageCropper;->MAX_HEIGHT:I

    .line 15
    sget v0, Lcom/foobnix/android/utils/Dips;->DP_200:I

    sput v0, Lorg/ebookdroid/core/crop/PageCropper;->MAX_WIDTH:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getCropBounds(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;)Landroid/graphics/RectF;
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    const/4 v2, 0x0

    .line 19
    invoke-virtual {v0, v2, v2}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v3

    .line 20
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    sub-int/2addr v6, v5

    invoke-virtual {v0, v4, v6}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v4

    .line 22
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    .line 23
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    .line 30
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    sget v9, Lorg/ebookdroid/core/crop/PageCropper;->MAX_HEIGHT:I

    div-int/2addr v8, v9

    invoke-static {v5, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 31
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    sget v10, Lorg/ebookdroid/core/crop/PageCropper;->MAX_WIDTH:I

    div-int/2addr v9, v10

    invoke-static {v5, v9}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 38
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v9

    iget v9, v9, Lcom/foobnix/model/AppState;->cropTop:I

    if-ltz v9, :cond_0

    .line 39
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v9

    iget v9, v9, Lcom/foobnix/model/AppState;->cropTop:I

    mul-int/2addr v9, v7

    div-int/lit8 v9, v9, 0x64

    .line 40
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v10

    iget v10, v10, Lcom/foobnix/model/AppState;->cropLeft:I

    mul-int/2addr v10, v6

    div-int/lit8 v10, v10, 0x64

    .line 42
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v11

    iget v11, v11, Lcom/foobnix/model/AppState;->cropBottom:I

    mul-int/2addr v11, v7

    div-int/lit8 v11, v11, 0x64

    sub-int v11, v7, v11

    .line 43
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v12

    iget v12, v12, Lcom/foobnix/model/AppState;->cropRigth:I

    mul-int/2addr v12, v6

    div-int/lit8 v12, v12, 0x64

    sub-int v12, v6, v12

    goto :goto_0

    :cond_0
    move v9, v2

    move v10, v9

    move v12, v6

    move v11, v7

    .line 46
    :goto_0
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    filled-new-array/range {v13 .. v18}, [Ljava/lang/Object;

    move-result-object v13

    const-string v14, "getCropBounds-dx-dy"

    invoke-static {v14, v13}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    move v15, v2

    move/from16 v16, v15

    move v13, v6

    move v14, v7

    :goto_1
    if-ge v9, v11, :cond_8

    move/from16 v17, v5

    move v5, v10

    move/from16 v2, v16

    :goto_2
    if-ge v5, v12, :cond_7

    move/from16 v18, v8

    .line 50
    invoke-virtual {v0, v5, v9}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v8

    const/4 v0, -0x1

    if-eq v8, v0, :cond_6

    if-eq v8, v3, :cond_6

    if-ne v8, v4, :cond_1

    goto :goto_3

    :cond_1
    const/high16 v0, -0x1000000

    if-eq v8, v0, :cond_2

    .line 55
    invoke-static {v8}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->isColorDarkSimple(I)Z

    move-result v0

    if-eqz v0, :cond_6

    :cond_2
    if-ge v5, v13, :cond_3

    move v13, v5

    :cond_3
    if-ge v9, v14, :cond_4

    move v14, v9

    :cond_4
    if-le v5, v15, :cond_5

    move v15, v5

    :cond_5
    if-le v9, v2, :cond_6

    move v2, v9

    :cond_6
    :goto_3
    add-int v5, v5, v17

    move-object/from16 v0, p0

    move/from16 v8, v18

    goto :goto_2

    :cond_7
    move/from16 v18, v8

    add-int v9, v9, v18

    move-object/from16 v0, p0

    move/from16 v16, v2

    move/from16 v5, v17

    const/4 v2, 0x0

    goto :goto_1

    .line 70
    :cond_8
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v25

    const-string v23, "WxH"

    filled-new-array/range {v19 .. v25}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "getCropBounds"

    invoke-static {v2, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-ne v14, v7, :cond_9

    const/4 v14, 0x0

    :cond_9
    if-ne v13, v6, :cond_a

    const/4 v2, 0x0

    goto :goto_4

    :cond_a
    move v2, v13

    :goto_4
    if-nez v16, :cond_b

    move v0, v7

    goto :goto_5

    :cond_b
    move/from16 v0, v16

    :goto_5
    if-nez v15, :cond_c

    move v15, v6

    :cond_c
    int-to-float v2, v2

    int-to-float v3, v6

    div-float/2addr v2, v3

    const v4, 0x3ca3d70a    # 0.02f

    sub-float/2addr v2, v4

    const/4 v5, 0x0

    .line 88
    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    int-to-float v6, v14

    int-to-float v7, v7

    div-float/2addr v6, v7

    sub-float/2addr v6, v4

    .line 89
    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    int-to-float v6, v15

    div-float/2addr v6, v3

    add-float/2addr v6, v4

    const/high16 v3, 0x3f800000    # 1.0f

    .line 91
    invoke-static {v3, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    int-to-float v0, v0

    div-float/2addr v0, v7

    add-float/2addr v0, v4

    .line 92
    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 94
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    filled-new-array {v3, v4, v7, v8}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "getCropBounds-crop"

    invoke-static {v4, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 95
    new-instance v3, Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v4

    mul-float/2addr v2, v4

    iget v4, v1, Landroid/graphics/RectF;->left:F

    add-float/2addr v2, v4

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v4

    mul-float/2addr v5, v4

    iget v4, v1, Landroid/graphics/RectF;->top:F

    add-float/2addr v5, v4

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v4

    mul-float/2addr v6, v4

    iget v4, v1, Landroid/graphics/RectF;->left:F

    add-float/2addr v6, v4

    .line 96
    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v4

    mul-float/2addr v0, v4

    iget v1, v1, Landroid/graphics/RectF;->top:F

    add-float/2addr v0, v1

    invoke-direct {v3, v2, v5, v6, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v3
.end method
