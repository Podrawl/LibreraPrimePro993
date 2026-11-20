.class Lnet/arnx/wmf2svg/gdi/svg/SvgPen;
.super Lnet/arnx/wmf2svg/gdi/svg/SvgObject;
.source "SvgPen.java"

# interfaces
.implements Lnet/arnx/wmf2svg/gdi/GdiPen;


# instance fields
.field private color:I

.field private style:I

.field private width:I


# direct methods
.method public constructor <init>(Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;III)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lnet/arnx/wmf2svg/gdi/svg/SvgObject;-><init>(Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;)V

    .line 38
    iput p2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->style:I

    if-lez p3, :cond_0

    goto :goto_0

    :cond_0
    const/4 p3, 0x1

    .line 39
    :goto_0
    iput p3, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->width:I

    .line 40
    iput p4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->color:I

    return-void
.end method


# virtual methods
.method public createTextNode(Ljava/lang/String;)Lorg/w3c/dom/Text;
    .locals 3

    .line 82
    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->getGDI()Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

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

    invoke-virtual {p0}, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->toString()Ljava/lang/String;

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

    .line 69
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v1

    .line 71
    :cond_2
    check-cast p1, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;

    .line 72
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->color:I

    iget v3, p1, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->color:I

    if-eq v2, v3, :cond_3

    return v1

    .line 74
    :cond_3
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->style:I

    iget v3, p1, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->style:I

    if-eq v2, v3, :cond_4

    return v1

    .line 76
    :cond_4
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->width:I

    iget p1, p1, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->width:I

    if-eq v2, p1, :cond_5

    return v1

    :cond_5
    return v0
.end method

.method public getColor()I
    .locals 1

    .line 52
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->color:I

    return v0
.end method

.method public getStyle()I
    .locals 1

    .line 44
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->style:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    .line 48
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->width:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    .line 58
    iget v0, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->color:I

    const/16 v1, 0x1f

    add-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 59
    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->style:I

    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 60
    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->width:I

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    .line 86
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 88
    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->style:I

    const/4 v2, 0x5

    const/4 v3, 0x1

    if-ne v1, v2, :cond_0

    .line 89
    const-string v1, "stroke: none; "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto/16 :goto_1

    .line 92
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "stroke: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->color:I

    invoke-static {v2}, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->toColor(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "; "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 95
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "stroke-width: "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->width:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 98
    const-string v1, "stroke-linejoin: round; "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 101
    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->width:I

    if-ne v1, v3, :cond_5

    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->style:I

    if-gt v3, v1, :cond_5

    const/4 v4, 0x4

    if-gt v1, v4, :cond_5

    .line 102
    const-string v1, "stroke-dasharray: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 103
    iget v1, p0, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->style:I

    const-string v5, ""

    const-string v6, ","

    if-eq v1, v3, :cond_4

    const/4 v7, 0x2

    const/4 v8, 0x3

    if-eq v1, v7, :cond_3

    const/16 v7, 0x9

    if-eq v1, v8, :cond_2

    if-eq v1, v4, :cond_1

    goto/16 :goto_0

    .line 123
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 125
    invoke-virtual {p0, v7}, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->toRealSize(I)I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 127
    invoke-virtual {p0, v8}, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->toRealSize(I)I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 129
    invoke-virtual {p0, v8}, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->toRealSize(I)I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 131
    invoke-virtual {p0, v8}, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->toRealSize(I)I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 133
    invoke-virtual {p0, v8}, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->toRealSize(I)I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 135
    invoke-virtual {p0, v8}, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->toRealSize(I)I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 123
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto/16 :goto_0

    .line 112
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 114
    invoke-virtual {p0, v7}, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->toRealSize(I)I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 116
    invoke-virtual {p0, v8}, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->toRealSize(I)I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 118
    invoke-virtual {p0, v8}, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->toRealSize(I)I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 120
    invoke-virtual {p0, v8}, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->toRealSize(I)I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 112
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 109
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v8}, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->toRealSize(I)I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0, v8}, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->toRealSize(I)I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 105
    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v4, 0x12

    .line 106
    invoke-virtual {p0, v4}, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->toRealSize(I)I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v4, 0x6

    invoke-virtual {p0, v4}, Lnet/arnx/wmf2svg/gdi/svg/SvgPen;->toRealSize(I)I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 105
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 138
    :goto_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 142
    :cond_5
    :goto_1
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    if-lez v1, :cond_6

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v1

    sub-int/2addr v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 143
    :cond_6
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
