.class Lnet/arnx/wmf2svg/gdi/svg/SvgFont;
.super Lnet/arnx/wmf2svg/gdi/svg/SvgObject;
.source "SvgFont.java"

# interfaces
.implements Lnet/arnx/wmf2svg/gdi/GdiFont;


# instance fields
.field private charset:I

.field private clipPrecision:I

.field private escapement:I

.field private faceName:Ljava/lang/String;

.field private height:I

.field private heightMultiply:D

.field private italic:Z

.field private lang:Ljava/lang/String;

.field private orientation:I

.field private outPrecision:I

.field private pitchAndFamily:I

.field private quality:I

.field private strikeout:Z

.field private underline:Z

.field private weight:I

.field private width:I


# direct methods
.method public constructor <init>(Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;IIIIIZZZIIIII[B)V
    .locals 2

    .line 66
    invoke-direct/range {p0 .. p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgObject;-><init>(Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;)V

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    .line 46
    iput-wide v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->heightMultiply:D

    .line 67
    iput p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->height:I

    .line 68
    iput p3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->width:I

    .line 69
    iput p4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->escapement:I

    .line 70
    iput p5, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->orientation:I

    .line 71
    iput p6, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->weight:I

    .line 72
    iput-boolean p7, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->italic:Z

    .line 73
    iput-boolean p8, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->underline:Z

    .line 74
    iput-boolean p9, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->strikeout:Z

    .line 75
    iput p11, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->outPrecision:I

    .line 76
    iput p12, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->clipPrecision:I

    .line 77
    iput p13, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->quality:I

    move/from16 p2, p14

    .line 78
    iput p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->pitchAndFamily:I

    move-object/from16 p2, p15

    .line 79
    invoke-static {p2, p10}, Lnet/arnx/wmf2svg/gdi/GdiUtils;->convertString([BI)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->faceName:Ljava/lang/String;

    .line 81
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "font-charset."

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->faceName:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 83
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->charset:I

    goto :goto_0

    .line 85
    :cond_0
    iput p10, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->charset:I

    .line 89
    :goto_0
    invoke-static {p10}, Lnet/arnx/wmf2svg/gdi/GdiUtils;->getLanguage(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->lang:Ljava/lang/String;

    .line 91
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "font-emheight."

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->faceName:Ljava/lang/String;

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_1

    .line 93
    new-instance p4, Ljava/lang/StringBuilder;

    const-string p5, "alternative-font."

    invoke-direct {p4, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p5, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->faceName:Ljava/lang/String;

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1, p4}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    if-eqz p4, :cond_1

    .line 95
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :cond_1
    if-eqz p2, :cond_2

    .line 100
    invoke-static {p2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide p1

    iput-wide p1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->heightMultiply:D

    :cond_2
    return-void
.end method


# virtual methods
.method public createTextNode(Ljava/lang/String;)Lorg/w3c/dom/Text;
    .locals 3

    .line 231
    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->getGDI()Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    move-result-object v0

    invoke-virtual {v0}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDocument()Lorg/w3c/dom/Document;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " { "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " }\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lorg/w3c/dom/Document;->createTextNode(Ljava/lang/String;)Lorg/w3c/dom/Text;

    move-result-object p1

    return-object p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    .line 193
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v1

    .line 195
    :cond_2
    check-cast p1, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;

    .line 196
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->charset:I

    iget v3, p1, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->charset:I

    if-eq v2, v3, :cond_3

    return v1

    .line 198
    :cond_3
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->clipPrecision:I

    iget v3, p1, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->clipPrecision:I

    if-eq v2, v3, :cond_4

    return v1

    .line 200
    :cond_4
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->escapement:I

    iget v3, p1, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->escapement:I

    if-eq v2, v3, :cond_5

    return v1

    .line 202
    :cond_5
    iget-object v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->faceName:Ljava/lang/String;

    if-nez v2, :cond_6

    .line 203
    iget-object v2, p1, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->faceName:Ljava/lang/String;

    if-eqz v2, :cond_7

    return v1

    .line 205
    :cond_6
    iget-object v3, p1, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->faceName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    return v1

    .line 207
    :cond_7
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->height:I

    iget v3, p1, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->height:I

    if-eq v2, v3, :cond_8

    return v1

    .line 209
    :cond_8
    iget-boolean v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->italic:Z

    iget-boolean v3, p1, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->italic:Z

    if-eq v2, v3, :cond_9

    return v1

    .line 211
    :cond_9
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->orientation:I

    iget v3, p1, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->orientation:I

    if-eq v2, v3, :cond_a

    return v1

    .line 213
    :cond_a
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->outPrecision:I

    iget v3, p1, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->outPrecision:I

    if-eq v2, v3, :cond_b

    return v1

    .line 215
    :cond_b
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->pitchAndFamily:I

    iget v3, p1, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->pitchAndFamily:I

    if-eq v2, v3, :cond_c

    return v1

    .line 217
    :cond_c
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->quality:I

    iget v3, p1, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->quality:I

    if-eq v2, v3, :cond_d

    return v1

    .line 219
    :cond_d
    iget-boolean v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->strikeout:Z

    iget-boolean v3, p1, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->strikeout:Z

    if-eq v2, v3, :cond_e

    return v1

    .line 221
    :cond_e
    iget-boolean v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->underline:Z

    iget-boolean v3, p1, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->underline:Z

    if-eq v2, v3, :cond_f

    return v1

    .line 223
    :cond_f
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->weight:I

    iget v3, p1, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->weight:I

    if-eq v2, v3, :cond_10

    return v1

    .line 225
    :cond_10
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->width:I

    iget p1, p1, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->width:I

    if-eq v2, p1, :cond_11

    return v1

    :cond_11
    return v0
.end method

.method public getCharset()I
    .locals 1

    .line 137
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->charset:I

    return v0
.end method

.method public getClipPrecision()I
    .locals 1

    .line 145
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->clipPrecision:I

    return v0
.end method

.method public getEscapement()I
    .locals 1

    .line 113
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->escapement:I

    return v0
.end method

.method public getFaceName()Ljava/lang/String;
    .locals 1

    .line 157
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->faceName:Ljava/lang/String;

    return-object v0
.end method

.method public getFontSize()I
    .locals 5

    .line 165
    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->getGDI()Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    move-result-object v0

    invoke-virtual {v0}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getDC()Lnet/arnx/wmf2svg/gdi/svg/SvgDc;

    move-result-object v0

    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->height:I

    int-to-double v1, v1

    iget-wide v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->heightMultiply:D

    mul-double/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgDc;->toRelativeY(D)D

    move-result-wide v0

    double-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    return v0
.end method

.method public getHeight()I
    .locals 1

    .line 105
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->height:I

    return v0
.end method

.method public getLang()Ljava/lang/String;
    .locals 1

    .line 161
    iget-object v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->lang:Ljava/lang/String;

    return-object v0
.end method

.method public getOrientation()I
    .locals 1

    .line 117
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->orientation:I

    return v0
.end method

.method public getOutPrecision()I
    .locals 1

    .line 141
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->outPrecision:I

    return v0
.end method

.method public getPitchAndFamily()I
    .locals 1

    .line 153
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->pitchAndFamily:I

    return v0
.end method

.method public getQuality()I
    .locals 1

    .line 149
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->quality:I

    return v0
.end method

.method public getWeight()I
    .locals 1

    .line 121
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->weight:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    .line 109
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->width:I

    return v0
.end method

.method public hashCode()I
    .locals 5

    .line 171
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->charset:I

    const/16 v1, 0x1f

    add-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 172
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->clipPrecision:I

    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 173
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->escapement:I

    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 174
    iget-object v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->faceName:Ljava/lang/String;

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 175
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->height:I

    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 176
    iget-boolean v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->italic:Z

    const/16 v3, 0x4cf

    const/16 v4, 0x4d5

    if-eqz v2, :cond_1

    move v2, v3

    goto :goto_1

    :cond_1
    move v2, v4

    :goto_1
    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 177
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->orientation:I

    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 178
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->outPrecision:I

    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 179
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->pitchAndFamily:I

    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 180
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->quality:I

    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 181
    iget-boolean v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->strikeout:Z

    if-eqz v2, :cond_2

    move v2, v3

    goto :goto_2

    :cond_2
    move v2, v4

    :goto_2
    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 182
    iget-boolean v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->underline:Z

    if-eqz v2, :cond_3

    goto :goto_3

    :cond_3
    move v3, v4

    :goto_3
    add-int/2addr v0, v3

    mul-int/2addr v0, v1

    .line 183
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->weight:I

    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 184
    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->width:I

    add-int/2addr v0, v1

    return v0
.end method

.method public isItalic()Z
    .locals 1

    .line 125
    iget-boolean v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->italic:Z

    return v0
.end method

.method public isStrikedOut()Z
    .locals 1

    .line 133
    iget-boolean v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->strikeout:Z

    return v0
.end method

.method public isUnderlined()Z
    .locals 1

    .line 129
    iget-boolean v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->underline:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    .line 235
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 238
    iget-boolean v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->italic:Z

    if-eqz v1, :cond_0

    .line 239
    const-string v1, "font-style: italic; "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 243
    :cond_0
    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->weight:I

    const-string v2, "; "

    if-eqz v1, :cond_4

    const/16 v3, 0x190

    if-eq v1, v3, :cond_4

    const/16 v3, 0x64

    if-ge v1, v3, :cond_1

    .line 245
    iput v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->weight:I

    goto :goto_0

    :cond_1
    const/16 v4, 0x384

    if-le v1, v4, :cond_2

    .line 247
    iput v4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->weight:I

    goto :goto_0

    .line 249
    :cond_2
    div-int/2addr v1, v3

    mul-int/2addr v1, v3

    iput v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->weight:I

    .line 252
    :goto_0
    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->weight:I

    const/16 v3, 0x2bc

    if-ne v1, v3, :cond_3

    .line 253
    const-string v1, "font-weight: bold; "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    .line 255
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "font-weight: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->weight:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 259
    :cond_4
    :goto_1
    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->getFontSize()I

    move-result v1

    if-eqz v1, :cond_5

    .line 260
    const-string v3, "font-size: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v1

    const-string v3, "px; "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 263
    :cond_5
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 264
    iget-object v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->faceName:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x1

    const/16 v5, 0x40

    if-eqz v3, :cond_7

    .line 265
    iget-object v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->faceName:Ljava/lang/String;

    const/4 v6, 0x0

    .line 266
    invoke-virtual {v3, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-ne v6, v5, :cond_6

    iget-object v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->faceName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 267
    :cond_6
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 269
    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->getGDI()Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "alternative-font."

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_7

    .line 270
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    if-eqz v6, :cond_7

    .line 271
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 276
    :cond_7
    iget v3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->pitchAndFamily:I

    and-int/lit16 v3, v3, 0xf0

    const/16 v6, 0x10

    if-eq v3, v6, :cond_c

    const/16 v6, 0x20

    if-eq v3, v6, :cond_b

    const/16 v6, 0x30

    if-eq v3, v6, :cond_a

    if-eq v3, v5, :cond_9

    const/16 v5, 0x50

    if-eq v3, v5, :cond_8

    goto :goto_2

    .line 279
    :cond_8
    const-string v3, "fantasy"

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 288
    :cond_9
    const-string v3, "cursive"

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 282
    :cond_a
    const-string v3, "monospace"

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 291
    :cond_b
    const-string v3, "sans-serif"

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 285
    :cond_c
    const-string v3, "serif"

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 295
    :goto_2
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_10

    .line 296
    const-string v3, "font-family:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 297
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_d
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_f

    .line 298
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 299
    const-string v5, " "

    invoke-virtual {v3, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_e

    .line 300
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, " \""

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "\""

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_4

    .line 302
    :cond_e
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 305
    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_d

    .line 306
    const-string v3, ","

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_3

    .line 309
    :cond_f
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 313
    :cond_10
    iget-boolean v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->underline:Z

    if-nez v1, :cond_11

    iget-boolean v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->strikeout:Z

    if-eqz v1, :cond_14

    .line 314
    :cond_11
    const-string v1, "text-decoration:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 315
    iget-boolean v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->underline:Z

    if-eqz v1, :cond_12

    .line 316
    const-string v1, " underline"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 318
    :cond_12
    iget-boolean v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgFont;->strikeout:Z

    if-eqz v1, :cond_13

    .line 319
    const-string v1, " overline"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 321
    :cond_13
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 324
    :cond_14
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    if-lez v1, :cond_15

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    sub-int/2addr v1, v4

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 325
    :cond_15
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
