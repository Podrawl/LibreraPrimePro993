.class public Lorg/zwobble/mammoth/internal/archives/InMemoryArchive;
.super Ljava/lang/Object;
.source "InMemoryArchive.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/archives/MutableArchive;


# instance fields
.field private final entries:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[B>;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$4pBbdZRRCaAPukdCTwk31QKdumw([B)Ljava/io/ByteArrayInputStream;
    .locals 1

    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    return-object v0
.end method

.method public constructor <init>(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[B>;)V"
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/archives/InMemoryArchive;->entries:Ljava/util/Map;

    return-void
.end method

.method public static fromStream(Ljava/io/InputStream;)Lorg/zwobble/mammoth/internal/archives/InMemoryArchive;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 23
    new-instance v0, Ljava/util/zip/ZipInputStream;

    invoke-direct {v0, p0}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    .line 24
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 26
    :goto_0
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 27
    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/util/Streams;->toByteArray(Ljava/io/InputStream;)[B

    move-result-object v2

    invoke-interface {p0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 29
    :cond_0
    new-instance v0, Lorg/zwobble/mammoth/internal/archives/InMemoryArchive;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/archives/InMemoryArchive;-><init>(Ljava/util/Map;)V

    return-object v0
.end method

.method public static fromStrings(Ljava/util/Map;)Lorg/zwobble/mammoth/internal/archives/InMemoryArchive;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/archives/InMemoryArchive;"
        }
    .end annotation

    .line 33
    new-instance v0, Lorg/zwobble/mammoth/internal/archives/InMemoryArchive;

    new-instance v1, Lorg/zwobble/mammoth/internal/archives/InMemoryArchive$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/zwobble/mammoth/internal/archives/InMemoryArchive$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v1}, Lorg/zwobble/mammoth/internal/util/Maps;->eagerMapValues(Ljava/util/Map;Ljava/util/function/Function;)Ljava/util/Map;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/archives/InMemoryArchive;-><init>(Ljava/util/Map;)V

    return-object v0
.end method

.method static synthetic lambda$fromStrings$0(Ljava/lang/String;)[B
    .locals 1

    .line 33
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public exists(Ljava/lang/String;)Z
    .locals 1

    .line 50
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/archives/InMemoryArchive;->entries:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method synthetic lambda$toByteArray$1$org-zwobble-mammoth-internal-archives-InMemoryArchive()[B
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 64
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 65
    new-instance v1, Ljava/util/zip/ZipOutputStream;

    invoke-direct {v1, v0}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 66
    :try_start_0
    iget-object v2, p0, Lorg/zwobble/mammoth/internal/archives/InMemoryArchive;->entries:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 67
    new-instance v4, Ljava/util/zip/ZipEntry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 68
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    invoke-virtual {v1, v3}, Ljava/util/zip/ZipOutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 70
    :cond_0
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V

    .line 71
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0

    :catchall_0
    move-exception v0

    .line 65
    :try_start_1
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v0
.end method

.method public toByteArray()[B
    .locals 1

    .line 63
    new-instance v0, Lorg/zwobble/mammoth/internal/archives/InMemoryArchive$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/archives/InMemoryArchive$$ExternalSyntheticLambda1;-><init>(Lorg/zwobble/mammoth/internal/archives/InMemoryArchive;)V

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/util/PassThroughException;->wrap(Lorg/zwobble/mammoth/internal/util/SupplierWithException;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0
.end method

.method public tryGetInputStream(Ljava/lang/String;)Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Optional<",
            "Ljava/io/InputStream;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/archives/InMemoryArchive;->entries:Ljava/util/Map;

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/util/Maps;->lookup(Ljava/util/Map;Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/archives/InMemoryArchive$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/archives/InMemoryArchive$$ExternalSyntheticLambda2;-><init>()V

    .line 45
    invoke-virtual {p1, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method

.method public writeEntry(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 55
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/archives/InMemoryArchive;->entries:Ljava/util/Map;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
