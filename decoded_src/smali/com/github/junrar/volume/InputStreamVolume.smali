.class public Lcom/github/junrar/volume/InputStreamVolume;
.super Ljava/lang/Object;
.source "InputStreamVolume.java"

# interfaces
.implements Lcom/github/junrar/volume/Volume;


# instance fields
.field private final archive:Lcom/github/junrar/Archive;

.field private final inputStream:Ljava/io/InputStream;

.field private final position:I


# direct methods
.method public constructor <init>(Lcom/github/junrar/Archive;Ljava/io/InputStream;I)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/github/junrar/volume/InputStreamVolume;->archive:Lcom/github/junrar/Archive;

    .line 18
    iput-object p2, p0, Lcom/github/junrar/volume/InputStreamVolume;->inputStream:Ljava/io/InputStream;

    .line 19
    iput p3, p0, Lcom/github/junrar/volume/InputStreamVolume;->position:I

    return-void
.end method


# virtual methods
.method public getArchive()Lcom/github/junrar/Archive;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/github/junrar/volume/InputStreamVolume;->archive:Lcom/github/junrar/Archive;

    return-object v0
.end method

.method public getChannel()Lcom/github/junrar/io/SeekableReadOnlyByteChannel;
    .locals 2

    .line 24
    new-instance v0, Lcom/github/junrar/io/SeekableReadOnlyInputStream;

    iget-object v1, p0, Lcom/github/junrar/volume/InputStreamVolume;->inputStream:Ljava/io/InputStream;

    invoke-direct {v0, v1}, Lcom/github/junrar/io/SeekableReadOnlyInputStream;-><init>(Ljava/io/InputStream;)V

    return-object v0
.end method

.method public getLength()J
    .locals 2

    .line 30
    :try_start_0
    iget-object v0, p0, Lcom/github/junrar/volume/InputStreamVolume;->inputStream:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    int-to-long v0, v0

    return-wide v0

    :catch_0
    const-wide v0, 0x7fffffffffffffffL

    return-wide v0
.end method

.method public getPosition()I
    .locals 1

    .line 42
    iget v0, p0, Lcom/github/junrar/volume/InputStreamVolume;->position:I

    return v0
.end method
