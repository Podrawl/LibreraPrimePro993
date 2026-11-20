.class public Lat/stefl/opendocument/java/odf/EncryptionParameter;
.super Ljava/lang/Object;
.source "EncryptionParameter.java"


# static fields
.field private static final ALGORITHM_ATTRIBUTE:Ljava/lang/String; = "manifest:algorithm-name"

.field private static final ALGORITHM_ELEMENT:Ljava/lang/String; = "manifest:algorithm"

.field private static final CHECKSUM_ATTRIBUTE:Ljava/lang/String; = "manifest:checksum"

.field private static final CHECKSUM_TYPE_ATTRIBUTE:Ljava/lang/String; = "manifest:checksum-type"

.field private static final DEFAULT_CHECKSUM_USED_SIZE:I = 0x400

.field private static final DEFAULT_KEY_DERIVATION_KEY_SIZE:I = 0x10

.field private static final DEFAULT_START_KEY_GENERATION:Ljava/lang/String; = "SHA-1"

.field private static final ENCRYPTION_DATA_ELEMENT:Ljava/lang/String; = "manifest:encryption-data"

.field private static final FILE_ENTRY_ELEMENT:Ljava/lang/String; = "manifest:file-entry"

.field private static final FULL_PATH_ATTRIBUTE:Ljava/lang/String; = "manifest:full-path"

.field private static final INITIALISATION_VECTOR_ATTRIBUTE:Ljava/lang/String; = "manifest:initialisation-vector"

.field private static final KEY_DERIVATION_ELEMENT:Ljava/lang/String; = "manifest:key-derivation"

.field private static final KEY_DERIVATION_FUNCTION:Ljava/lang/String; = "PBKDF2"

.field private static final KEY_DERIVATION_FUNCTION_ATTRIBUTE:Ljava/lang/String; = "manifest:key-derivation-name"

.field private static final KEY_DERIVATION_ITERATION_COUNT_ATTRIBUTE:Ljava/lang/String; = "manifest:iteration-count"

.field private static final KEY_DERIVATION_KEY_SIZE_ATTRIBUTE:Ljava/lang/String; = "manifest:key-size"

.field private static final KEY_DERIVATION_SALT_ATTRIBUTE:Ljava/lang/String; = "manifest:salt"

.field private static final PLAIN_SIZE_ATTRIBUTE:Ljava/lang/String; = "manifest:size"

.field private static final START_KEY_GENERATION_ATTRIBUTE:Ljava/lang/String; = "manifest:start-key-generation-name"

.field private static final START_KEY_GENERATION_ELEMENT:Ljava/lang/String; = "manifest:start-key-generation"

.field private static final START_KEY_SIZE_ATTRIBUTE:Ljava/lang/String; = "manifest:key-size"


# instance fields
.field private algorithm:Ljava/lang/String;

.field private checksum:[B

.field private checksumAlgorithm:Ljava/lang/String;

.field private checksumUsedSize:I

.field private initialisationVector:[B

.field private keyDerivationFunction:Ljava/lang/String;

.field private keyDerivationIterationCount:I

.field private keyDerivationKeySize:I

.field private keyDerivationSalt:[B

.field private plainSize:I

.field private startKeyGeneration:Ljava/lang/String;

.field private startKeySize:I

.field private transformation:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 223
    iput v0, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->plainSize:I

    const/16 v1, 0x10

    .line 231
    iput v1, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->keyDerivationKeySize:I

    .line 232
    iput v0, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->keyDerivationIterationCount:I

    .line 234
    const-string v0, "SHA-1"

    iput-object v0, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->startKeyGeneration:Ljava/lang/String;

    return-void
.end method

.method private static getDigestAlgorithm(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 47
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 49
    const-string v0, "sha1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 50
    const-string p0, "SHA-1"

    return-object p0

    .line 51
    :cond_0
    const-string v0, "sha256"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 52
    const-string p0, "SHA-256"

    return-object p0

    .line 54
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method private parseAlgorithm(Ljava/lang/String;)V
    .locals 3

    .line 167
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 172
    const-string v0, "blowfish"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 174
    const-string p1, "Blowfish"

    const-string v0, "Blowfish/CFB/NoPadding"

    goto :goto_0

    .line 175
    :cond_0
    const-string v0, "aes"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 177
    const-string p1, "AES"

    const-string v0, "AES/CBC/NoPadding"

    .line 183
    :goto_0
    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->setAlgorithm(Ljava/lang/String;)V

    .line 184
    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->setTransformation(Ljava/lang/String;)V

    return-void

    .line 179
    :cond_1
    new-instance v0, Lat/stefl/opendocument/java/odf/UnsupportedEncryptionException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "cannot identify crypto algorithm: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lat/stefl/opendocument/java/odf/UnsupportedEncryptionException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private parseChecksum(Ljava/lang/String;)V
    .locals 1

    .line 162
    sget-object v0, Lat/stefl/commons/codec/Base64Settings;->ORIGINAL:Lat/stefl/commons/codec/Base64Settings;

    invoke-static {p1, v0}, Lat/stefl/commons/codec/Base64;->decodeChars(Ljava/lang/CharSequence;Lat/stefl/commons/codec/Base64Settings;)[B

    move-result-object p1

    .line 163
    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->setChecksum([B)V

    return-void
.end method

.method private parseChecksumAlgorithm(Ljava/lang/String;)V
    .locals 0

    .line 150
    invoke-static {p1}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->getDigestAlgorithm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 151
    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->setChecksumAlgorithm(Ljava/lang/String;)V

    return-void
.end method

.method private parseChecksumType(Ljava/lang/String;)V
    .locals 0

    .line 145
    invoke-direct {p0, p1}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->parseChecksumAlgorithm(Ljava/lang/String;)V

    .line 146
    invoke-direct {p0, p1}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->parseChecksumUsedSize(Ljava/lang/String;)V

    return-void
.end method

.method private parseChecksumUsedSize(Ljava/lang/String;)V
    .locals 1

    .line 155
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 156
    const-string v0, "1k"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x400

    .line 158
    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->setChecksumUsedSize(I)V

    return-void

    .line 156
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public static parseEncryptionParameters(Lat/stefl/opendocument/java/odf/OpenDocumentFile;)Ljava/util/Map;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/opendocument/java/odf/OpenDocumentFile;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lat/stefl/opendocument/java/odf/EncryptionParameter;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 60
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 61
    new-instance v1, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;

    invoke-virtual {p0}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->getManifest()Ljava/io/InputStream;

    move-result-object p0

    invoke-direct {v1, p0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 65
    new-instance p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;

    invoke-direct {p0}, Lat/stefl/opendocument/java/odf/EncryptionParameter;-><init>()V

    const/4 v2, 0x0

    move-object v3, v2

    .line 68
    :goto_0
    invoke-virtual {v1}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v4

    .line 69
    sget-object v5, Lat/stefl/commons/lwxml/LWXMLEvent;->END_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-ne v4, v5, :cond_0

    .line 97
    invoke-virtual {v1}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->close()V

    return-object v0

    .line 71
    :cond_0
    sget-object v5, Lat/stefl/opendocument/java/odf/EncryptionParameter$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {v4}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v4

    aget v4, v5, v4

    const/4 v5, 0x1

    if-eq v4, v5, :cond_6

    const/4 v5, 0x2

    const-string v6, "manifest:file-entry"

    if-eq v4, v5, :cond_3

    const/4 v5, 0x3

    if-eq v4, v5, :cond_1

    goto :goto_0

    .line 82
    :cond_1
    invoke-virtual {v1}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readValue()Ljava/lang/String;

    move-result-object v4

    .line 83
    invoke-virtual {v1}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readFollowingValue()Ljava/lang/String;

    move-result-object v5

    .line 84
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    const-string v6, "manifest:full-path"

    .line 85
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    move-object v3, v5

    goto :goto_0

    .line 88
    :cond_2
    invoke-direct {p0, v2, v4, v5}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->parseParameter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 76
    :cond_3
    invoke-virtual {v1}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readValue()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    goto :goto_0

    .line 77
    :cond_4
    invoke-virtual {p0}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_5

    invoke-interface {v0, v3, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    :cond_5
    new-instance p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;

    invoke-direct {p0}, Lat/stefl/opendocument/java/odf/EncryptionParameter;-><init>()V

    goto :goto_0

    .line 73
    :cond_6
    invoke-virtual {v1}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readValue()Ljava/lang/String;

    move-result-object v2

    goto :goto_0
.end method

.method private parseInitialisationVector(Ljava/lang/String;)V
    .locals 1

    .line 188
    sget-object v0, Lat/stefl/commons/codec/Base64Settings;->ORIGINAL:Lat/stefl/commons/codec/Base64Settings;

    invoke-static {p1, v0}, Lat/stefl/commons/codec/Base64;->decodeChars(Ljava/lang/CharSequence;Lat/stefl/commons/codec/Base64Settings;)[B

    move-result-object p1

    .line 190
    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->setInitialisationVector([B)V

    return-void
.end method

.method private parseKeyDerivationFunction(Ljava/lang/String;)V
    .locals 1

    .line 194
    const-string v0, "PBKDF2"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 195
    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->setKeyDerivationFunction(Ljava/lang/String;)V

    return-void

    .line 194
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method private parseKeyDerivationIterationCount(Ljava/lang/String;)V
    .locals 0

    .line 204
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 205
    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->setKeyDerivationIterationCount(I)V

    return-void
.end method

.method private parseKeyDerivationKeySize(Ljava/lang/String;)V
    .locals 0

    .line 199
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 200
    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->setKeyDerivationKeySize(I)V

    return-void
.end method

.method private parseKeyDerivationSalt(Ljava/lang/String;)V
    .locals 1

    .line 209
    sget-object v0, Lat/stefl/commons/codec/Base64Settings;->ORIGINAL:Lat/stefl/commons/codec/Base64Settings;

    invoke-static {p1, v0}, Lat/stefl/commons/codec/Base64;->decodeChars(Ljava/lang/CharSequence;Lat/stefl/commons/codec/Base64Settings;)[B

    move-result-object p1

    .line 210
    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->setKeyDerivationSalt([B)V

    return-void
.end method

.method private parseParameter(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 103
    const-string v0, "manifest:file-entry"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 104
    const-string p1, "manifest:size"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 105
    invoke-direct {p0, p3}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->parsePlainSize(Ljava/lang/String;)V

    return-void

    .line 107
    :cond_0
    const-string v0, "manifest:encryption-data"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 108
    const-string p1, "manifest:checksum-type"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 109
    invoke-direct {p0, p3}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->parseChecksumType(Ljava/lang/String;)V

    return-void

    .line 110
    :cond_1
    const-string p1, "manifest:checksum"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 111
    invoke-direct {p0, p3}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->parseChecksum(Ljava/lang/String;)V

    return-void

    .line 113
    :cond_2
    const-string v0, "manifest:algorithm"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 114
    const-string p1, "manifest:algorithm-name"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 115
    invoke-direct {p0, p3}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->parseAlgorithm(Ljava/lang/String;)V

    return-void

    .line 116
    :cond_3
    const-string p1, "manifest:initialisation-vector"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 117
    invoke-direct {p0, p3}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->parseInitialisationVector(Ljava/lang/String;)V

    return-void

    .line 119
    :cond_4
    const-string v0, "manifest:key-derivation"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "manifest:key-size"

    if-eqz v0, :cond_8

    .line 120
    const-string p1, "manifest:key-derivation-name"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 121
    invoke-direct {p0, p3}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->parseKeyDerivationFunction(Ljava/lang/String;)V

    return-void

    .line 122
    :cond_5
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 123
    invoke-direct {p0, p3}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->parseKeyDerivationKeySize(Ljava/lang/String;)V

    return-void

    .line 124
    :cond_6
    const-string p1, "manifest:iteration-count"

    .line 125
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 126
    invoke-direct {p0, p3}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->parseKeyDerivationIterationCount(Ljava/lang/String;)V

    return-void

    .line 127
    :cond_7
    const-string p1, "manifest:salt"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 128
    invoke-direct {p0, p3}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->parseKeyDerivationSalt(Ljava/lang/String;)V

    return-void

    .line 130
    :cond_8
    const-string v0, "manifest:start-key-generation"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 131
    const-string p1, "manifest:start-key-generation-name"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 132
    invoke-direct {p0, p3}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->parseStartKeyGeneration(Ljava/lang/String;)V

    return-void

    .line 133
    :cond_9
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 134
    invoke-direct {p0, p3}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->parseStartKeySize(Ljava/lang/String;)V

    :cond_a
    return-void
.end method

.method private parsePlainSize(Ljava/lang/String;)V
    .locals 0

    .line 140
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 141
    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->setPlainSize(I)V

    return-void
.end method

.method private parseStartKeyGeneration(Ljava/lang/String;)V
    .locals 0

    .line 214
    invoke-static {p1}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->getDigestAlgorithm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 215
    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->setStartKeyGeneration(Ljava/lang/String;)V

    return-void
.end method

.method private parseStartKeySize(Ljava/lang/String;)V
    .locals 0

    .line 219
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 220
    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->setStartKeySize(I)V

    return-void
.end method


# virtual methods
.method public getAlgorithm()Ljava/lang/String;
    .locals 1

    .line 278
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->algorithm:Ljava/lang/String;

    return-object v0
.end method

.method public getChecksum()[B
    .locals 1

    .line 270
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->checksum:[B

    return-object v0
.end method

.method public getChecksumAlgorithm()Ljava/lang/String;
    .locals 1

    .line 254
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->checksumAlgorithm:Ljava/lang/String;

    return-object v0
.end method

.method public getChecksumUsedSize()I
    .locals 1

    .line 262
    iget v0, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->checksumUsedSize:I

    return v0
.end method

.method public getInitialisationVector()[B
    .locals 1

    .line 294
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->initialisationVector:[B

    return-object v0
.end method

.method public getKeyDerivationFunction()Ljava/lang/String;
    .locals 1

    .line 302
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->keyDerivationFunction:Ljava/lang/String;

    return-object v0
.end method

.method public getKeyDerivationIterationCount()I
    .locals 1

    .line 318
    iget v0, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->keyDerivationIterationCount:I

    return v0
.end method

.method public getKeyDerivationKeySize()I
    .locals 1

    .line 310
    iget v0, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->keyDerivationKeySize:I

    return v0
.end method

.method public getKeyDerivationSalt()[B
    .locals 1

    .line 326
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->keyDerivationSalt:[B

    return-object v0
.end method

.method public getPlainSize()I
    .locals 1

    .line 246
    iget v0, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->plainSize:I

    return v0
.end method

.method public getStartKeyGeneration()Ljava/lang/String;
    .locals 1

    .line 334
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->startKeyGeneration:Ljava/lang/String;

    return-object v0
.end method

.method public getStartKeySize()I
    .locals 1

    .line 342
    iget v0, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->startKeySize:I

    return v0
.end method

.method public getTransformation()Ljava/lang/String;
    .locals 1

    .line 286
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->transformation:Ljava/lang/String;

    return-object v0
.end method

.method public isEmpty()Z
    .locals 2

    .line 239
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->algorithm:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 240
    :cond_0
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->transformation:Ljava/lang/String;

    if-eqz v0, :cond_1

    return v1

    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method public setAlgorithm(Ljava/lang/String;)V
    .locals 0

    .line 282
    iput-object p1, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->algorithm:Ljava/lang/String;

    return-void
.end method

.method public setChecksum([B)V
    .locals 0

    .line 274
    iput-object p1, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->checksum:[B

    return-void
.end method

.method public setChecksumAlgorithm(Ljava/lang/String;)V
    .locals 0

    .line 258
    iput-object p1, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->checksumAlgorithm:Ljava/lang/String;

    return-void
.end method

.method public setChecksumUsedSize(I)V
    .locals 0

    .line 266
    iput p1, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->checksumUsedSize:I

    return-void
.end method

.method public setInitialisationVector([B)V
    .locals 0

    .line 298
    iput-object p1, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->initialisationVector:[B

    return-void
.end method

.method public setKeyDerivationFunction(Ljava/lang/String;)V
    .locals 0

    .line 306
    iput-object p1, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->keyDerivationFunction:Ljava/lang/String;

    return-void
.end method

.method public setKeyDerivationIterationCount(I)V
    .locals 0

    .line 322
    iput p1, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->keyDerivationIterationCount:I

    return-void
.end method

.method public setKeyDerivationKeySize(I)V
    .locals 0

    .line 314
    iput p1, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->keyDerivationKeySize:I

    return-void
.end method

.method public setKeyDerivationSalt([B)V
    .locals 0

    .line 330
    iput-object p1, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->keyDerivationSalt:[B

    return-void
.end method

.method public setPlainSize(I)V
    .locals 0

    .line 250
    iput p1, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->plainSize:I

    return-void
.end method

.method public setStartKeyGeneration(Ljava/lang/String;)V
    .locals 0

    .line 338
    iput-object p1, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->startKeyGeneration:Ljava/lang/String;

    return-void
.end method

.method public setStartKeySize(I)V
    .locals 0

    .line 346
    iput p1, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->startKeySize:I

    return-void
.end method

.method public setTransformation(Ljava/lang/String;)V
    .locals 0

    .line 290
    iput-object p1, p0, Lat/stefl/opendocument/java/odf/EncryptionParameter;->transformation:Ljava/lang/String;

    return-void
.end method
