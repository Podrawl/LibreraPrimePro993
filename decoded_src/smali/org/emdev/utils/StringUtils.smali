.class public Lorg/emdev/utils/StringUtils;
.super Ljava/lang/Object;
.source "StringUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/emdev/utils/StringUtils$NaturalFileComparator;,
        Lorg/emdev/utils/StringUtils$NaturalStringComparator;
    }
.end annotation


# static fields
.field public static final NFC:Lorg/emdev/utils/StringUtils$NaturalFileComparator;

.field public static final NSC:Lorg/emdev/utils/StringUtils$NaturalStringComparator;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 14
    new-instance v0, Lorg/emdev/utils/StringUtils$NaturalStringComparator;

    invoke-direct {v0}, Lorg/emdev/utils/StringUtils$NaturalStringComparator;-><init>()V

    sput-object v0, Lorg/emdev/utils/StringUtils;->NSC:Lorg/emdev/utils/StringUtils$NaturalStringComparator;

    .line 16
    new-instance v0, Lorg/emdev/utils/StringUtils$NaturalFileComparator;

    invoke-direct {v0}, Lorg/emdev/utils/StringUtils$NaturalFileComparator;-><init>()V

    sput-object v0, Lorg/emdev/utils/StringUtils;->NFC:Lorg/emdev/utils/StringUtils$NaturalFileComparator;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final compareNatural(Ljava/lang/String;Ljava/lang/String;)I
    .locals 10

    .line 84
    invoke-static {}, Ljava/text/Collator;->getInstance()Ljava/text/Collator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    .line 87
    :cond_0
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ne v2, v4, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    if-ne v3, v4, :cond_1

    return v1

    .line 90
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, -0x1

    if-ne v2, v4, :cond_2

    return v5

    .line 93
    :cond_2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v6, 0x1

    if-ne v3, v4, :cond_3

    return v6

    .line 97
    :cond_3
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isDigit(C)Z

    move-result v4

    if-eqz v4, :cond_19

    .line 98
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isDigit(C)Z

    move-result v4

    if-eqz v4, :cond_19

    move v4, v1

    .line 100
    :cond_4
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0x30

    if-ne v7, v8, :cond_5

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v2, v2, 0x1

    .line 103
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v7

    if-ne v2, v7, :cond_4

    :cond_5
    move v7, v1

    .line 108
    :cond_6
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v9

    if-ne v9, v8, :cond_7

    add-int/lit8 v7, v7, 0x1

    add-int/lit8 v3, v3, 0x1

    .line 111
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v9

    if-ne v3, v9, :cond_6

    .line 115
    :cond_7
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v8

    if-eq v2, v8, :cond_8

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8}, Ljava/lang/Character;->isDigit(C)Z

    move-result v8

    if-nez v8, :cond_9

    .line 116
    :cond_8
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v8

    if-eq v3, v8, :cond_0

    .line 117
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8}, Ljava/lang/Character;->isDigit(C)Z

    move-result v8

    if-nez v8, :cond_9

    goto :goto_0

    .line 120
    :cond_9
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v8

    if-eq v2, v8, :cond_a

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8}, Ljava/lang/Character;->isDigit(C)Z

    move-result v8

    if-nez v8, :cond_b

    .line 121
    :cond_a
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v8

    if-eq v3, v8, :cond_b

    .line 122
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v8

    .line 121
    invoke-static {v8}, Ljava/lang/Character;->isDigit(C)Z

    move-result v8

    if-eqz v8, :cond_b

    return v5

    .line 125
    :cond_b
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v8

    if-eq v3, v8, :cond_18

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8}, Ljava/lang/Character;->isDigit(C)Z

    move-result v8

    if-nez v8, :cond_c

    goto/16 :goto_2

    :cond_c
    move v8, v1

    :cond_d
    if-nez v8, :cond_e

    .line 132
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v9

    sub-int/2addr v8, v9

    :cond_e
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v3, v3, 0x1

    .line 136
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v9

    if-ne v2, v9, :cond_10

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v9

    if-ne v3, v9, :cond_10

    if-eqz v8, :cond_f

    goto :goto_1

    :cond_f
    sub-int/2addr v4, v7

    return v4

    .line 139
    :cond_10
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v9

    if-ne v2, v9, :cond_12

    if-nez v8, :cond_11

    return v5

    .line 143
    :cond_11
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result p0

    invoke-static {p0}, Ljava/lang/Character;->isDigit(C)Z

    move-result p0

    if-eqz p0, :cond_15

    return v5

    .line 145
    :cond_12
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v9

    if-ne v3, v9, :cond_14

    if-nez v8, :cond_13

    return v6

    .line 149
    :cond_13
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result p0

    invoke-static {p0}, Ljava/lang/Character;->isDigit(C)Z

    move-result p0

    if-eqz p0, :cond_15

    return v6

    .line 151
    :cond_14
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v9

    invoke-static {v9}, Ljava/lang/Character;->isDigit(C)Z

    move-result v9

    if-nez v9, :cond_16

    .line 152
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v9

    invoke-static {v9}, Ljava/lang/Character;->isDigit(C)Z

    move-result v9

    if-nez v9, :cond_16

    if-eqz v8, :cond_0

    :cond_15
    :goto_1
    return v8

    .line 158
    :cond_16
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v9

    invoke-static {v9}, Ljava/lang/Character;->isDigit(C)Z

    move-result v9

    if-nez v9, :cond_17

    return v5

    .line 161
    :cond_17
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v9

    invoke-static {v9}, Ljava/lang/Character;->isDigit(C)Z

    move-result v9

    if-nez v9, :cond_d

    :cond_18
    :goto_2
    return v6

    :cond_19
    move v4, v2

    :cond_1a
    add-int/2addr v4, v6

    .line 170
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_1b

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->isDigit(C)Z

    move-result v5

    if-eqz v5, :cond_1a

    :cond_1b
    move v5, v3

    :cond_1c
    add-int/2addr v5, v6

    .line 173
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v7

    if-ge v5, v7, :cond_1d

    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-static {v7}, Ljava/lang/Character;->isDigit(C)Z

    move-result v7

    if-eqz v7, :cond_1c

    .line 175
    :cond_1d
    invoke-virtual {p0, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 176
    invoke-virtual {p1, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 177
    invoke-virtual {v0, v2, v3}, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_1e

    return v2

    :cond_1e
    move v2, v4

    move v3, v5

    goto/16 :goto_0
.end method

.method public static getNaturalFileComparator()Ljava/util/Comparator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Comparator<",
            "-",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 187
    sget-object v0, Lorg/emdev/utils/StringUtils;->NFC:Lorg/emdev/utils/StringUtils$NaturalFileComparator;

    return-object v0
.end method

.method public static md5(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 25
    :try_start_0
    const-string v0, "MD5"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 26
    invoke-virtual {v0}, Ljava/security/MessageDigest;->reset()V

    .line 27
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->update([B)V

    .line 28
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    .line 29
    array-length v0, p0

    .line 30
    new-instance v1, Ljava/lang/StringBuilder;

    shl-int/lit8 v2, v0, 0x1

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 32
    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xf0

    shr-int/lit8 v3, v3, 0x4

    const/16 v4, 0x10

    invoke-static {v3, v4}, Ljava/lang/Character;->forDigit(II)C

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 33
    aget-byte v3, p0, v2

    and-int/lit8 v3, v3, 0xf

    invoke-static {v3, v4}, Ljava/lang/Character;->forDigit(II)C

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 35
    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 37
    invoke-virtual {p0}, Ljava/security/NoSuchAlgorithmException;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static merge(Ljava/lang/String;Ljava/util/Collection;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 68
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 69
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 70
    invoke-static {v1}, Lorg/emdev/utils/LengthUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 71
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v2

    if-lez v2, :cond_1

    .line 72
    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 74
    :cond_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 77
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static varargs merge(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 55
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 56
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p1, v2

    .line 57
    invoke-static {v3}, Lorg/emdev/utils/LengthUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 58
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v4

    if-lez v4, :cond_0

    .line 59
    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 61
    :cond_0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 64
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static split([CII[I[I)I
    .locals 8

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    if-nez p2, :cond_1

    return v0

    :cond_1
    move v1, p1

    move v4, v1

    move v2, v0

    move v3, v2

    :goto_0
    add-int v5, p1, p2

    const/4 v6, 0x1

    if-ge v1, v5, :cond_5

    .line 201
    aget-char v5, p0, v1

    const/16 v7, 0x20

    if-eq v5, v7, :cond_3

    const/16 v7, 0xd

    if-eq v5, v7, :cond_3

    const/16 v7, 0xa

    if-eq v5, v7, :cond_3

    const/16 v7, 0x9

    if-ne v5, v7, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    move v2, v6

    goto :goto_0

    :cond_3
    :goto_1
    if-eqz v2, :cond_4

    .line 203
    aput v4, p3, v3

    sub-int v2, v1, v4

    .line 204
    aput v2, p4, v3

    add-int/lit8 v3, v3, 0x1

    move v2, v0

    :cond_4
    add-int/lit8 v4, v1, 0x1

    move v1, v4

    goto :goto_0

    :cond_5
    if-eqz v2, :cond_6

    .line 215
    aput v4, p3, v3

    sub-int/2addr v1, v4

    .line 216
    aput v1, p4, v3

    add-int/2addr v3, v6

    :cond_6
    return v3
.end method

.method public static split(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 43
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 45
    invoke-virtual {p1, p0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 46
    array-length p1, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_1

    aget-object v2, p0, v1

    .line 47
    invoke-static {v2}, Lorg/emdev/utils/LengthUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 48
    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method
