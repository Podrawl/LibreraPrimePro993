.class public Lat/stefl/svm/tosvg/SVGStateWriter;
.super Ljava/lang/Object;
.source "SVGStateWriter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;
    }
.end annotation


# instance fields
.field private attributeWriteable:Z

.field private ended:Z

.field private openElement:Z

.field private out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

.field private started:Z


# direct methods
.method public constructor <init>(Lat/stefl/commons/lwxml/writer/LWXMLWriter;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    return-void
.end method

.method public constructor <init>(Ljava/io/Writer;)V
    .locals 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;

    invoke-direct {v0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLStreamWriter;-><init>(Ljava/io/Writer;)V

    iput-object v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    return-void
.end method

.method private closeOpenElement()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 59
    iget-object v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEndEmptyElement()V

    const/4 v0, 0x0

    .line 61
    iput-boolean v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->openElement:Z

    .line 62
    iput-boolean v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->attributeWriteable:Z

    return-void
.end method

.method private postWrite(Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 73
    iput-boolean v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->openElement:Z

    .line 74
    iput-boolean v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->attributeWriteable:Z

    if-eqz p1, :cond_0

    .line 77
    iget-object v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    const-string v1, "style"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    iget-object v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-interface {p1, v0}, Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;->writeStyle(Ljava/io/Writer;)V

    :cond_0
    return-void
.end method

.method private preWrite()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 66
    iget-boolean v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->started:Z

    if-eqz v0, :cond_2

    .line 68
    iget-boolean v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->ended:Z

    if-nez v0, :cond_1

    .line 69
    iget-boolean v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->openElement:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lat/stefl/svm/tosvg/SVGStateWriter;->closeOpenElement()V

    :cond_0
    return-void

    .line 68
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "footer already writen"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 66
    :cond_2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "header was not written since now"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private writeCenterAttributes(Lat/stefl/commons/math/vector/Vector2d;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 114
    const-string v0, "cx"

    const-string v1, "cy"

    invoke-direct {p0, p1, v0, v1}, Lat/stefl/svm/tosvg/SVGStateWriter;->writeVector2iAttributes(Lat/stefl/commons/math/vector/Vector2d;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private writePoint1Attributes(Lat/stefl/commons/math/vector/Vector2d;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 93
    const-string/jumbo v0, "x1"

    const-string/jumbo v1, "y1"

    invoke-direct {p0, p1, v0, v1}, Lat/stefl/svm/tosvg/SVGStateWriter;->writeVector2iAttributes(Lat/stefl/commons/math/vector/Vector2d;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private writePoint2Attributes(Lat/stefl/commons/math/vector/Vector2d;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 97
    const-string/jumbo v0, "x2"

    const-string/jumbo v1, "y2"

    invoke-direct {p0, p1, v0, v1}, Lat/stefl/svm/tosvg/SVGStateWriter;->writeVector2iAttributes(Lat/stefl/commons/math/vector/Vector2d;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private writePointAttributes(Lat/stefl/commons/math/vector/Vector2d;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 89
    const-string/jumbo v0, "x"

    const-string/jumbo v1, "y"

    invoke-direct {p0, p1, v0, v1}, Lat/stefl/svm/tosvg/SVGStateWriter;->writeVector2iAttributes(Lat/stefl/commons/math/vector/Vector2d;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private writePointsAttributes(Ljava/util/Collection;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lat/stefl/commons/math/vector/Vector2d;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 102
    iget-object v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    const-string v1, "points"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lat/stefl/commons/math/vector/Vector2d;

    .line 105
    iget-object v1, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lat/stefl/commons/math/vector/Vector2d;->getX()D

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(Ljava/lang/String;)V

    .line 106
    iget-object v1, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    const-string v3, ","

    invoke-virtual {v1, v3}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(Ljava/lang/String;)V

    .line 107
    iget-object v1, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lat/stefl/commons/math/vector/Vector2d;->getY()D

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(Ljava/lang/String;)V

    .line 109
    iget-object v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    const-string v1, " "

    invoke-virtual {v0, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private writeRadiusAttribute(D)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 118
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {v0, p1, p2}, Lat/stefl/commons/math/vector/Vector2d;-><init>(D)V

    invoke-direct {p0, v0}, Lat/stefl/svm/tosvg/SVGStateWriter;->writeRadiusAttributes(Lat/stefl/commons/math/vector/Vector2d;)V

    return-void
.end method

.method private writeRadiusAttributes(Lat/stefl/commons/math/vector/Vector2d;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 122
    const-string v0, "rx"

    const-string v1, "ry"

    invoke-direct {p0, p1, v0, v1}, Lat/stefl/svm/tosvg/SVGStateWriter;->writeVector2iAttributes(Lat/stefl/commons/math/vector/Vector2d;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private writeRectangleAttributes(Lat/stefl/commons/math/RectangleD;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 127
    invoke-virtual {p1}, Lat/stefl/commons/math/RectangleD;->getLeftTop()Lat/stefl/commons/math/vector/Vector2d;

    move-result-object v0

    invoke-direct {p0, v0}, Lat/stefl/svm/tosvg/SVGStateWriter;->writePointAttributes(Lat/stefl/commons/math/vector/Vector2d;)V

    .line 128
    iget-object v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lat/stefl/commons/math/RectangleD;->getWidth()D

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v3, "width"

    invoke-virtual {v0, v3, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    iget-object v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lat/stefl/commons/math/RectangleD;->getHeight()D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "height"

    invoke-virtual {v0, v1, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private writeVector2iAttributes(Lat/stefl/commons/math/vector/Vector2d;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 84
    iget-object v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2d;->getX()D

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p2, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    iget-object p2, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2d;->getY()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p3, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 260
    iget-object v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->close()V

    return-void
.end method

.method public flush()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 256
    iget-object v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->flush()V

    return-void
.end method

.method public writeAttribute(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    iget-boolean v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->attributeWriteable:Z

    if-eqz v0, :cond_0

    .line 55
    iget-object v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0, p1, p2}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 52
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "cannot write attribute in current state"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public writeCircle(Lat/stefl/commons/math/vector/Vector2d;D)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 178
    invoke-virtual {p0, p1, p2, p3, v0}, Lat/stefl/svm/tosvg/SVGStateWriter;->writeCircle(Lat/stefl/commons/math/vector/Vector2d;DLat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;)V

    return-void
.end method

.method public writeCircle(Lat/stefl/commons/math/vector/Vector2d;DLat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 183
    invoke-direct {p0}, Lat/stefl/svm/tosvg/SVGStateWriter;->preWrite()V

    .line 185
    iget-object v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    const-string v1, "ellipse"

    invoke-virtual {v0, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeStartElement(Ljava/lang/String;)V

    .line 186
    invoke-direct {p0, p1}, Lat/stefl/svm/tosvg/SVGStateWriter;->writeCenterAttributes(Lat/stefl/commons/math/vector/Vector2d;)V

    .line 187
    invoke-direct {p0, p2, p3}, Lat/stefl/svm/tosvg/SVGStateWriter;->writeRadiusAttribute(D)V

    .line 189
    invoke-direct {p0, p4}, Lat/stefl/svm/tosvg/SVGStateWriter;->postWrite(Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;)V

    return-void
.end method

.method public writeEllipse(Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/commons/math/vector/Vector2d;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 194
    invoke-virtual {p0, p1, p2, v0}, Lat/stefl/svm/tosvg/SVGStateWriter;->writeEllipse(Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;)V

    return-void
.end method

.method public writeEllipse(Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 199
    invoke-direct {p0}, Lat/stefl/svm/tosvg/SVGStateWriter;->preWrite()V

    .line 201
    iget-object p2, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    const-string v0, "ellipse"

    invoke-virtual {p2, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeStartElement(Ljava/lang/String;)V

    .line 202
    invoke-direct {p0, p1}, Lat/stefl/svm/tosvg/SVGStateWriter;->writeCenterAttributes(Lat/stefl/commons/math/vector/Vector2d;)V

    .line 204
    invoke-direct {p0, p3}, Lat/stefl/svm/tosvg/SVGStateWriter;->postWrite(Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;)V

    return-void
.end method

.method public writeFooter()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    invoke-direct {p0}, Lat/stefl/svm/tosvg/SVGStateWriter;->preWrite()V

    .line 45
    iget-object v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    const-string v1, "svg"

    invoke-virtual {v0, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEndElement(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 47
    iput-boolean v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->ended:Z

    const/4 v0, 0x0

    .line 48
    iput-boolean v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->attributeWriteable:Z

    return-void
.end method

.method public writeHeader()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 34
    iget-object v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    const-string v1, "svg"

    invoke-virtual {v0, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeStartElement(Ljava/lang/String;)V

    .line 35
    iget-object v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    const-string/jumbo v1, "xmlns"

    const-string v2, "http://www.w3.org/2000/svg"

    invoke-virtual {v0, v1, v2}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    iget-object v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    const-string v1, "version"

    const-string v2, "1.1"

    invoke-virtual {v0, v1, v2}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 38
    iput-boolean v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->started:Z

    .line 39
    iput-boolean v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->attributeWriteable:Z

    return-void
.end method

.method public writeLine(Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/commons/math/vector/Vector2d;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 133
    invoke-virtual {p0, p1, p2, v0}, Lat/stefl/svm/tosvg/SVGStateWriter;->writeLine(Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;)V

    return-void
.end method

.method public writeLine(Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 138
    invoke-direct {p0}, Lat/stefl/svm/tosvg/SVGStateWriter;->preWrite()V

    .line 140
    iget-object v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    const-string v1, "line"

    invoke-virtual {v0, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeStartElement(Ljava/lang/String;)V

    .line 141
    invoke-direct {p0, p1}, Lat/stefl/svm/tosvg/SVGStateWriter;->writePoint1Attributes(Lat/stefl/commons/math/vector/Vector2d;)V

    .line 142
    invoke-direct {p0, p2}, Lat/stefl/svm/tosvg/SVGStateWriter;->writePoint2Attributes(Lat/stefl/commons/math/vector/Vector2d;)V

    .line 144
    invoke-direct {p0, p3}, Lat/stefl/svm/tosvg/SVGStateWriter;->postWrite(Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;)V

    return-void
.end method

.method public writePolyLine(Ljava/util/Collection;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lat/stefl/commons/math/vector/Vector2d;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 208
    invoke-virtual {p0, p1, v0}, Lat/stefl/svm/tosvg/SVGStateWriter;->writePolyLine(Ljava/util/Collection;Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;)V

    return-void
.end method

.method public writePolyLine(Ljava/util/Collection;Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lat/stefl/commons/math/vector/Vector2d;",
            ">;",
            "Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 213
    invoke-direct {p0}, Lat/stefl/svm/tosvg/SVGStateWriter;->preWrite()V

    .line 215
    iget-object v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    const-string v1, "polyline"

    invoke-virtual {v0, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeStartElement(Ljava/lang/String;)V

    .line 216
    invoke-direct {p0, p1}, Lat/stefl/svm/tosvg/SVGStateWriter;->writePointsAttributes(Ljava/util/Collection;)V

    .line 218
    invoke-direct {p0, p2}, Lat/stefl/svm/tosvg/SVGStateWriter;->postWrite(Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;)V

    return-void
.end method

.method public writePolygon(Ljava/util/Collection;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lat/stefl/commons/math/vector/Vector2d;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 222
    invoke-virtual {p0, p1, v0}, Lat/stefl/svm/tosvg/SVGStateWriter;->writePolygon(Ljava/util/Collection;Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;)V

    return-void
.end method

.method public writePolygon(Ljava/util/Collection;Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lat/stefl/commons/math/vector/Vector2d;",
            ">;",
            "Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 227
    invoke-direct {p0}, Lat/stefl/svm/tosvg/SVGStateWriter;->preWrite()V

    .line 229
    iget-object v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    const-string v1, "polygon"

    invoke-virtual {v0, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeStartElement(Ljava/lang/String;)V

    .line 230
    invoke-direct {p0, p1}, Lat/stefl/svm/tosvg/SVGStateWriter;->writePointsAttributes(Ljava/util/Collection;)V

    .line 232
    invoke-direct {p0, p2}, Lat/stefl/svm/tosvg/SVGStateWriter;->postWrite(Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;)V

    return-void
.end method

.method public writeRectange(Lat/stefl/commons/math/RectangleD;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 148
    move-object v1, v0

    check-cast v1, Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;

    invoke-virtual {p0, p1, v0}, Lat/stefl/svm/tosvg/SVGStateWriter;->writeRectange(Lat/stefl/commons/math/RectangleD;Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;)V

    return-void
.end method

.method public writeRectange(Lat/stefl/commons/math/RectangleD;Lat/stefl/commons/math/vector/Vector2d;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 163
    invoke-virtual {p0, p1, p2, v0}, Lat/stefl/svm/tosvg/SVGStateWriter;->writeRectange(Lat/stefl/commons/math/RectangleD;Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;)V

    return-void
.end method

.method public writeRectange(Lat/stefl/commons/math/RectangleD;Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 168
    invoke-direct {p0}, Lat/stefl/svm/tosvg/SVGStateWriter;->preWrite()V

    .line 170
    iget-object v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    const-string v1, "rect"

    invoke-virtual {v0, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeStartElement(Ljava/lang/String;)V

    .line 171
    invoke-direct {p0, p1}, Lat/stefl/svm/tosvg/SVGStateWriter;->writeRectangleAttributes(Lat/stefl/commons/math/RectangleD;)V

    .line 172
    invoke-direct {p0, p2}, Lat/stefl/svm/tosvg/SVGStateWriter;->writeRadiusAttributes(Lat/stefl/commons/math/vector/Vector2d;)V

    .line 174
    invoke-direct {p0, p3}, Lat/stefl/svm/tosvg/SVGStateWriter;->postWrite(Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;)V

    return-void
.end method

.method public writeRectange(Lat/stefl/commons/math/RectangleD;Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 153
    invoke-direct {p0}, Lat/stefl/svm/tosvg/SVGStateWriter;->preWrite()V

    .line 155
    iget-object v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    const-string v1, "rect"

    invoke-virtual {v0, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeStartElement(Ljava/lang/String;)V

    .line 156
    invoke-direct {p0, p1}, Lat/stefl/svm/tosvg/SVGStateWriter;->writeRectangleAttributes(Lat/stefl/commons/math/RectangleD;)V

    .line 158
    invoke-direct {p0, p2}, Lat/stefl/svm/tosvg/SVGStateWriter;->postWrite(Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;)V

    return-void
.end method

.method public writeText(Lat/stefl/commons/math/vector/Vector2d;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 236
    invoke-virtual {p0, p1, p2, v0}, Lat/stefl/svm/tosvg/SVGStateWriter;->writeText(Lat/stefl/commons/math/vector/Vector2d;Ljava/lang/String;Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;)V

    return-void
.end method

.method public writeText(Lat/stefl/commons/math/vector/Vector2d;Ljava/lang/String;Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 241
    invoke-direct {p0}, Lat/stefl/svm/tosvg/SVGStateWriter;->preWrite()V

    .line 243
    iget-object v0, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    const-string v1, "text"

    invoke-virtual {v0, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeStartElement(Ljava/lang/String;)V

    .line 244
    invoke-direct {p0, p1}, Lat/stefl/svm/tosvg/SVGStateWriter;->writePointAttributes(Lat/stefl/commons/math/vector/Vector2d;)V

    .line 246
    invoke-direct {p0, p3}, Lat/stefl/svm/tosvg/SVGStateWriter;->postWrite(Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;)V

    .line 248
    iget-object p1, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {p1, p2}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeCharacters(Ljava/lang/String;)V

    .line 250
    iget-object p1, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {p1, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEndElement(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 251
    iput-boolean p1, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->openElement:Z

    .line 252
    iput-boolean p1, p0, Lat/stefl/svm/tosvg/SVGStateWriter;->attributeWriteable:Z

    return-void
.end method
