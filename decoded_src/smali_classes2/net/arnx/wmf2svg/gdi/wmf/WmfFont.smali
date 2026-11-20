.class Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;
.super Lnet/arnx/wmf2svg/gdi/wmf/WmfObject;
.source "WmfFont.java"

# interfaces
.implements Lnet/arnx/wmf2svg/gdi/GdiFont;


# instance fields
.field private charset:I

.field private clipPrecision:I

.field private escapement:I

.field private faceName:Ljava/lang/String;

.field private height:I

.field private italic:Z

.field private orientation:I

.field private outPrecision:I

.field private pitchAndFamily:I

.field private quality:I

.field private strikeout:Z

.field private underline:Z

.field private weight:I

.field private width:I


# direct methods
.method public constructor <init>(IIIIIIZZZIIIII[B)V
    .locals 0

    .line 39
    invoke-direct/range {p0 .. p1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfObject;-><init>(I)V

    .line 40
    iput p2, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;->height:I

    .line 41
    iput p3, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;->width:I

    .line 42
    iput p4, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;->escapement:I

    .line 43
    iput p5, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;->orientation:I

    .line 44
    iput p6, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;->weight:I

    .line 45
    iput-boolean p7, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;->italic:Z

    .line 46
    iput-boolean p8, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;->underline:Z

    .line 47
    iput-boolean p9, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;->strikeout:Z

    .line 48
    iput p10, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;->charset:I

    .line 49
    iput p11, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;->outPrecision:I

    .line 50
    iput p12, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;->clipPrecision:I

    .line 51
    iput p13, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;->quality:I

    .line 52
    iput p14, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;->pitchAndFamily:I

    .line 53
    invoke-static {p15, p10}, Lnet/arnx/wmf2svg/gdi/GdiUtils;->convertString([BI)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;->faceName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getCharset()I
    .locals 1

    .line 89
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;->charset:I

    return v0
.end method

.method public getClipPrecision()I
    .locals 1

    .line 97
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;->clipPrecision:I

    return v0
.end method

.method public getEscapement()I
    .locals 1

    .line 65
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;->escapement:I

    return v0
.end method

.method public getFaceName()Ljava/lang/String;
    .locals 1

    .line 109
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;->faceName:Ljava/lang/String;

    return-object v0
.end method

.method public getHeight()I
    .locals 1

    .line 57
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;->height:I

    return v0
.end method

.method public getOrientation()I
    .locals 1

    .line 69
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;->orientation:I

    return v0
.end method

.method public getOutPrecision()I
    .locals 1

    .line 93
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;->outPrecision:I

    return v0
.end method

.method public getPitchAndFamily()I
    .locals 1

    .line 105
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;->pitchAndFamily:I

    return v0
.end method

.method public getQuality()I
    .locals 1

    .line 101
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;->quality:I

    return v0
.end method

.method public getWeight()I
    .locals 1

    .line 73
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;->weight:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    .line 61
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;->width:I

    return v0
.end method

.method public isItalic()Z
    .locals 1

    .line 77
    iget-boolean v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;->italic:Z

    return v0
.end method

.method public isStrikedOut()Z
    .locals 1

    .line 85
    iget-boolean v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;->strikeout:Z

    return v0
.end method

.method public isUnderlined()Z
    .locals 1

    .line 81
    iget-boolean v0, p0, Lnet/arnx/wmf2svg/gdi/wmf/WmfFont;->underline:Z

    return v0
.end method
