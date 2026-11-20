.class public Lcom/artifex/mupdf/fitz/PDFObject;
.super Ljava/lang/Object;
.source "PDFObject.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/artifex/mupdf/fitz/PDFObject$PDFObjectIterator;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lcom/artifex/mupdf/fitz/PDFObject;",
        ">;"
    }
.end annotation


# static fields
.field public static final Null:Lcom/artifex/mupdf/fitz/PDFObject;


# instance fields
.field private pointer:J


# direct methods
.method static bridge synthetic -$$Nest$mgetDictionaryKey(Lcom/artifex/mupdf/fitz/PDFObject;I)Lcom/artifex/mupdf/fitz/PDFObject;
    .locals 0

    invoke-direct {p0, p1}, Lcom/artifex/mupdf/fitz/PDFObject;->getDictionaryKey(I)Lcom/artifex/mupdf/fitz/PDFObject;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 32
    invoke-static {}, Lcom/artifex/mupdf/fitz/Context;->init()V

    .line 283
    new-instance v0, Lcom/artifex/mupdf/fitz/PDFObject;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Lcom/artifex/mupdf/fitz/PDFObject;-><init>(J)V

    sput-object v0, Lcom/artifex/mupdf/fitz/PDFObject;->Null:Lcom/artifex/mupdf/fitz/PDFObject;

    return-void
.end method

.method private constructor <init>(J)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-wide p1, p0, Lcom/artifex/mupdf/fitz/PDFObject;->pointer:J

    return-void
.end method

.method private native deleteArray(I)V
.end method

.method private native deleteDictionaryPDFObject(Lcom/artifex/mupdf/fitz/PDFObject;)V
.end method

.method private native deleteDictionaryString(Ljava/lang/String;)V
.end method

.method private native getArray(I)Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method private native getDictionary(Ljava/lang/String;Z)Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method private native getDictionaryKey(I)Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method private native pushBoolean(Z)V
.end method

.method private native pushFloat(F)V
.end method

.method private native pushInteger(I)V
.end method

.method private native pushPDFObject(Lcom/artifex/mupdf/fitz/PDFObject;)V
.end method

.method private native pushString(Ljava/lang/String;)V
.end method

.method private native putArrayBoolean(IZ)V
.end method

.method private native putArrayFloat(IF)V
.end method

.method private native putArrayInteger(II)V
.end method

.method private native putArrayPDFObject(ILcom/artifex/mupdf/fitz/PDFObject;)V
.end method

.method private native putArrayString(ILjava/lang/String;)V
.end method

.method private native putDictionaryPDFObjectBoolean(Lcom/artifex/mupdf/fitz/PDFObject;Z)V
.end method

.method private native putDictionaryPDFObjectDate(Lcom/artifex/mupdf/fitz/PDFObject;J)V
.end method

.method private native putDictionaryPDFObjectFloat(Lcom/artifex/mupdf/fitz/PDFObject;F)V
.end method

.method private native putDictionaryPDFObjectInteger(Lcom/artifex/mupdf/fitz/PDFObject;I)V
.end method

.method private native putDictionaryPDFObjectMatrix(Lcom/artifex/mupdf/fitz/PDFObject;Lcom/artifex/mupdf/fitz/Matrix;)V
.end method

.method private native putDictionaryPDFObjectPDFObject(Lcom/artifex/mupdf/fitz/PDFObject;Lcom/artifex/mupdf/fitz/PDFObject;)V
.end method

.method private native putDictionaryPDFObjectRect(Lcom/artifex/mupdf/fitz/PDFObject;Lcom/artifex/mupdf/fitz/Rect;)V
.end method

.method private native putDictionaryPDFObjectString(Lcom/artifex/mupdf/fitz/PDFObject;Ljava/lang/String;)V
.end method

.method private native putDictionaryStringBoolean(Ljava/lang/String;Z)V
.end method

.method private native putDictionaryStringDate(Ljava/lang/String;J)V
.end method

.method private native putDictionaryStringFloat(Ljava/lang/String;F)V
.end method

.method private native putDictionaryStringInteger(Ljava/lang/String;I)V
.end method

.method private native putDictionaryStringMatrix(Ljava/lang/String;Lcom/artifex/mupdf/fitz/Matrix;)V
.end method

.method private native putDictionaryStringPDFObject(Ljava/lang/String;Lcom/artifex/mupdf/fitz/PDFObject;)V
.end method

.method private native putDictionaryStringRect(Ljava/lang/String;Lcom/artifex/mupdf/fitz/Rect;)V
.end method

.method private native putDictionaryStringString(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method private native writeRawStreamBuffer(Lcom/artifex/mupdf/fitz/Buffer;)V
.end method

.method private native writeRawStreamString(Ljava/lang/String;)V
.end method

.method private native writeStreamBuffer(Lcom/artifex/mupdf/fitz/Buffer;)V
.end method

.method private native writeStreamString(Ljava/lang/String;)V
.end method


# virtual methods
.method public native asBoolean()Z
.end method

.method public native asByteString()[B
.end method

.method public native asFloat()F
.end method

.method public native asIndirect()I
.end method

.method public native asInteger()I
.end method

.method public native asName()Ljava/lang/String;
.end method

.method public native asString()Ljava/lang/String;
.end method

.method public delete(I)V
    .locals 0

    .line 244
    invoke-direct {p0, p1}, Lcom/artifex/mupdf/fitz/PDFObject;->deleteArray(I)V

    return-void
.end method

.method public delete(Lcom/artifex/mupdf/fitz/PDFObject;)V
    .locals 0

    .line 252
    invoke-direct {p0, p1}, Lcom/artifex/mupdf/fitz/PDFObject;->deleteDictionaryPDFObject(Lcom/artifex/mupdf/fitz/PDFObject;)V

    return-void
.end method

.method public delete(Ljava/lang/String;)V
    .locals 0

    .line 248
    invoke-direct {p0, p1}, Lcom/artifex/mupdf/fitz/PDFObject;->deleteDictionaryString(Ljava/lang/String;)V

    return-void
.end method

.method public destroy()V
    .locals 0

    .line 40
    invoke-virtual {p0}, Lcom/artifex/mupdf/fitz/PDFObject;->finalize()V

    return-void
.end method

.method public native equals(Lcom/artifex/mupdf/fitz/PDFObject;)Z
.end method

.method protected native finalize()V
.end method

.method public get(I)Lcom/artifex/mupdf/fitz/PDFObject;
    .locals 0

    .line 112
    invoke-direct {p0, p1}, Lcom/artifex/mupdf/fitz/PDFObject;->getArray(I)Lcom/artifex/mupdf/fitz/PDFObject;

    move-result-object p1

    return-object p1
.end method

.method public get(Lcom/artifex/mupdf/fitz/PDFObject;)Lcom/artifex/mupdf/fitz/PDFObject;
    .locals 1

    if-eqz p1, :cond_0

    .line 120
    invoke-virtual {p1}, Lcom/artifex/mupdf/fitz/PDFObject;->asName()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/artifex/mupdf/fitz/PDFObject;->getDictionary(Ljava/lang/String;Z)Lcom/artifex/mupdf/fitz/PDFObject;

    move-result-object p1

    return-object p1
.end method

.method public get(Ljava/lang/String;)Lcom/artifex/mupdf/fitz/PDFObject;
    .locals 1

    const/4 v0, 0x0

    .line 116
    invoke-direct {p0, p1, v0}, Lcom/artifex/mupdf/fitz/PDFObject;->getDictionary(Ljava/lang/String;Z)Lcom/artifex/mupdf/fitz/PDFObject;

    move-result-object p1

    return-object p1
.end method

.method public getInheritable(Lcom/artifex/mupdf/fitz/PDFObject;)Lcom/artifex/mupdf/fitz/PDFObject;
    .locals 1

    if-eqz p1, :cond_0

    .line 128
    invoke-virtual {p1}, Lcom/artifex/mupdf/fitz/PDFObject;->asName()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/artifex/mupdf/fitz/PDFObject;->getDictionary(Ljava/lang/String;Z)Lcom/artifex/mupdf/fitz/PDFObject;

    move-result-object p1

    return-object p1
.end method

.method public getInheritable(Ljava/lang/String;)Lcom/artifex/mupdf/fitz/PDFObject;
    .locals 1

    const/4 v0, 0x1

    .line 124
    invoke-direct {p0, p1, v0}, Lcom/artifex/mupdf/fitz/PDFObject;->getDictionary(Ljava/lang/String;Z)Lcom/artifex/mupdf/fitz/PDFObject;

    move-result-object p1

    return-object p1
.end method

.method public native isArray()Z
.end method

.method public native isBoolean()Z
.end method

.method public native isDictionary()Z
.end method

.method public native isIndirect()Z
.end method

.method public native isInteger()Z
.end method

.method public native isName()Z
.end method

.method public isNull()Z
    .locals 1

    .line 49
    sget-object v0, Lcom/artifex/mupdf/fitz/PDFObject;->Null:Lcom/artifex/mupdf/fitz/PDFObject;

    if-ne p0, v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public native isNumber()Z
.end method

.method public native isReal()Z
.end method

.method public native isStream()Z
.end method

.method public native isString()Z
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/artifex/mupdf/fitz/PDFObject;",
            ">;"
        }
    .end annotation

    .line 286
    new-instance v0, Lcom/artifex/mupdf/fitz/PDFObject$PDFObjectIterator;

    invoke-direct {v0, p0, p0}, Lcom/artifex/mupdf/fitz/PDFObject$PDFObjectIterator;-><init>(Lcom/artifex/mupdf/fitz/PDFObject;Lcom/artifex/mupdf/fitz/PDFObject;)V

    return-object v0
.end method

.method public push(F)V
    .locals 0

    .line 272
    invoke-direct {p0, p1}, Lcom/artifex/mupdf/fitz/PDFObject;->pushFloat(F)V

    return-void
.end method

.method public push(I)V
    .locals 0

    .line 268
    invoke-direct {p0, p1}, Lcom/artifex/mupdf/fitz/PDFObject;->pushInteger(I)V

    return-void
.end method

.method public push(Lcom/artifex/mupdf/fitz/PDFObject;)V
    .locals 0

    .line 280
    invoke-direct {p0, p1}, Lcom/artifex/mupdf/fitz/PDFObject;->pushPDFObject(Lcom/artifex/mupdf/fitz/PDFObject;)V

    return-void
.end method

.method public push(Ljava/lang/String;)V
    .locals 0

    .line 276
    invoke-direct {p0, p1}, Lcom/artifex/mupdf/fitz/PDFObject;->pushString(Ljava/lang/String;)V

    return-void
.end method

.method public push(Z)V
    .locals 0

    .line 264
    invoke-direct {p0, p1}, Lcom/artifex/mupdf/fitz/PDFObject;->pushBoolean(Z)V

    return-void
.end method

.method public put(IF)V
    .locals 0

    .line 164
    invoke-direct {p0, p1, p2}, Lcom/artifex/mupdf/fitz/PDFObject;->putArrayFloat(IF)V

    return-void
.end method

.method public put(II)V
    .locals 0

    .line 160
    invoke-direct {p0, p1, p2}, Lcom/artifex/mupdf/fitz/PDFObject;->putArrayInteger(II)V

    return-void
.end method

.method public put(ILcom/artifex/mupdf/fitz/PDFObject;)V
    .locals 0

    .line 172
    invoke-direct {p0, p1, p2}, Lcom/artifex/mupdf/fitz/PDFObject;->putArrayPDFObject(ILcom/artifex/mupdf/fitz/PDFObject;)V

    return-void
.end method

.method public put(ILjava/lang/String;)V
    .locals 0

    .line 168
    invoke-direct {p0, p1, p2}, Lcom/artifex/mupdf/fitz/PDFObject;->putArrayString(ILjava/lang/String;)V

    return-void
.end method

.method public put(IZ)V
    .locals 0

    .line 156
    invoke-direct {p0, p1, p2}, Lcom/artifex/mupdf/fitz/PDFObject;->putArrayBoolean(IZ)V

    return-void
.end method

.method public put(Lcom/artifex/mupdf/fitz/PDFObject;F)V
    .locals 0

    .line 216
    invoke-direct {p0, p1, p2}, Lcom/artifex/mupdf/fitz/PDFObject;->putDictionaryPDFObjectFloat(Lcom/artifex/mupdf/fitz/PDFObject;F)V

    return-void
.end method

.method public put(Lcom/artifex/mupdf/fitz/PDFObject;I)V
    .locals 0

    .line 212
    invoke-direct {p0, p1, p2}, Lcom/artifex/mupdf/fitz/PDFObject;->putDictionaryPDFObjectInteger(Lcom/artifex/mupdf/fitz/PDFObject;I)V

    return-void
.end method

.method public put(Lcom/artifex/mupdf/fitz/PDFObject;Lcom/artifex/mupdf/fitz/Matrix;)V
    .locals 0

    .line 232
    invoke-direct {p0, p1, p2}, Lcom/artifex/mupdf/fitz/PDFObject;->putDictionaryPDFObjectMatrix(Lcom/artifex/mupdf/fitz/PDFObject;Lcom/artifex/mupdf/fitz/Matrix;)V

    return-void
.end method

.method public put(Lcom/artifex/mupdf/fitz/PDFObject;Lcom/artifex/mupdf/fitz/PDFObject;)V
    .locals 0

    .line 224
    invoke-direct {p0, p1, p2}, Lcom/artifex/mupdf/fitz/PDFObject;->putDictionaryPDFObjectPDFObject(Lcom/artifex/mupdf/fitz/PDFObject;Lcom/artifex/mupdf/fitz/PDFObject;)V

    return-void
.end method

.method public put(Lcom/artifex/mupdf/fitz/PDFObject;Lcom/artifex/mupdf/fitz/Rect;)V
    .locals 0

    .line 228
    invoke-direct {p0, p1, p2}, Lcom/artifex/mupdf/fitz/PDFObject;->putDictionaryPDFObjectRect(Lcom/artifex/mupdf/fitz/PDFObject;Lcom/artifex/mupdf/fitz/Rect;)V

    return-void
.end method

.method public put(Lcom/artifex/mupdf/fitz/PDFObject;Ljava/lang/String;)V
    .locals 0

    .line 220
    invoke-direct {p0, p1, p2}, Lcom/artifex/mupdf/fitz/PDFObject;->putDictionaryPDFObjectString(Lcom/artifex/mupdf/fitz/PDFObject;Ljava/lang/String;)V

    return-void
.end method

.method public put(Lcom/artifex/mupdf/fitz/PDFObject;Ljava/util/Date;)V
    .locals 2

    .line 236
    invoke-virtual {p2}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    invoke-direct {p0, p1, v0, v1}, Lcom/artifex/mupdf/fitz/PDFObject;->putDictionaryPDFObjectDate(Lcom/artifex/mupdf/fitz/PDFObject;J)V

    return-void
.end method

.method public put(Lcom/artifex/mupdf/fitz/PDFObject;Z)V
    .locals 0

    .line 208
    invoke-direct {p0, p1, p2}, Lcom/artifex/mupdf/fitz/PDFObject;->putDictionaryPDFObjectBoolean(Lcom/artifex/mupdf/fitz/PDFObject;Z)V

    return-void
.end method

.method public put(Ljava/lang/String;F)V
    .locals 0

    .line 184
    invoke-direct {p0, p1, p2}, Lcom/artifex/mupdf/fitz/PDFObject;->putDictionaryStringFloat(Ljava/lang/String;F)V

    return-void
.end method

.method public put(Ljava/lang/String;I)V
    .locals 0

    .line 180
    invoke-direct {p0, p1, p2}, Lcom/artifex/mupdf/fitz/PDFObject;->putDictionaryStringInteger(Ljava/lang/String;I)V

    return-void
.end method

.method public put(Ljava/lang/String;Lcom/artifex/mupdf/fitz/Matrix;)V
    .locals 0

    .line 200
    invoke-direct {p0, p1, p2}, Lcom/artifex/mupdf/fitz/PDFObject;->putDictionaryStringMatrix(Ljava/lang/String;Lcom/artifex/mupdf/fitz/Matrix;)V

    return-void
.end method

.method public put(Ljava/lang/String;Lcom/artifex/mupdf/fitz/PDFObject;)V
    .locals 0

    .line 192
    invoke-direct {p0, p1, p2}, Lcom/artifex/mupdf/fitz/PDFObject;->putDictionaryStringPDFObject(Ljava/lang/String;Lcom/artifex/mupdf/fitz/PDFObject;)V

    return-void
.end method

.method public put(Ljava/lang/String;Lcom/artifex/mupdf/fitz/Rect;)V
    .locals 0

    .line 196
    invoke-direct {p0, p1, p2}, Lcom/artifex/mupdf/fitz/PDFObject;->putDictionaryStringRect(Ljava/lang/String;Lcom/artifex/mupdf/fitz/Rect;)V

    return-void
.end method

.method public put(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 188
    invoke-direct {p0, p1, p2}, Lcom/artifex/mupdf/fitz/PDFObject;->putDictionaryStringString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public put(Ljava/lang/String;Ljava/util/Date;)V
    .locals 2

    .line 204
    invoke-virtual {p2}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    invoke-direct {p0, p1, v0, v1}, Lcom/artifex/mupdf/fitz/PDFObject;->putDictionaryStringDate(Ljava/lang/String;J)V

    return-void
.end method

.method public put(Ljava/lang/String;Z)V
    .locals 0

    .line 176
    invoke-direct {p0, p1, p2}, Lcom/artifex/mupdf/fitz/PDFObject;->putDictionaryStringBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public native readRawStream()[B
.end method

.method public native readStream()[B
.end method

.method public native resolve()Lcom/artifex/mupdf/fitz/PDFObject;
.end method

.method public native size()I
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 76
    invoke-virtual {p0, v0, v0}, Lcom/artifex/mupdf/fitz/PDFObject;->toString(ZZ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString(Z)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 72
    invoke-virtual {p0, p1, v0}, Lcom/artifex/mupdf/fitz/PDFObject;->toString(ZZ)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public native toString(ZZ)Ljava/lang/String;
.end method

.method public native writeObject(Lcom/artifex/mupdf/fitz/PDFObject;)V
.end method

.method public writeRawStream(Lcom/artifex/mupdf/fitz/Buffer;)V
    .locals 0

    .line 100
    invoke-direct {p0, p1}, Lcom/artifex/mupdf/fitz/PDFObject;->writeRawStreamBuffer(Lcom/artifex/mupdf/fitz/Buffer;)V

    return-void
.end method

.method public writeRawStream(Ljava/lang/String;)V
    .locals 0

    .line 104
    invoke-direct {p0, p1}, Lcom/artifex/mupdf/fitz/PDFObject;->writeRawStreamString(Ljava/lang/String;)V

    return-void
.end method

.method public writeStream(Lcom/artifex/mupdf/fitz/Buffer;)V
    .locals 0

    .line 92
    invoke-direct {p0, p1}, Lcom/artifex/mupdf/fitz/PDFObject;->writeStreamBuffer(Lcom/artifex/mupdf/fitz/Buffer;)V

    return-void
.end method

.method public writeStream(Ljava/lang/String;)V
    .locals 0

    .line 96
    invoke-direct {p0, p1}, Lcom/artifex/mupdf/fitz/PDFObject;->writeStreamString(Ljava/lang/String;)V

    return-void
.end method
