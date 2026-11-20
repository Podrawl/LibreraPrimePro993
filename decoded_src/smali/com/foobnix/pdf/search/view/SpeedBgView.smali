.class public Lcom/foobnix/pdf/search/view/SpeedBgView;
.super Landroid/view/View;
.source "SpeedBgView.java"


# static fields
.field private static LEN:I = 0xa


# instance fields
.field paint:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 39
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 21
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/foobnix/pdf/search/view/SpeedBgView;->paint:Landroid/graphics/Paint;

    .line 23
    const-string v0, "#90EE90"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 24
    iget-object p1, p0, Lcom/foobnix/pdf/search/view/SpeedBgView;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 25
    iget-object p1, p0, Lcom/foobnix/pdf/search/view/SpeedBgView;->paint:Landroid/graphics/Paint;

    const/high16 v0, 0x40000000    # 2.0f

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 26
    iget-object p1, p0, Lcom/foobnix/pdf/search/view/SpeedBgView;->paint:Landroid/graphics/Paint;

    const/high16 v0, 0x41d00000    # 26.0f

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 27
    iget-object p1, p0, Lcom/foobnix/pdf/search/view/SpeedBgView;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 40
    invoke-virtual {p0, v1}, Lcom/foobnix/pdf/search/view/SpeedBgView;->setBackgroundColor(I)V

    .line 41
    iget-object p1, p0, Lcom/foobnix/pdf/search/view/SpeedBgView;->paint:Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/16 p1, 0xa

    .line 42
    invoke-static {p1}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result p1

    sput p1, Lcom/foobnix/pdf/search/view/SpeedBgView;->LEN:I

    .line 43
    iget-object p1, p0, Lcom/foobnix/pdf/search/view/SpeedBgView;->paint:Landroid/graphics/Paint;

    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getTintColor()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 31
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 21
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/foobnix/pdf/search/view/SpeedBgView;->paint:Landroid/graphics/Paint;

    .line 23
    const-string p2, "#90EE90"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 24
    iget-object p1, p0, Lcom/foobnix/pdf/search/view/SpeedBgView;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 25
    iget-object p1, p0, Lcom/foobnix/pdf/search/view/SpeedBgView;->paint:Landroid/graphics/Paint;

    const/high16 p2, 0x40000000    # 2.0f

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 26
    iget-object p1, p0, Lcom/foobnix/pdf/search/view/SpeedBgView;->paint:Landroid/graphics/Paint;

    const/high16 p2, 0x41d00000    # 26.0f

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 27
    iget-object p1, p0, Lcom/foobnix/pdf/search/view/SpeedBgView;->paint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    const/4 v0, 0x0

    invoke-static {p2, v0}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 32
    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/search/view/SpeedBgView;->setBackgroundColor(I)V

    .line 33
    iget-object p1, p0, Lcom/foobnix/pdf/search/view/SpeedBgView;->paint:Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-static {p2}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/16 p1, 0xa

    .line 34
    invoke-static {p1}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result p1

    sput p1, Lcom/foobnix/pdf/search/view/SpeedBgView;->LEN:I

    .line 35
    iget-object p1, p0, Lcom/foobnix/pdf/search/view/SpeedBgView;->paint:Landroid/graphics/Paint;

    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getTintColor()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 19

    move-object/from16 v0, p0

    .line 48
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 49
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 51
    invoke-virtual {v0}, Lcom/foobnix/pdf/search/view/SpeedBgView;->getMeasuredWidth()I

    move-result v1

    .line 52
    invoke-virtual {v0}, Lcom/foobnix/pdf/search/view/SpeedBgView;->getMeasuredHeight()I

    move-result v2

    int-to-float v1, v1

    const/high16 v3, 0x43160000    # 150.0f

    div-float/2addr v1, v3

    const/4 v3, 0x7

    .line 56
    new-array v3, v3, [Ljava/lang/Integer;

    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v3, v6

    const/16 v5, 0x19

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    const/16 v7, 0x32

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v8, 0x2

    aput-object v7, v3, v8

    const/16 v7, 0x4b

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v9, 0x3

    aput-object v7, v3, v9

    const/16 v10, 0x64

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/4 v11, 0x4

    aput-object v10, v3, v11

    const/16 v10, 0x7d

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/4 v11, 0x5

    aput-object v10, v3, v11

    const/16 v11, 0x95

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/4 v12, 0x6

    aput-object v11, v3, v12

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 57
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    int-to-float v12, v11

    mul-float v14, v1, v12

    int-to-float v12, v2

    .line 58
    iget-object v13, v0, Lcom/foobnix/pdf/search/view/SpeedBgView;->paint:Landroid/graphics/Paint;

    const/4 v15, 0x0

    move/from16 v16, v14

    move/from16 v17, v12

    move-object/from16 v18, v13

    move-object/from16 v13, p1

    invoke-virtual/range {v13 .. v18}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 59
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, ""

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const/high16 v12, 0x41200000    # 10.0f

    add-float/2addr v14, v12

    const/high16 v12, 0x41a00000    # 20.0f

    iget-object v13, v0, Lcom/foobnix/pdf/search/view/SpeedBgView;->paint:Landroid/graphics/Paint;

    move-object/from16 v15, p1

    invoke-virtual {v15, v11, v14, v12, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_0

    :cond_0
    move-object/from16 v15, p1

    .line 63
    new-array v1, v9, [Ljava/lang/Integer;

    aput-object v5, v1, v6

    aput-object v7, v1, v4

    aput-object v10, v1, v8

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 64
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    goto :goto_1

    .line 68
    :cond_1
    invoke-virtual {v15}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public setBorderColor(I)V
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/SpeedBgView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 73
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/view/SpeedBgView;->invalidate()V

    return-void
.end method
