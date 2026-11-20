.class public Lat/stefl/svm/io/SVMReader;
.super Ljava/lang/Object;
.source "SVMReader.java"


# instance fields
.field private headerRead:Z

.field private final in:Lat/stefl/svm/io/SVMDataInputStream;


# direct methods
.method public constructor <init>(Lat/stefl/svm/io/SVMDataInputStream;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lat/stefl/svm/io/SVMReader;->in:Lat/stefl/svm/io/SVMDataInputStream;

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 1

    .line 25
    new-instance v0, Lat/stefl/svm/io/SVMDataInputStream;

    invoke-direct {v0, p1}, Lat/stefl/svm/io/SVMDataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p0, v0}, Lat/stefl/svm/io/SVMReader;-><init>(Lat/stefl/svm/io/SVMDataInputStream;)V

    return-void
.end method


# virtual methods
.method public readAction()Lat/stefl/svm/object/action/SVMAction;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    iget-boolean v0, p0, Lat/stefl/svm/io/SVMReader;->headerRead:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lat/stefl/svm/io/SVMReader;->readHeader()Lat/stefl/svm/object/SVMHeader;

    .line 43
    :cond_0
    :try_start_0
    iget-object v0, p0, Lat/stefl/svm/io/SVMReader;->in:Lat/stefl/svm/io/SVMDataInputStream;

    invoke-virtual {v0}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result v0
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    .line 48
    invoke-static {v0}, Lat/stefl/svm/enumeration/ActionType;->getByCode(I)Lat/stefl/svm/enumeration/ActionType;

    move-result-object v0

    .line 49
    invoke-virtual {v0}, Lat/stefl/svm/enumeration/ActionType;->newActionObject()Lat/stefl/svm/object/action/SVMAction;

    move-result-object v0

    iget-object v1, p0, Lat/stefl/svm/io/SVMReader;->in:Lat/stefl/svm/io/SVMDataInputStream;

    invoke-virtual {v0, v1}, Lat/stefl/svm/object/action/SVMAction;->deserialize(Lat/stefl/svm/io/SVMDataInputStream;)Lat/stefl/svm/object/action/SVMAction;

    move-result-object v0

    .line 51
    instance-of v1, v0, Lat/stefl/svm/object/action/FontAction;

    if-eqz v1, :cond_1

    .line 52
    iget-object v1, p0, Lat/stefl/svm/io/SVMReader;->in:Lat/stefl/svm/io/SVMDataInputStream;

    move-object v2, v0

    check-cast v2, Lat/stefl/svm/object/action/FontAction;

    invoke-virtual {v2}, Lat/stefl/svm/object/action/FontAction;->getFontDefinition()Lat/stefl/svm/object/basic/FontDefinition;

    move-result-object v2

    .line 53
    invoke-virtual {v2}, Lat/stefl/svm/object/basic/FontDefinition;->getTextEncoding()Lat/stefl/svm/enumeration/TextEncoding;

    move-result-object v2

    .line 52
    invoke-virtual {v1, v2}, Lat/stefl/svm/io/SVMDataInputStream;->setDefaultEncoding(Lat/stefl/svm/enumeration/TextEncoding;)V

    :cond_1
    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public readHeader()Lat/stefl/svm/object/SVMHeader;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 29
    iget-boolean v0, p0, Lat/stefl/svm/io/SVMReader;->headerRead:Z

    if-nez v0, :cond_1

    .line 30
    iget-object v0, p0, Lat/stefl/svm/io/SVMReader;->in:Lat/stefl/svm/io/SVMDataInputStream;

    sget-object v1, Lat/stefl/svm/enumeration/SVMConstants;->MAGIC_NUMBER:[B

    invoke-static {v0, v1}, Lat/stefl/commons/io/ByteStreamUtil;->matchBytes(Ljava/io/InputStream;[B)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 32
    new-instance v0, Lat/stefl/svm/object/SVMHeader;

    invoke-direct {v0}, Lat/stefl/svm/object/SVMHeader;-><init>()V

    iget-object v1, p0, Lat/stefl/svm/io/SVMReader;->in:Lat/stefl/svm/io/SVMDataInputStream;

    invoke-virtual {v0, v1}, Lat/stefl/svm/object/SVMHeader;->deserialize(Lat/stefl/svm/io/SVMDataInputStream;)Lat/stefl/svm/object/SVMHeader;

    move-result-object v0

    const/4 v1, 0x1

    .line 33
    iput-boolean v1, p0, Lat/stefl/svm/io/SVMReader;->headerRead:Z

    return-object v0

    .line 30
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "uncorrect magic number"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 29
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "header already read"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
