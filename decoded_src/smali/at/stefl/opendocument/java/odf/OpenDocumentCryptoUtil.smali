.class public Lat/stefl/opendocument/java/odf/OpenDocumentCryptoUtil;
.super Ljava/lang/Object;
.source "OpenDocumentCryptoUtil.java"


# static fields
.field private static final ENTRY_PLAIN_SIZE_COMPERATOR:Lat/stefl/commons/util/comparator/MapEntryValueComparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/commons/util/comparator/MapEntryValueComparator<",
            "Lat/stefl/opendocument/java/odf/EncryptionParameter;",
            ">;"
        }
    .end annotation
.end field

.field private static final PLAIN_SIZE_COMPERATOR:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lat/stefl/opendocument/java/odf/EncryptionParameter;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 34
    new-instance v0, Lat/stefl/opendocument/java/odf/OpenDocumentCryptoUtil$1;

    invoke-direct {v0}, Lat/stefl/opendocument/java/odf/OpenDocumentCryptoUtil$1;-><init>()V

    sput-object v0, Lat/stefl/opendocument/java/odf/OpenDocumentCryptoUtil;->PLAIN_SIZE_COMPERATOR:Ljava/util/Comparator;

    .line 41
    new-instance v1, Lat/stefl/commons/util/comparator/MapEntryValueComparator;

    invoke-direct {v1, v0}, Lat/stefl/commons/util/comparator/MapEntryValueComparator;-><init>(Ljava/util/Comparator;)V

    sput-object v1, Lat/stefl/opendocument/java/odf/OpenDocumentCryptoUtil;->ENTRY_PLAIN_SIZE_COMPERATOR:Lat/stefl/commons/util/comparator/MapEntryValueComparator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 142
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDecryptedInputStream(Ljava/io/InputStream;Lat/stefl/opendocument/java/odf/EncryptionParameter;Ljava/lang/String;)Ljava/io/InputStream;
    .locals 7

    .line 104
    invoke-virtual {p1}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->getAlgorithm()Ljava/lang/String;

    move-result-object v0

    .line 105
    invoke-virtual {p1}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->getTransformation()Ljava/lang/String;

    move-result-object v1

    .line 107
    invoke-virtual {p1}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->getKeyDerivationKeySize()I

    move-result v2

    .line 108
    invoke-virtual {p1}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->getStartKeyGeneration()Ljava/lang/String;

    move-result-object v3

    .line 112
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    .line 115
    invoke-static {v3}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v3

    .line 116
    invoke-virtual {v3, p2}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p2

    .line 118
    invoke-virtual {p1}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->getKeyDerivationSalt()[B

    move-result-object v3

    .line 120
    invoke-virtual {p1}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->getKeyDerivationIterationCount()I

    move-result v4

    .line 122
    new-instance v5, Lde/rtner/security/auth/spi/MacBasedPRF;

    const-string v6, "HmacSHA1"

    invoke-direct {v5, v6}, Lde/rtner/security/auth/spi/MacBasedPRF;-><init>(Ljava/lang/String;)V

    .line 123
    new-instance v6, Lde/rtner/security/auth/spi/PBKDF2Parameters;

    invoke-direct {v6, v3, v4}, Lde/rtner/security/auth/spi/PBKDF2Parameters;-><init>([BI)V

    .line 125
    new-instance v3, Lde/rtner/security/auth/spi/PBKDF2Engine;

    invoke-direct {v3, v6, v5}, Lde/rtner/security/auth/spi/PBKDF2Engine;-><init>(Lde/rtner/security/auth/spi/PBKDF2Parameters;Lde/rtner/security/auth/spi/PRF;)V

    .line 127
    invoke-virtual {v3, p2, v2}, Lde/rtner/security/auth/spi/PBKDF2Engine;->deriveKey([BI)[B

    move-result-object p2

    .line 128
    new-instance v2, Ljavax/crypto/spec/SecretKeySpec;

    invoke-direct {v2, p2, v0}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 131
    invoke-virtual {p1}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->getInitialisationVector()[B

    move-result-object p1

    .line 132
    new-instance p2, Ljavax/crypto/spec/IvParameterSpec;

    invoke-direct {p2, p1}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    .line 134
    invoke-static {v1}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object p1

    const/4 v0, 0x2

    .line 135
    invoke-virtual {p1, v0, v2, p2}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 136
    new-instance p2, Ljavax/crypto/CipherInputStream;

    invoke-direct {p2, p0, p1}, Ljavax/crypto/CipherInputStream;-><init>(Ljava/io/InputStream;Ljavax/crypto/Cipher;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p2

    :catch_0
    move-exception p0

    .line 138
    new-instance p1, Lat/stefl/opendocument/java/odf/UnsupportedEncryptionException;

    invoke-direct {p1, p0}, Lat/stefl/opendocument/java/odf/UnsupportedEncryptionException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static getDeflatedSize(Ljava/io/InputStream;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    new-instance v0, Ljava/util/zip/InflaterInputStream;

    new-instance v1, Ljava/util/zip/Inflater;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/zip/Inflater;-><init>(Z)V

    invoke-direct {v0, p0, v1, v2}, Ljava/util/zip/InflaterInputStream;-><init>(Ljava/io/InputStream;Ljava/util/zip/Inflater;I)V

    .line 46
    new-instance p0, Lat/stefl/commons/io/CountingInputStream;

    invoke-direct {p0, v0}, Lat/stefl/commons/io/CountingInputStream;-><init>(Ljava/io/InputStream;)V

    .line 47
    invoke-static {p0}, Lat/stefl/commons/io/ByteStreamUtil;->flushBytewise(Ljava/io/InputStream;)V

    .line 48
    invoke-virtual {p0}, Lat/stefl/commons/io/CountingInputStream;->count()J

    move-result-wide v0

    long-to-int p0, v0

    return p0
.end method

.method public static validatePassword(Ljava/lang/String;Lat/stefl/opendocument/java/odf/EncryptionParameter;Ljava/io/InputStream;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p0, 0x0

    .line 74
    :try_start_0
    invoke-virtual {p1}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->getChecksumAlgorithm()Ljava/lang/String;

    move-result-object v0

    .line 75
    invoke-virtual {p1}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->getChecksum()[B

    move-result-object v1

    .line 76
    invoke-virtual {p1}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->getChecksumUsedSize()I

    move-result v2

    .line 78
    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 79
    new-instance v3, Ljava/security/DigestInputStream;

    invoke-direct {v3, p2, v0}, Ljava/security/DigestInputStream;-><init>(Ljava/io/InputStream;Ljava/security/MessageDigest;)V

    .line 80
    new-instance p2, Lat/stefl/commons/io/LimitedInputStream;

    int-to-long v4, v2

    invoke-direct {p2, v3, v4, v5}, Lat/stefl/commons/io/LimitedInputStream;-><init>(Ljava/io/InputStream;J)V

    .line 81
    new-instance v2, Ljava/util/zip/InflaterInputStream;

    new-instance v3, Ljava/util/zip/Inflater;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Ljava/util/zip/Inflater;-><init>(Z)V

    invoke-direct {v2, p2, v3, v4}, Ljava/util/zip/InflaterInputStream;-><init>(Ljava/io/InputStream;Ljava/util/zip/Inflater;I)V
    :try_end_0
    .catch Ljava/util/zip/ZipException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_1

    .line 83
    :try_start_1
    invoke-static {v2}, Lat/stefl/commons/io/ByteStreamUtil;->flushBytewise(Ljava/io/InputStream;)V
    :try_end_1
    .catch Ljava/io/EOFException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/util/zip/ZipException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_1 .. :try_end_1} :catch_1

    .line 87
    :catch_0
    :try_start_2
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p2

    .line 89
    invoke-static {v1, p2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1
    :try_end_2
    .catch Ljava/util/zip/ZipException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_2 .. :try_end_2} :catch_1

    if-nez p1, :cond_0

    return p0

    :cond_0
    return v4

    :catch_1
    move-exception p0

    .line 94
    new-instance p2, Lat/stefl/opendocument/java/odf/UnsupportedEncryptionException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unsupported message digest: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 96
    invoke-virtual {p1}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->getChecksumAlgorithm()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1, p0}, Lat/stefl/opendocument/java/odf/UnsupportedEncryptionException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_2
    return p0
.end method

.method public static validatePassword(Ljava/lang/String;Lat/stefl/opendocument/java/odf/OpenDocumentFile;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    invoke-virtual {p1}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->getEncryptionParameterMap()Ljava/util/Map;

    move-result-object v0

    .line 56
    sget-object v1, Lat/stefl/opendocument/java/odf/OpenDocumentCryptoUtil;->ENTRY_PLAIN_SIZE_COMPERATOR:Lat/stefl/commons/util/comparator/MapEntryValueComparator;

    .line 58
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    .line 57
    invoke-static {v1, v0}, Lat/stefl/commons/util/collection/CollectionUtil;->getSmallest(Ljava/util/Comparator;Ljava/util/Collection;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    if-nez v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 61
    :cond_0
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 62
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lat/stefl/opendocument/java/odf/EncryptionParameter;

    .line 64
    invoke-virtual {p1, v1}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->getRawFileStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 63
    invoke-static {p1, v0, p0}, Lat/stefl/opendocument/java/odf/OpenDocumentCryptoUtil;->getDecryptedInputStream(Ljava/io/InputStream;Lat/stefl/opendocument/java/odf/EncryptionParameter;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 66
    invoke-static {p0, v0, p1}, Lat/stefl/opendocument/java/odf/OpenDocumentCryptoUtil;->validatePassword(Ljava/lang/String;Lat/stefl/opendocument/java/odf/EncryptionParameter;Ljava/io/InputStream;)Z

    move-result p0

    return p0
.end method
