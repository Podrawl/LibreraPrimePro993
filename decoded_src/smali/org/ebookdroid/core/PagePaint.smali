.class public final enum Lorg/ebookdroid/core/PagePaint;
.super Ljava/lang/Enum;
.source "PagePaint.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/ebookdroid/core/PagePaint;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/ebookdroid/core/PagePaint;

.field public static final enum DAY:Lorg/ebookdroid/core/PagePaint;

.field public static final enum NIGHT:Lorg/ebookdroid/core/PagePaint;


# instance fields
.field public final backgroundFillPaint:Landroid/graphics/Paint;

.field public final bitmapPaint:Landroid/graphics/Paint;

.field public final decodingPaint:Landroid/graphics/Paint;

.field public final fillPaint:Landroid/graphics/Paint;

.field public final strokePaint:Landroid/graphics/Paint;

.field public final textPaint:Landroid/text/TextPaint;


# direct methods
.method private static synthetic $values()[Lorg/ebookdroid/core/PagePaint;
    .locals 2

    .line 7
    sget-object v0, Lorg/ebookdroid/core/PagePaint;->DAY:Lorg/ebookdroid/core/PagePaint;

    sget-object v1, Lorg/ebookdroid/core/PagePaint;->NIGHT:Lorg/ebookdroid/core/PagePaint;

    filled-new-array {v0, v1}, [Lorg/ebookdroid/core/PagePaint;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 7

    .line 12
    new-instance v0, Lorg/ebookdroid/core/PagePaint;

    const/16 v1, 0xf9

    const/16 v2, 0xf2

    invoke-static {v1, v2, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    const-string v1, "DAY"

    const/4 v2, 0x0

    const/high16 v3, -0x1000000

    const/4 v4, -0x1

    invoke-direct/range {v0 .. v5}, Lorg/ebookdroid/core/PagePaint;-><init>(Ljava/lang/String;IIII)V

    sput-object v0, Lorg/ebookdroid/core/PagePaint;->DAY:Lorg/ebookdroid/core/PagePaint;

    .line 16
    new-instance v1, Lorg/ebookdroid/core/PagePaint;

    const/16 v0, 0x23

    const/16 v2, 0x1f

    invoke-static {v0, v2, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v6

    const-string v2, "NIGHT"

    const/4 v3, 0x1

    const/high16 v5, -0x1000000

    invoke-direct/range {v1 .. v6}, Lorg/ebookdroid/core/PagePaint;-><init>(Ljava/lang/String;IIII)V

    sput-object v1, Lorg/ebookdroid/core/PagePaint;->NIGHT:Lorg/ebookdroid/core/PagePaint;

    .line 7
    invoke-static {}, Lorg/ebookdroid/core/PagePaint;->$values()[Lorg/ebookdroid/core/PagePaint;

    move-result-object v0

    sput-object v0, Lorg/ebookdroid/core/PagePaint;->$VALUES:[Lorg/ebookdroid/core/PagePaint;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IIII)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x10,
            0x10,
            0x10
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(III)V"
        }
    .end annotation

    .line 25
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 19
    new-instance p1, Landroid/text/TextPaint;

    invoke-direct {p1}, Landroid/text/TextPaint;-><init>()V

    iput-object p1, p0, Lorg/ebookdroid/core/PagePaint;->textPaint:Landroid/text/TextPaint;

    .line 20
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lorg/ebookdroid/core/PagePaint;->fillPaint:Landroid/graphics/Paint;

    .line 21
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lorg/ebookdroid/core/PagePaint;->backgroundFillPaint:Landroid/graphics/Paint;

    .line 22
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lorg/ebookdroid/core/PagePaint;->decodingPaint:Landroid/graphics/Paint;

    .line 23
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    iput-object v2, p0, Lorg/ebookdroid/core/PagePaint;->strokePaint:Landroid/graphics/Paint;

    .line 27
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    iput-object v3, p0, Lorg/ebookdroid/core/PagePaint;->bitmapPaint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    .line 29
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 30
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 31
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setDither(Z)V

    .line 33
    invoke-virtual {p1, p3}, Landroid/text/TextPaint;->setColor(I)V

    const/4 v3, 0x1

    .line 34
    invoke-virtual {p1, v3}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    const/high16 v3, 0x41c00000    # 24.0f

    .line 35
    invoke-virtual {p1, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 36
    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v3}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 38
    invoke-virtual {p2, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 39
    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 41
    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 42
    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const p1, -0x777778

    .line 44
    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 45
    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 47
    invoke-virtual {v2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 48
    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 p1, 0x40000000    # 2.0f

    .line 49
    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/ebookdroid/core/PagePaint;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 7
    const-class v0, Lorg/ebookdroid/core/PagePaint;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/ebookdroid/core/PagePaint;

    return-object p0
.end method

.method public static values()[Lorg/ebookdroid/core/PagePaint;
    .locals 1

    .line 7
    sget-object v0, Lorg/ebookdroid/core/PagePaint;->$VALUES:[Lorg/ebookdroid/core/PagePaint;

    invoke-virtual {v0}, [Lorg/ebookdroid/core/PagePaint;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/ebookdroid/core/PagePaint;

    return-object v0
.end method
