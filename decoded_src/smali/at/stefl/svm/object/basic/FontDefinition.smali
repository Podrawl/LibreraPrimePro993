.class public Lat/stefl/svm/object/basic/FontDefinition;
.super Lat/stefl/svm/object/SVMVersionObject;
.source "FontDefinition.java"


# instance fields
.field private charset:I

.field private cjkLanguage:I

.field private emphasisMark:I

.field private family:I

.field private familyName:Ljava/lang/String;

.field private italic:I

.field private kerning:B

.field private language:I

.field private orientation:I

.field private outline:Z

.field private overline:I

.field private pitch:I

.field private relief:B

.field private shadow:Z

.field private size:Lat/stefl/commons/math/vector/Vector2i;

.field private strikeout:I

.field private styleName:Ljava/lang/String;

.field private underline:I

.field private vertical:Z

.field private weigth:I

.field private width:I

.field private wordline:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Lat/stefl/svm/object/SVMVersionObject;-><init>()V

    return-void
.end method


# virtual methods
.method protected deserializeContent(Lat/stefl/svm/io/SVMDataInputStream;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 331
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShortPrefixedAsciiString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lat/stefl/svm/object/basic/FontDefinition;->familyName:Ljava/lang/String;

    .line 332
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShortPrefixedAsciiString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lat/stefl/svm/object/basic/FontDefinition;->styleName:Ljava/lang/String;

    .line 333
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readSize()Lat/stefl/commons/math/vector/Vector2i;

    move-result-object p3

    iput-object p3, p0, Lat/stefl/svm/object/basic/FontDefinition;->size:Lat/stefl/commons/math/vector/Vector2i;

    .line 334
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result p3

    iput p3, p0, Lat/stefl/svm/object/basic/FontDefinition;->charset:I

    .line 335
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result p3

    iput p3, p0, Lat/stefl/svm/object/basic/FontDefinition;->family:I

    .line 336
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result p3

    iput p3, p0, Lat/stefl/svm/object/basic/FontDefinition;->pitch:I

    .line 337
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result p3

    iput p3, p0, Lat/stefl/svm/object/basic/FontDefinition;->weigth:I

    .line 338
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result p3

    iput p3, p0, Lat/stefl/svm/object/basic/FontDefinition;->underline:I

    .line 339
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result p3

    iput p3, p0, Lat/stefl/svm/object/basic/FontDefinition;->strikeout:I

    .line 340
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result p3

    iput p3, p0, Lat/stefl/svm/object/basic/FontDefinition;->italic:I

    .line 341
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result p3

    iput p3, p0, Lat/stefl/svm/object/basic/FontDefinition;->language:I

    .line 342
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result p3

    iput p3, p0, Lat/stefl/svm/object/basic/FontDefinition;->width:I

    .line 343
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result p3

    iput p3, p0, Lat/stefl/svm/object/basic/FontDefinition;->orientation:I

    .line 344
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readBoolean()Z

    move-result p3

    iput-boolean p3, p0, Lat/stefl/svm/object/basic/FontDefinition;->wordline:Z

    .line 345
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readBoolean()Z

    move-result p3

    iput-boolean p3, p0, Lat/stefl/svm/object/basic/FontDefinition;->outline:Z

    .line 346
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readBoolean()Z

    move-result p3

    iput-boolean p3, p0, Lat/stefl/svm/object/basic/FontDefinition;->shadow:Z

    .line 347
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readByte()B

    move-result p3

    iput-byte p3, p0, Lat/stefl/svm/object/basic/FontDefinition;->kerning:B

    const/4 p3, 0x2

    if-lt p2, p3, :cond_0

    .line 350
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readByte()B

    move-result p3

    iput-byte p3, p0, Lat/stefl/svm/object/basic/FontDefinition;->relief:B

    .line 351
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result p3

    iput p3, p0, Lat/stefl/svm/object/basic/FontDefinition;->cjkLanguage:I

    .line 352
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readBoolean()Z

    move-result p3

    iput-boolean p3, p0, Lat/stefl/svm/object/basic/FontDefinition;->vertical:Z

    .line 353
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result p3

    iput p3, p0, Lat/stefl/svm/object/basic/FontDefinition;->emphasisMark:I

    const/4 p3, 0x3

    if-lt p2, p3, :cond_0

    .line 356
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result p1

    iput p1, p0, Lat/stefl/svm/object/basic/FontDefinition;->overline:I

    :cond_0
    return-void
.end method

.method public getCJKLanguage()I
    .locals 1

    .line 167
    iget v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->cjkLanguage:I

    return v0
.end method

.method public getCharset()I
    .locals 1

    .line 103
    iget v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->charset:I

    return v0
.end method

.method public getEmphasisMark()I
    .locals 1

    .line 175
    iget v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->emphasisMark:I

    return v0
.end method

.method public getFamily()I
    .locals 1

    .line 111
    iget v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->family:I

    return v0
.end method

.method public getFamilyName()Ljava/lang/String;
    .locals 1

    .line 91
    iget-object v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->familyName:Ljava/lang/String;

    return-object v0
.end method

.method public getItalic()I
    .locals 1

    .line 131
    iget v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->italic:I

    return v0
.end method

.method public getKerning()B
    .locals 1

    .line 159
    iget-byte v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->kerning:B

    return v0
.end method

.method public getLanguage()I
    .locals 1

    .line 135
    iget v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->language:I

    return v0
.end method

.method public getOrientation()I
    .locals 1

    .line 143
    iget v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->orientation:I

    return v0
.end method

.method public getOverline()I
    .locals 1

    .line 179
    iget v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->overline:I

    return v0
.end method

.method public getPitch()I
    .locals 1

    .line 115
    iget v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->pitch:I

    return v0
.end method

.method public getRelief()B
    .locals 1

    .line 163
    iget-byte v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->relief:B

    return v0
.end method

.method public getSize()Lat/stefl/commons/math/vector/Vector2i;
    .locals 1

    .line 99
    iget-object v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->size:Lat/stefl/commons/math/vector/Vector2i;

    return-object v0
.end method

.method public getStrikeout()I
    .locals 1

    .line 127
    iget v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->strikeout:I

    return v0
.end method

.method public getStyleName()Ljava/lang/String;
    .locals 1

    .line 95
    iget-object v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->styleName:Ljava/lang/String;

    return-object v0
.end method

.method public getTextEncoding()Lat/stefl/svm/enumeration/TextEncoding;
    .locals 1

    .line 107
    invoke-virtual {p0}, Lat/stefl/svm/object/basic/FontDefinition;->getCharset()I

    move-result v0

    invoke-static {v0}, Lat/stefl/svm/enumeration/TextEncoding;->getByCode(I)Lat/stefl/svm/enumeration/TextEncoding;

    move-result-object v0

    return-object v0
.end method

.method public getUnderline()I
    .locals 1

    .line 123
    iget v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->underline:I

    return v0
.end method

.method public getVersion()I
    .locals 1

    const/4 v0, 0x3

    return v0
.end method

.method public getWeigth()I
    .locals 1

    .line 119
    iget v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->weigth:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    .line 139
    iget v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->width:I

    return v0
.end method

.method public isOutline()Z
    .locals 1

    .line 151
    iget-boolean v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->outline:Z

    return v0
.end method

.method public isShadow()Z
    .locals 1

    .line 155
    iget-boolean v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->shadow:Z

    return v0
.end method

.method public isVertical()Z
    .locals 1

    .line 171
    iget-boolean v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->vertical:Z

    return v0
.end method

.method public isWordline()Z
    .locals 1

    .line 147
    iget-boolean v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->wordline:Z

    return v0
.end method

.method protected serializeContent(Lat/stefl/svm/io/SVMDataOutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 297
    iget-object v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->familyName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShortPrefixedAsciiString(Ljava/lang/String;)V

    .line 298
    iget-object v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->styleName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShortPrefixedAsciiString(Ljava/lang/String;)V

    .line 299
    iget-object v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->size:Lat/stefl/commons/math/vector/Vector2i;

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeSize(Lat/stefl/commons/math/vector/Vector2i;)V

    .line 300
    iget v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->charset:I

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    .line 301
    iget v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->family:I

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    .line 302
    iget v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->pitch:I

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    .line 303
    iget v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->weigth:I

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    .line 304
    iget v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->underline:I

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    .line 305
    iget v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->strikeout:I

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    .line 306
    iget v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->italic:I

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    .line 307
    iget v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->language:I

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    .line 308
    iget v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->width:I

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    .line 309
    iget v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->orientation:I

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    .line 310
    iget-boolean v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->wordline:Z

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeBoolean(Z)V

    .line 311
    iget-boolean v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->outline:Z

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeBoolean(Z)V

    .line 312
    iget-boolean v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->shadow:Z

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeBoolean(Z)V

    .line 313
    iget-byte v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->kerning:B

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeByte(B)V

    .line 316
    iget-byte v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->relief:B

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeByte(B)V

    .line 317
    iget v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->cjkLanguage:I

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    .line 318
    iget-boolean v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->vertical:Z

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeBoolean(Z)V

    .line 319
    iget v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->emphasisMark:I

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    .line 322
    iget v0, p0, Lat/stefl/svm/object/basic/FontDefinition;->overline:I

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    return-void
.end method

.method public setCJKLanguage(I)V
    .locals 0

    .line 269
    invoke-static {p1}, Lat/stefl/commons/util/PrimitiveUtil;->checkUnsignedShort(I)V

    .line 270
    iput p1, p0, Lat/stefl/svm/object/basic/FontDefinition;->cjkLanguage:I

    return-void
.end method

.method public setCharset(I)V
    .locals 0

    .line 195
    invoke-static {p1}, Lat/stefl/commons/util/PrimitiveUtil;->checkUnsignedShort(I)V

    .line 196
    iput p1, p0, Lat/stefl/svm/object/basic/FontDefinition;->charset:I

    return-void
.end method

.method public setEmphasisMark(I)V
    .locals 0

    .line 278
    invoke-static {p1}, Lat/stefl/commons/util/PrimitiveUtil;->checkUnsignedShort(I)V

    .line 279
    iput p1, p0, Lat/stefl/svm/object/basic/FontDefinition;->emphasisMark:I

    return-void
.end method

.method public setFamily(I)V
    .locals 0

    .line 204
    invoke-static {p1}, Lat/stefl/commons/util/PrimitiveUtil;->checkUnsignedShort(I)V

    .line 205
    iput p1, p0, Lat/stefl/svm/object/basic/FontDefinition;->family:I

    return-void
.end method

.method public setFamilyName(Ljava/lang/String;)V
    .locals 0

    .line 183
    iput-object p1, p0, Lat/stefl/svm/object/basic/FontDefinition;->familyName:Ljava/lang/String;

    return-void
.end method

.method public setItalic(I)V
    .locals 0

    .line 229
    invoke-static {p1}, Lat/stefl/commons/util/PrimitiveUtil;->checkUnsignedShort(I)V

    .line 230
    iput p1, p0, Lat/stefl/svm/object/basic/FontDefinition;->italic:I

    return-void
.end method

.method public setKerning(B)V
    .locals 0

    .line 261
    iput-byte p1, p0, Lat/stefl/svm/object/basic/FontDefinition;->kerning:B

    return-void
.end method

.method public setLanguage(I)V
    .locals 0

    .line 234
    invoke-static {p1}, Lat/stefl/commons/util/PrimitiveUtil;->checkUnsignedShort(I)V

    .line 235
    iput p1, p0, Lat/stefl/svm/object/basic/FontDefinition;->language:I

    return-void
.end method

.method public setOrientation(I)V
    .locals 0

    .line 244
    invoke-static {p1}, Lat/stefl/commons/util/PrimitiveUtil;->checkUnsignedShort(I)V

    .line 245
    iput p1, p0, Lat/stefl/svm/object/basic/FontDefinition;->orientation:I

    return-void
.end method

.method public setOutline(Z)V
    .locals 0

    .line 253
    iput-boolean p1, p0, Lat/stefl/svm/object/basic/FontDefinition;->outline:Z

    return-void
.end method

.method public setOverline(I)V
    .locals 0

    .line 283
    invoke-static {p1}, Lat/stefl/commons/util/PrimitiveUtil;->checkUnsignedShort(I)V

    .line 284
    iput p1, p0, Lat/stefl/svm/object/basic/FontDefinition;->overline:I

    return-void
.end method

.method public setPitch(I)V
    .locals 0

    .line 209
    invoke-static {p1}, Lat/stefl/commons/util/PrimitiveUtil;->checkUnsignedShort(I)V

    .line 210
    iput p1, p0, Lat/stefl/svm/object/basic/FontDefinition;->pitch:I

    return-void
.end method

.method public setRelief(B)V
    .locals 0

    .line 265
    iput-byte p1, p0, Lat/stefl/svm/object/basic/FontDefinition;->relief:B

    return-void
.end method

.method public setShadow(Z)V
    .locals 0

    .line 257
    iput-boolean p1, p0, Lat/stefl/svm/object/basic/FontDefinition;->shadow:Z

    return-void
.end method

.method public setSize(Lat/stefl/commons/math/vector/Vector2i;)V
    .locals 0

    .line 191
    iput-object p1, p0, Lat/stefl/svm/object/basic/FontDefinition;->size:Lat/stefl/commons/math/vector/Vector2i;

    return-void
.end method

.method public setStrikeout(I)V
    .locals 0

    .line 224
    invoke-static {p1}, Lat/stefl/commons/util/PrimitiveUtil;->checkUnsignedShort(I)V

    .line 225
    iput p1, p0, Lat/stefl/svm/object/basic/FontDefinition;->strikeout:I

    return-void
.end method

.method public setStyleName(Ljava/lang/String;)V
    .locals 0

    .line 187
    iput-object p1, p0, Lat/stefl/svm/object/basic/FontDefinition;->styleName:Ljava/lang/String;

    return-void
.end method

.method public setTextEncoding(Lat/stefl/svm/enumeration/TextEncoding;)V
    .locals 0

    .line 200
    invoke-virtual {p1}, Lat/stefl/svm/enumeration/TextEncoding;->getCode()I

    move-result p1

    invoke-virtual {p0, p1}, Lat/stefl/svm/object/basic/FontDefinition;->setCharset(I)V

    return-void
.end method

.method public setUnderline(I)V
    .locals 0

    .line 219
    invoke-static {p1}, Lat/stefl/commons/util/PrimitiveUtil;->checkUnsignedShort(I)V

    .line 220
    iput p1, p0, Lat/stefl/svm/object/basic/FontDefinition;->underline:I

    return-void
.end method

.method public setVertical(Z)V
    .locals 0

    .line 274
    iput-boolean p1, p0, Lat/stefl/svm/object/basic/FontDefinition;->vertical:Z

    return-void
.end method

.method public setWeigth(I)V
    .locals 0

    .line 214
    invoke-static {p1}, Lat/stefl/commons/util/PrimitiveUtil;->checkUnsignedShort(I)V

    .line 215
    iput p1, p0, Lat/stefl/svm/object/basic/FontDefinition;->weigth:I

    return-void
.end method

.method public setWidth(I)V
    .locals 0

    .line 239
    invoke-static {p1}, Lat/stefl/commons/util/PrimitiveUtil;->checkUnsignedShort(I)V

    .line 240
    iput p1, p0, Lat/stefl/svm/object/basic/FontDefinition;->width:I

    return-void
.end method

.method public setWordline(Z)V
    .locals 0

    .line 249
    iput-boolean p1, p0, Lat/stefl/svm/object/basic/FontDefinition;->wordline:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FontDefinition [familyName="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 43
    iget-object v1, p0, Lat/stefl/svm/object/basic/FontDefinition;->familyName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 44
    const-string v1, ", styleName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    iget-object v1, p0, Lat/stefl/svm/object/basic/FontDefinition;->styleName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    const-string v1, ", size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 47
    iget-object v1, p0, Lat/stefl/svm/object/basic/FontDefinition;->size:Lat/stefl/commons/math/vector/Vector2i;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 48
    const-string v1, ", charset="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    iget v1, p0, Lat/stefl/svm/object/basic/FontDefinition;->charset:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 50
    const-string v1, ", family="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 51
    iget v1, p0, Lat/stefl/svm/object/basic/FontDefinition;->family:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 52
    const-string v1, ", pitch="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 53
    iget v1, p0, Lat/stefl/svm/object/basic/FontDefinition;->pitch:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 54
    const-string v1, ", weigth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    iget v1, p0, Lat/stefl/svm/object/basic/FontDefinition;->weigth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 56
    const-string v1, ", underline="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    iget v1, p0, Lat/stefl/svm/object/basic/FontDefinition;->underline:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 58
    const-string v1, ", strikeout="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    iget v1, p0, Lat/stefl/svm/object/basic/FontDefinition;->strikeout:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 60
    const-string v1, ", italic="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    iget v1, p0, Lat/stefl/svm/object/basic/FontDefinition;->italic:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 62
    const-string v1, ", language="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    iget v1, p0, Lat/stefl/svm/object/basic/FontDefinition;->language:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 64
    const-string v1, ", width="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    iget v1, p0, Lat/stefl/svm/object/basic/FontDefinition;->width:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 66
    const-string v1, ", orientation="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    iget v1, p0, Lat/stefl/svm/object/basic/FontDefinition;->orientation:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 68
    const-string v1, ", wordline="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    iget-boolean v1, p0, Lat/stefl/svm/object/basic/FontDefinition;->wordline:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 70
    const-string v1, ", outline="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 71
    iget-boolean v1, p0, Lat/stefl/svm/object/basic/FontDefinition;->outline:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 72
    const-string v1, ", shadow="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    iget-boolean v1, p0, Lat/stefl/svm/object/basic/FontDefinition;->shadow:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 74
    const-string v1, ", kerning="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    iget-byte v1, p0, Lat/stefl/svm/object/basic/FontDefinition;->kerning:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 76
    const-string v1, ", relief="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    iget-byte v1, p0, Lat/stefl/svm/object/basic/FontDefinition;->relief:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 78
    const-string v1, ", cjkLanguage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    iget v1, p0, Lat/stefl/svm/object/basic/FontDefinition;->cjkLanguage:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 80
    const-string v1, ", vertical="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    iget-boolean v1, p0, Lat/stefl/svm/object/basic/FontDefinition;->vertical:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 82
    const-string v1, ", emphasisMark="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    iget v1, p0, Lat/stefl/svm/object/basic/FontDefinition;->emphasisMark:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 84
    const-string v1, ", overline="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    iget v1, p0, Lat/stefl/svm/object/basic/FontDefinition;->overline:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 86
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
