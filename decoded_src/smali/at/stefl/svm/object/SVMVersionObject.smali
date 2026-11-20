.class public abstract Lat/stefl/svm/object/SVMVersionObject;
.super Lat/stefl/svm/object/SVMObject;
.source "SVMVersionObject.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Lat/stefl/svm/object/SVMObject;-><init>()V

    return-void
.end method

.method private countLength()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 17
    new-instance v0, Lat/stefl/commons/io/CountingOutputStream;

    sget-object v1, Lat/stefl/commons/io/NullOutputStream;->NULL:Lat/stefl/commons/io/NullOutputStream;

    invoke-direct {v0, v1}, Lat/stefl/commons/io/CountingOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 19
    new-instance v1, Lat/stefl/svm/io/SVMDataOutputStream;

    invoke-direct {v1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-virtual {p0, v1}, Lat/stefl/svm/object/SVMVersionObject;->serializeContent(Lat/stefl/svm/io/SVMDataOutputStream;)V

    .line 20
    invoke-virtual {v0}, Lat/stefl/commons/io/CountingOutputStream;->count()J

    move-result-wide v0

    return-wide v0
.end method


# virtual methods
.method public bridge synthetic deserialize(Lat/stefl/svm/io/SVMDataInputStream;)Lat/stefl/svm/object/SVMObject;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 14
    invoke-virtual {p0, p1}, Lat/stefl/svm/object/SVMVersionObject;->deserialize(Lat/stefl/svm/io/SVMDataInputStream;)Lat/stefl/svm/object/SVMVersionObject;

    move-result-object p1

    return-object p1
.end method

.method public deserialize(Lat/stefl/svm/io/SVMDataInputStream;)Lat/stefl/svm/object/SVMVersionObject;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 34
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result v0

    .line 35
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedInt()J

    move-result-wide v1

    .line 37
    new-instance v3, Lat/stefl/svm/io/SVMDataInputStream;

    new-instance v4, Lat/stefl/commons/io/LimitedInputStream;

    invoke-direct {v4, p1, v1, v2}, Lat/stefl/commons/io/LimitedInputStream;-><init>(Ljava/io/InputStream;J)V

    invoke-direct {v3, v4, p1}, Lat/stefl/svm/io/SVMDataInputStream;-><init>(Ljava/io/InputStream;Lat/stefl/svm/io/SVMDataInputStream;)V

    .line 38
    invoke-virtual {p0, v3, v0, v1, v2}, Lat/stefl/svm/object/SVMVersionObject;->deserializeContent(Lat/stefl/svm/io/SVMDataInputStream;IJ)V

    .line 40
    invoke-static {v3}, Lat/stefl/commons/io/ByteStreamUtil;->flushBytewise(Ljava/io/InputStream;)V

    return-object p0
.end method

.method protected abstract deserializeContent(Lat/stefl/svm/io/SVMDataInputStream;IJ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method protected abstract getVersion()I
.end method

.method public serialize(Lat/stefl/svm/io/SVMDataOutputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 25
    invoke-virtual {p0}, Lat/stefl/svm/object/SVMVersionObject;->getVersion()I

    move-result v0

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    .line 26
    invoke-direct {p0}, Lat/stefl/svm/object/SVMVersionObject;->countLength()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedInt(J)V

    .line 28
    invoke-virtual {p0, p1}, Lat/stefl/svm/object/SVMVersionObject;->serializeContent(Lat/stefl/svm/io/SVMDataOutputStream;)V

    return-void
.end method

.method protected abstract serializeContent(Lat/stefl/svm/io/SVMDataOutputStream;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
