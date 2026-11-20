.class public Lde/rtner/security/auth/spi/PBKDF2Engine;
.super Ljava/lang/Object;
.source "PBKDF2Engine.java"

# interfaces
.implements Lde/rtner/security/auth/spi/PBKDF2;


# instance fields
.field protected parameters:Lde/rtner/security/auth/spi/PBKDF2Parameters;

.field protected prf:Lde/rtner/security/auth/spi/PRF;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 78
    iput-object v0, p0, Lde/rtner/security/auth/spi/PBKDF2Engine;->parameters:Lde/rtner/security/auth/spi/PBKDF2Parameters;

    .line 79
    iput-object v0, p0, Lde/rtner/security/auth/spi/PBKDF2Engine;->prf:Lde/rtner/security/auth/spi/PRF;

    return-void
.end method

.method public constructor <init>(Lde/rtner/security/auth/spi/PBKDF2Parameters;)V
    .locals 0

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    iput-object p1, p0, Lde/rtner/security/auth/spi/PBKDF2Engine;->parameters:Lde/rtner/security/auth/spi/PBKDF2Parameters;

    const/4 p1, 0x0

    .line 92
    iput-object p1, p0, Lde/rtner/security/auth/spi/PBKDF2Engine;->prf:Lde/rtner/security/auth/spi/PRF;

    return-void
.end method

.method public constructor <init>(Lde/rtner/security/auth/spi/PBKDF2Parameters;Lde/rtner/security/auth/spi/PRF;)V
    .locals 0

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 106
    iput-object p1, p0, Lde/rtner/security/auth/spi/PBKDF2Engine;->parameters:Lde/rtner/security/auth/spi/PBKDF2Parameters;

    .line 107
    iput-object p2, p0, Lde/rtner/security/auth/spi/PBKDF2Engine;->prf:Lde/rtner/security/auth/spi/PRF;

    return-void
.end method

.method public static main([Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    .line 332
    new-instance v0, Lde/rtner/security/auth/spi/PBKDF2HexFormatter;

    invoke-direct {v0}, Lde/rtner/security/auth/spi/PBKDF2HexFormatter;-><init>()V

    .line 334
    array-length v1, p0

    const/4 v2, 0x1

    if-lt v1, v2, :cond_0

    const/4 v1, 0x0

    .line 335
    aget-object v1, p0, v1

    goto :goto_0

    .line 334
    :cond_0
    const-string v1, "password"

    .line 337
    :goto_0
    array-length v3, p0

    const/4 v4, 0x2

    if-lt v3, v4, :cond_1

    .line 338
    aget-object p0, p0, v2

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    .line 340
    :goto_1
    const-string v3, "ISO-8859-1"

    const-string v4, "HmacSHA1"

    if-nez p0, :cond_2

    .line 342
    const-string p0, "SHA1PRNG"

    invoke-static {p0}, Ljava/security/SecureRandom;->getInstance(Ljava/lang/String;)Ljava/security/SecureRandom;

    move-result-object p0

    const/16 v2, 0x8

    .line 343
    new-array v2, v2, [B

    .line 344
    invoke-virtual {p0, v2}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 346
    new-instance p0, Lde/rtner/security/auth/spi/PBKDF2Parameters;

    const/16 v5, 0x3e8

    invoke-direct {p0, v4, v3, v2, v5}, Lde/rtner/security/auth/spi/PBKDF2Parameters;-><init>(Ljava/lang/String;Ljava/lang/String;[BI)V

    .line 348
    new-instance v2, Lde/rtner/security/auth/spi/PBKDF2Engine;

    invoke-direct {v2, p0}, Lde/rtner/security/auth/spi/PBKDF2Engine;-><init>(Lde/rtner/security/auth/spi/PBKDF2Parameters;)V

    .line 349
    invoke-virtual {v2, v1}, Lde/rtner/security/auth/spi/PBKDF2Engine;->deriveKey(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {p0, v1}, Lde/rtner/security/auth/spi/PBKDF2Parameters;->setDerivedKey([B)V

    .line 350
    invoke-interface {v0, p0}, Lde/rtner/security/auth/spi/PBKDF2Formatter;->toString(Lde/rtner/security/auth/spi/PBKDF2Parameters;)Ljava/lang/String;

    move-result-object p0

    .line 351
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void

    .line 354
    :cond_2
    new-instance v5, Lde/rtner/security/auth/spi/PBKDF2Parameters;

    invoke-direct {v5}, Lde/rtner/security/auth/spi/PBKDF2Parameters;-><init>()V

    .line 355
    invoke-virtual {v5, v4}, Lde/rtner/security/auth/spi/PBKDF2Parameters;->setHashAlgorithm(Ljava/lang/String;)V

    .line 356
    invoke-virtual {v5, v3}, Lde/rtner/security/auth/spi/PBKDF2Parameters;->setHashCharset(Ljava/lang/String;)V

    .line 357
    invoke-interface {v0, v5, p0}, Lde/rtner/security/auth/spi/PBKDF2Formatter;->fromString(Lde/rtner/security/auth/spi/PBKDF2Parameters;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 362
    new-instance p0, Lde/rtner/security/auth/spi/PBKDF2Engine;

    invoke-direct {p0, v5}, Lde/rtner/security/auth/spi/PBKDF2Engine;-><init>(Lde/rtner/security/auth/spi/PBKDF2Parameters;)V

    .line 363
    invoke-virtual {p0, v1}, Lde/rtner/security/auth/spi/PBKDF2Engine;->verifyKey(Ljava/lang/String;)Z

    move-result p0

    .line 364
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    if-eqz p0, :cond_3

    const-string v1, "OK"

    goto :goto_2

    :cond_3
    const-string v1, "FAIL"

    :goto_2
    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    xor-int/2addr p0, v2

    .line 365
    invoke-static {p0}, Ljava/lang/System;->exit(I)V

    return-void

    .line 358
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Candidate data does not have correct format (\""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "\")"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method protected INT([BII)V
    .locals 2

    const/high16 v0, 0x1000000

    .line 293
    div-int v0, p3, v0

    int-to-byte v0, v0

    aput-byte v0, p1, p2

    add-int/lit8 v0, p2, 0x1

    const/high16 v1, 0x10000

    .line 294
    div-int v1, p3, v1

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    add-int/lit8 v0, p2, 0x2

    .line 295
    div-int/lit16 v1, p3, 0x100

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    add-int/lit8 p2, p2, 0x3

    int-to-byte p3, p3

    .line 296
    aput-byte p3, p1, p2

    return-void
.end method

.method protected PBKDF2(Lde/rtner/security/auth/spi/PRF;[BII)[B
    .locals 10

    const/4 v0, 0x0

    if-nez p2, :cond_0

    .line 199
    new-array p2, v0, [B

    :cond_0
    move-object v5, p2

    .line 201
    invoke-interface {p1}, Lde/rtner/security/auth/spi/PRF;->getHLen()I

    move-result p2

    .line 202
    invoke-virtual {p0, p4, p2}, Lde/rtner/security/auth/spi/PBKDF2Engine;->ceil(II)I

    move-result v8

    add-int/lit8 v1, v8, -0x1

    mul-int/2addr v1, p2

    sub-int v9, p4, v1

    mul-int v1, v8, p2

    .line 204
    new-array v2, v1, [B

    const/4 v1, 0x1

    move v3, v0

    move v7, v1

    :goto_0
    if-gt v7, v8, :cond_1

    move-object v1, p0

    move-object v4, p1

    move v6, p3

    .line 207
    invoke-virtual/range {v1 .. v7}, Lde/rtner/security/auth/spi/PBKDF2Engine;->_F([BILde/rtner/security/auth/spi/PRF;[BII)V

    add-int/2addr v3, p2

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_1
    if-ge v9, p2, :cond_2

    .line 212
    new-array p1, p4, [B

    .line 213
    invoke-static {v2, v0, p1, v0, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p1

    :cond_2
    return-object v2
.end method

.method protected _F([BILde/rtner/security/auth/spi/PRF;[BII)V
    .locals 5

    .line 255
    invoke-interface {p3}, Lde/rtner/security/auth/spi/PRF;->getHLen()I

    move-result v0

    .line 256
    new-array v1, v0, [B

    .line 259
    array-length v2, p4

    add-int/lit8 v2, v2, 0x4

    new-array v2, v2, [B

    .line 260
    array-length v3, p4

    const/4 v4, 0x0

    invoke-static {p4, v4, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 261
    array-length p4, p4

    invoke-virtual {p0, v2, p4, p6}, Lde/rtner/security/auth/spi/PBKDF2Engine;->INT([BII)V

    move p4, v4

    :goto_0
    if-ge p4, p5, :cond_0

    .line 264
    invoke-interface {p3, v2}, Lde/rtner/security/auth/spi/PRF;->doFinal([B)[B

    move-result-object v2

    .line 265
    invoke-virtual {p0, v1, v2}, Lde/rtner/security/auth/spi/PBKDF2Engine;->xor([B[B)V

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    .line 267
    :cond_0
    invoke-static {v1, v4, p1, p2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method protected assertPRF([B)V
    .locals 2

    .line 172
    iget-object v0, p0, Lde/rtner/security/auth/spi/PBKDF2Engine;->prf:Lde/rtner/security/auth/spi/PRF;

    if-nez v0, :cond_0

    .line 173
    new-instance v0, Lde/rtner/security/auth/spi/MacBasedPRF;

    iget-object v1, p0, Lde/rtner/security/auth/spi/PBKDF2Engine;->parameters:Lde/rtner/security/auth/spi/PBKDF2Parameters;

    invoke-virtual {v1}, Lde/rtner/security/auth/spi/PBKDF2Parameters;->getHashAlgorithm()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lde/rtner/security/auth/spi/MacBasedPRF;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lde/rtner/security/auth/spi/PBKDF2Engine;->prf:Lde/rtner/security/auth/spi/PRF;

    .line 175
    :cond_0
    iget-object v0, p0, Lde/rtner/security/auth/spi/PBKDF2Engine;->prf:Lde/rtner/security/auth/spi/PRF;

    invoke-interface {v0, p1}, Lde/rtner/security/auth/spi/PRF;->init([B)V

    return-void
.end method

.method protected ceil(II)I
    .locals 1

    .line 230
    rem-int v0, p1, p2

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 233
    :goto_0
    div-int/2addr p1, p2

    add-int/2addr p1, v0

    return p1
.end method

.method public deriveKey(Ljava/lang/String;)[B
    .locals 1

    const/4 v0, 0x0

    .line 112
    invoke-virtual {p0, p1, v0}, Lde/rtner/security/auth/spi/PBKDF2Engine;->deriveKey(Ljava/lang/String;I)[B

    move-result-object p1

    return-object p1
.end method

.method public deriveKey(Ljava/lang/String;I)[B
    .locals 1

    .line 118
    iget-object v0, p0, Lde/rtner/security/auth/spi/PBKDF2Engine;->parameters:Lde/rtner/security/auth/spi/PBKDF2Parameters;

    invoke-virtual {v0}, Lde/rtner/security/auth/spi/PBKDF2Parameters;->getHashCharset()Ljava/lang/String;

    move-result-object v0

    if-nez p1, :cond_0

    .line 120
    const-string p1, ""

    :cond_0
    if-nez v0, :cond_1

    .line 124
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    goto :goto_0

    .line 126
    :cond_1
    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    .line 131
    :goto_0
    invoke-virtual {p0, p1, p2}, Lde/rtner/security/auth/spi/PBKDF2Engine;->deriveKey([BI)[B

    move-result-object p1

    return-object p1

    :catch_0
    move-exception p1

    .line 129
    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method public deriveKey([BI)[B
    .locals 2

    .line 137
    invoke-virtual {p0, p1}, Lde/rtner/security/auth/spi/PBKDF2Engine;->assertPRF([B)V

    if-nez p2, :cond_0

    .line 139
    iget-object p1, p0, Lde/rtner/security/auth/spi/PBKDF2Engine;->prf:Lde/rtner/security/auth/spi/PRF;

    invoke-interface {p1}, Lde/rtner/security/auth/spi/PRF;->getHLen()I

    move-result p2

    .line 141
    :cond_0
    iget-object p1, p0, Lde/rtner/security/auth/spi/PBKDF2Engine;->prf:Lde/rtner/security/auth/spi/PRF;

    iget-object v0, p0, Lde/rtner/security/auth/spi/PBKDF2Engine;->parameters:Lde/rtner/security/auth/spi/PBKDF2Parameters;

    invoke-virtual {v0}, Lde/rtner/security/auth/spi/PBKDF2Parameters;->getSalt()[B

    move-result-object v0

    iget-object v1, p0, Lde/rtner/security/auth/spi/PBKDF2Engine;->parameters:Lde/rtner/security/auth/spi/PBKDF2Parameters;

    invoke-virtual {v1}, Lde/rtner/security/auth/spi/PBKDF2Parameters;->getIterationCount()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1, p2}, Lde/rtner/security/auth/spi/PBKDF2Engine;->PBKDF2(Lde/rtner/security/auth/spi/PRF;[BII)[B

    move-result-object p1

    return-object p1
.end method

.method public getParameters()Lde/rtner/security/auth/spi/PBKDF2Parameters;
    .locals 1

    .line 301
    iget-object v0, p0, Lde/rtner/security/auth/spi/PBKDF2Engine;->parameters:Lde/rtner/security/auth/spi/PBKDF2Parameters;

    return-object v0
.end method

.method public getPseudoRandomFunction()Lde/rtner/security/auth/spi/PRF;
    .locals 1

    .line 180
    iget-object v0, p0, Lde/rtner/security/auth/spi/PBKDF2Engine;->prf:Lde/rtner/security/auth/spi/PRF;

    return-object v0
.end method

.method public setParameters(Lde/rtner/security/auth/spi/PBKDF2Parameters;)V
    .locals 0

    .line 306
    iput-object p1, p0, Lde/rtner/security/auth/spi/PBKDF2Engine;->parameters:Lde/rtner/security/auth/spi/PBKDF2Parameters;

    return-void
.end method

.method public setPseudoRandomFunction(Lde/rtner/security/auth/spi/PRF;)V
    .locals 0

    .line 311
    iput-object p1, p0, Lde/rtner/security/auth/spi/PBKDF2Engine;->prf:Lde/rtner/security/auth/spi/PRF;

    return-void
.end method

.method public verifyKey(Ljava/lang/String;)Z
    .locals 6

    .line 148
    invoke-virtual {p0}, Lde/rtner/security/auth/spi/PBKDF2Engine;->getParameters()Lde/rtner/security/auth/spi/PBKDF2Parameters;

    move-result-object v0

    invoke-virtual {v0}, Lde/rtner/security/auth/spi/PBKDF2Parameters;->getDerivedKey()[B

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 149
    array-length v2, v0

    if-nez v2, :cond_0

    goto :goto_1

    .line 152
    :cond_0
    array-length v2, v0

    invoke-virtual {p0, p1, v2}, Lde/rtner/security/auth/spi/PBKDF2Engine;->deriveKey(Ljava/lang/String;I)[B

    move-result-object p1

    if-eqz p1, :cond_3

    .line 154
    array-length v2, p1

    array-length v3, v0

    if-eq v2, v3, :cond_1

    goto :goto_1

    :cond_1
    move v2, v1

    move v3, v2

    .line 158
    :goto_0
    array-length v4, p1

    if-ge v2, v4, :cond_2

    .line 159
    aget-byte v4, p1, v2

    aget-byte v5, v0, v2

    xor-int/2addr v4, v5

    or-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    if-nez v3, :cond_3

    const/4 p1, 0x1

    return p1

    :cond_3
    :goto_1
    return v1
.end method

.method protected xor([B[B)V
    .locals 3

    const/4 v0, 0x0

    .line 278
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    .line 279
    aget-byte v1, p1, v0

    aget-byte v2, p2, v0

    xor-int/2addr v1, v2

    int-to-byte v1, v1

    aput-byte v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
