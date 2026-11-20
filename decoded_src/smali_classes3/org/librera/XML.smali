.class public Lorg/librera/XML;
.super Ljava/lang/Object;
.source "XML.java"


# static fields
.field public static final AMP:Ljava/lang/Character;

.field public static final APOS:Ljava/lang/Character;

.field public static final BANG:Ljava/lang/Character;

.field public static final EQ:Ljava/lang/Character;

.field public static final GT:Ljava/lang/Character;

.field public static final LT:Ljava/lang/Character;

.field public static final NULL_ATTR:Ljava/lang/String; = "xsi:nil"

.field public static final QUEST:Ljava/lang/Character;

.field public static final QUOT:Ljava/lang/Character;

.field public static final SLASH:Ljava/lang/Character;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x26

    .line 42
    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v0

    sput-object v0, Lorg/librera/XML;->AMP:Ljava/lang/Character;

    const/16 v0, 0x27

    .line 45
    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v0

    sput-object v0, Lorg/librera/XML;->APOS:Ljava/lang/Character;

    const/16 v0, 0x21

    .line 48
    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v0

    sput-object v0, Lorg/librera/XML;->BANG:Ljava/lang/Character;

    const/16 v0, 0x3d

    .line 51
    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v0

    sput-object v0, Lorg/librera/XML;->EQ:Ljava/lang/Character;

    const/16 v0, 0x3e

    .line 54
    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v0

    sput-object v0, Lorg/librera/XML;->GT:Ljava/lang/Character;

    const/16 v0, 0x3c

    .line 57
    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v0

    sput-object v0, Lorg/librera/XML;->LT:Ljava/lang/Character;

    const/16 v0, 0x3f

    .line 60
    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v0

    sput-object v0, Lorg/librera/XML;->QUEST:Ljava/lang/Character;

    const/16 v0, 0x22

    .line 63
    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v0

    sput-object v0, Lorg/librera/XML;->QUOT:Ljava/lang/Character;

    const/16 v0, 0x2f

    .line 66
    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v0

    sput-object v0, Lorg/librera/XML;->SLASH:Ljava/lang/Character;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static codePointIterator(Ljava/lang/String;)Ljava/lang/Iterable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Iterable<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 85
    new-instance v0, Lorg/librera/XML$1;

    invoke-direct {v0, p0}, Lorg/librera/XML$1;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public static escape(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 129
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 130
    invoke-static {p0}, Lorg/librera/XML;->codePointIterator(Ljava/lang/String;)Ljava/lang/Iterable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v2, 0x22

    if-eq v1, v2, :cond_5

    const/16 v2, 0x3c

    if-eq v1, v2, :cond_4

    const/16 v2, 0x3e

    if-eq v1, v2, :cond_3

    const/16 v2, 0x26

    if-eq v1, v2, :cond_2

    const/16 v2, 0x27

    if-eq v1, v2, :cond_1

    .line 148
    invoke-static {v1}, Lorg/librera/XML;->mustEscape(I)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 149
    const-string v2, "&#x"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 150
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x3b

    .line 151
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 153
    :cond_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 145
    :cond_1
    const-string v1, "&apos;"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 133
    :cond_2
    const-string v1, "&amp;"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 139
    :cond_3
    const-string v1, "&gt;"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 136
    :cond_4
    const-string v1, "&lt;"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 142
    :cond_5
    const-string v1, "&quot;"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 157
    :cond_6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static mustEscape(I)Z
    .locals 1

    .line 173
    invoke-static {p0}, Ljava/lang/Character;->isISOControl(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x9

    if-eq p0, v0, :cond_0

    const/16 v0, 0xa

    if-eq p0, v0, :cond_0

    const/16 v0, 0xd

    if-ne p0, v0, :cond_4

    :cond_0
    const/16 v0, 0x20

    if-lt p0, v0, :cond_1

    const v0, 0xd7ff

    if-le p0, v0, :cond_3

    :cond_1
    const v0, 0xe000

    if-lt p0, v0, :cond_2

    const v0, 0xfffd

    if-le p0, v0, :cond_3

    :cond_2
    const/high16 v0, 0x10000

    if-lt p0, v0, :cond_4

    const v0, 0x10ffff

    if-le p0, v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    return p0

    :cond_4
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static noSpace(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 226
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 231
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v2

    if-nez v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 232
    :cond_0
    new-instance v0, Lorg/librera/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "\' contains a space character."

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/librera/JSONException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    return-void

    .line 228
    :cond_2
    new-instance p0, Lorg/librera/JSONException;

    const-string v0, "Empty string."

    invoke-direct {p0, v0}, Lorg/librera/JSONException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static parse(Lorg/librera/XMLTokener;Lorg/librera/LinkedJSONObject;Ljava/lang/String;Lorg/librera/XMLParserConfiguration;)Z
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 269
    invoke-virtual {p0}, Lorg/librera/XMLTokener;->nextToken()Ljava/lang/Object;

    move-result-object v0

    .line 273
    sget-object v1, Lorg/librera/XML;->BANG:Ljava/lang/Character;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_8

    .line 274
    invoke-virtual {p0}, Lorg/librera/XMLTokener;->next()C

    move-result p2

    const/16 v0, 0x2d

    if-ne p2, v0, :cond_1

    .line 276
    invoke-virtual {p0}, Lorg/librera/XMLTokener;->next()C

    move-result p1

    if-ne p1, v0, :cond_0

    .line 277
    const-string p1, "-->"

    invoke-virtual {p0, p1}, Lorg/librera/XMLTokener;->skipPast(Ljava/lang/String;)V

    return v3

    .line 280
    :cond_0
    invoke-virtual {p0}, Lorg/librera/XMLTokener;->back()V

    goto :goto_0

    :cond_1
    const/16 v0, 0x5b

    if-ne p2, v0, :cond_4

    .line 282
    invoke-virtual {p0}, Lorg/librera/XMLTokener;->nextToken()Ljava/lang/Object;

    move-result-object p2

    .line 283
    const-string v1, "CDATA"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 284
    invoke-virtual {p0}, Lorg/librera/XMLTokener;->next()C

    move-result p2

    if-ne p2, v0, :cond_3

    .line 285
    invoke-virtual {p0}, Lorg/librera/XMLTokener;->nextCDATA()Ljava/lang/String;

    move-result-object p0

    .line 286
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_2

    .line 287
    iget-object p2, p3, Lorg/librera/XMLParserConfiguration;->cDataTagName:Ljava/lang/String;

    invoke-virtual {p1, p2, p0}, Lorg/librera/LinkedJSONObject;->accumulate(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    :cond_2
    return v3

    .line 292
    :cond_3
    const-string p1, "Expected \'CDATA[\'"

    invoke-virtual {p0, p1}, Lorg/librera/XMLTokener;->syntaxError(Ljava/lang/String;)Lorg/librera/JSONException;

    move-result-object p0

    throw p0

    .line 296
    :cond_4
    :goto_0
    invoke-virtual {p0}, Lorg/librera/XMLTokener;->nextMeta()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 299
    sget-object p2, Lorg/librera/XML;->LT:Ljava/lang/Character;

    if-ne p1, p2, :cond_5

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 301
    :cond_5
    sget-object p2, Lorg/librera/XML;->GT:Ljava/lang/Character;

    if-ne p1, p2, :cond_6

    add-int/lit8 v2, v2, -0x1

    :cond_6
    :goto_1
    if-gtz v2, :cond_4

    return v3

    .line 298
    :cond_7
    const-string p1, "Missing \'>\' after \'<!\'."

    invoke-virtual {p0, p1}, Lorg/librera/XMLTokener;->syntaxError(Ljava/lang/String;)Lorg/librera/JSONException;

    move-result-object p0

    throw p0

    .line 306
    :cond_8
    sget-object v1, Lorg/librera/XML;->QUEST:Ljava/lang/Character;

    if-ne v0, v1, :cond_9

    .line 309
    const-string p1, "?>"

    invoke-virtual {p0, p1}, Lorg/librera/XMLTokener;->skipPast(Ljava/lang/String;)V

    return v3

    .line 311
    :cond_9
    sget-object v1, Lorg/librera/XML;->SLASH:Ljava/lang/Character;

    if-ne v0, v1, :cond_d

    .line 315
    invoke-virtual {p0}, Lorg/librera/XMLTokener;->nextToken()Ljava/lang/Object;

    move-result-object p1

    if-eqz p2, :cond_c

    .line 319
    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_b

    .line 322
    invoke-virtual {p0}, Lorg/librera/XMLTokener;->nextToken()Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lorg/librera/XML;->GT:Ljava/lang/Character;

    if-ne p1, p2, :cond_a

    return v2

    .line 323
    :cond_a
    const-string p1, "Misshaped close tag"

    invoke-virtual {p0, p1}, Lorg/librera/XMLTokener;->syntaxError(Ljava/lang/String;)Lorg/librera/JSONException;

    move-result-object p0

    throw p0

    .line 320
    :cond_b
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Mismatched "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " and "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/librera/XMLTokener;->syntaxError(Ljava/lang/String;)Lorg/librera/JSONException;

    move-result-object p0

    throw p0

    .line 317
    :cond_c
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Mismatched close tag "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/librera/XMLTokener;->syntaxError(Ljava/lang/String;)Lorg/librera/JSONException;

    move-result-object p0

    throw p0

    .line 327
    :cond_d
    instance-of p2, v0, Ljava/lang/Character;

    const-string v1, "Misshaped tag"

    if-nez p2, :cond_21

    .line 333
    check-cast v0, Ljava/lang/String;

    .line 335
    new-instance p2, Lorg/librera/LinkedJSONObject;

    invoke-direct {p2}, Lorg/librera/LinkedJSONObject;-><init>()V

    const/4 v4, 0x0

    move v6, v3

    :cond_e
    :goto_2
    move-object v5, v4

    :goto_3
    if-nez v5, :cond_f

    .line 339
    invoke-virtual {p0}, Lorg/librera/XMLTokener;->nextToken()Ljava/lang/Object;

    move-result-object v5

    .line 342
    :cond_f
    instance-of v7, v5, Ljava/lang/String;

    const-string v8, ""

    if-eqz v7, :cond_14

    .line 343
    check-cast v5, Ljava/lang/String;

    .line 344
    invoke-virtual {p0}, Lorg/librera/XMLTokener;->nextToken()Ljava/lang/Object;

    move-result-object v7

    .line 345
    sget-object v9, Lorg/librera/XML;->EQ:Ljava/lang/Character;

    if-ne v7, v9, :cond_13

    .line 346
    invoke-virtual {p0}, Lorg/librera/XMLTokener;->nextToken()Ljava/lang/Object;

    move-result-object v7

    .line 347
    instance-of v8, v7, Ljava/lang/String;

    if-eqz v8, :cond_12

    .line 351
    iget-boolean v8, p3, Lorg/librera/XMLParserConfiguration;->convertNilAttributeToNull:Z

    if-eqz v8, :cond_10

    const-string v8, "xsi:nil"

    .line 352
    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_10

    move-object v8, v7

    check-cast v8, Ljava/lang/String;

    .line 353
    invoke-static {v8}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_10

    move v6, v2

    goto :goto_2

    :cond_10
    if-nez v6, :cond_e

    .line 357
    iget-boolean v8, p3, Lorg/librera/XMLParserConfiguration;->keepStrings:Z

    if-eqz v8, :cond_11

    .line 358
    check-cast v7, Ljava/lang/String;

    goto :goto_4

    .line 359
    :cond_11
    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Lorg/librera/XML;->stringToValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 356
    :goto_4
    invoke-virtual {p2, v5, v7}, Lorg/librera/LinkedJSONObject;->accumulate(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    goto :goto_2

    .line 348
    :cond_12
    const-string p1, "Missing value"

    invoke-virtual {p0, p1}, Lorg/librera/XMLTokener;->syntaxError(Ljava/lang/String;)Lorg/librera/JSONException;

    move-result-object p0

    throw p0

    .line 363
    :cond_13
    invoke-virtual {p2, v5, v8}, Lorg/librera/LinkedJSONObject;->accumulate(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    move-object v5, v7

    goto :goto_3

    .line 367
    :cond_14
    sget-object v4, Lorg/librera/XML;->SLASH:Ljava/lang/Character;

    if-ne v5, v4, :cond_18

    .line 369
    invoke-virtual {p0}, Lorg/librera/XMLTokener;->nextToken()Ljava/lang/Object;

    move-result-object p3

    sget-object v2, Lorg/librera/XML;->GT:Ljava/lang/Character;

    if-ne p3, v2, :cond_17

    if-eqz v6, :cond_15

    .line 373
    sget-object p0, Lorg/librera/LinkedJSONObject;->NULL:Ljava/lang/Object;

    invoke-virtual {p1, v0, p0}, Lorg/librera/LinkedJSONObject;->accumulate(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    goto :goto_5

    .line 374
    :cond_15
    invoke-virtual {p2}, Lorg/librera/LinkedJSONObject;->length()I

    move-result p0

    if-lez p0, :cond_16

    .line 375
    invoke-virtual {p1, v0, p2}, Lorg/librera/LinkedJSONObject;->accumulate(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    goto :goto_5

    .line 377
    :cond_16
    invoke-virtual {p1, v0, v8}, Lorg/librera/LinkedJSONObject;->accumulate(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    :goto_5
    return v3

    .line 370
    :cond_17
    invoke-virtual {p0, v1}, Lorg/librera/XMLTokener;->syntaxError(Ljava/lang/String;)Lorg/librera/JSONException;

    move-result-object p0

    throw p0

    .line 381
    :cond_18
    sget-object v4, Lorg/librera/XML;->GT:Ljava/lang/Character;

    if-ne v5, v4, :cond_20

    .line 384
    :cond_19
    :goto_6
    invoke-virtual {p0}, Lorg/librera/XMLTokener;->nextContent()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_1b

    if-nez v0, :cond_1a

    return v3

    .line 387
    :cond_1a
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Unclosed tag "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/librera/XMLTokener;->syntaxError(Ljava/lang/String;)Lorg/librera/JSONException;

    move-result-object p0

    throw p0

    .line 390
    :cond_1b
    instance-of v4, v1, Ljava/lang/String;

    if-eqz v4, :cond_1d

    .line 391
    check-cast v1, Ljava/lang/String;

    .line 392
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_19

    .line 393
    iget-object v4, p3, Lorg/librera/XMLParserConfiguration;->cDataTagName:Ljava/lang/String;

    .line 394
    iget-boolean v5, p3, Lorg/librera/XMLParserConfiguration;->keepStrings:Z

    if-eqz v5, :cond_1c

    goto :goto_7

    :cond_1c
    invoke-static {v1}, Lorg/librera/XML;->stringToValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 393
    :goto_7
    invoke-virtual {p2, v4, v1}, Lorg/librera/LinkedJSONObject;->accumulate(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    goto :goto_6

    .line 397
    :cond_1d
    sget-object v4, Lorg/librera/XML;->LT:Ljava/lang/Character;

    if-ne v1, v4, :cond_19

    .line 399
    invoke-static {p0, p2, v0, p3}, Lorg/librera/XML;->parse(Lorg/librera/XMLTokener;Lorg/librera/LinkedJSONObject;Ljava/lang/String;Lorg/librera/XMLParserConfiguration;)Z

    move-result v1

    if-eqz v1, :cond_19

    .line 400
    invoke-virtual {p2}, Lorg/librera/LinkedJSONObject;->length()I

    move-result p0

    if-nez p0, :cond_1e

    .line 401
    invoke-virtual {p1, v0, v8}, Lorg/librera/LinkedJSONObject;->accumulate(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    goto :goto_8

    .line 402
    :cond_1e
    invoke-virtual {p2}, Lorg/librera/LinkedJSONObject;->length()I

    move-result p0

    if-ne p0, v2, :cond_1f

    iget-object p0, p3, Lorg/librera/XMLParserConfiguration;->cDataTagName:Ljava/lang/String;

    .line 403
    invoke-virtual {p2, p0}, Lorg/librera/LinkedJSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_1f

    .line 404
    iget-object p0, p3, Lorg/librera/XMLParserConfiguration;->cDataTagName:Ljava/lang/String;

    .line 405
    invoke-virtual {p2, p0}, Lorg/librera/LinkedJSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 404
    invoke-virtual {p1, v0, p0}, Lorg/librera/LinkedJSONObject;->accumulate(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    goto :goto_8

    .line 407
    :cond_1f
    invoke-virtual {p1, v0, p2}, Lorg/librera/LinkedJSONObject;->accumulate(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    :goto_8
    return v3

    .line 414
    :cond_20
    invoke-virtual {p0, v1}, Lorg/librera/XMLTokener;->syntaxError(Ljava/lang/String;)Lorg/librera/JSONException;

    move-result-object p0

    throw p0

    .line 328
    :cond_21
    invoke-virtual {p0, v1}, Lorg/librera/XMLTokener;->syntaxError(Ljava/lang/String;)Lorg/librera/JSONException;

    move-result-object p0

    throw p0
.end method

.method public static stringToValue(Ljava/lang/String;)Ljava/lang/Object;
    .locals 5

    .line 429
    const-string v0, ""

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 432
    :cond_0
    const-string v0, "true"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 433
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    .line 435
    :cond_1
    const-string v0, "false"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 436
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0

    .line 438
    :cond_2
    const-string v0, "null"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 439
    sget-object p0, Lorg/librera/LinkedJSONObject;->NULL:Ljava/lang/Object;

    return-object p0

    :cond_3
    const/4 v0, 0x0

    .line 447
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x30

    if-lt v0, v1, :cond_4

    const/16 v1, 0x39

    if-le v0, v1, :cond_5

    :cond_4
    const/16 v1, 0x2d

    if-ne v0, v1, :cond_9

    :cond_5
    const/16 v0, 0x2e

    .line 452
    :try_start_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, -0x1

    if-gt v0, v1, :cond_8

    const/16 v0, 0x65

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gt v0, v1, :cond_8

    const/16 v0, 0x45

    .line 453
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gt v0, v1, :cond_8

    const-string v0, "-0"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_0

    .line 459
    :cond_6
    invoke-static {p0}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    .line 460
    invoke-virtual {v0}, Ljava/lang/Long;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 461
    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-virtual {v0}, Ljava/lang/Long;->intValue()I

    move-result v3

    int-to-long v3, v3

    cmp-long v1, v1, v3

    if-nez v1, :cond_7

    .line 462
    invoke-virtual {v0}, Ljava/lang/Long;->intValue()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_7
    return-object v0

    .line 454
    :cond_8
    :goto_0
    invoke-static {p0}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v0

    .line 455
    invoke-virtual {v0}, Ljava/lang/Double;->isInfinite()Z

    move-result v1

    if-nez v1, :cond_9

    invoke-virtual {v0}, Ljava/lang/Double;->isNaN()Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v1, :cond_9

    return-object v0

    :catch_0
    :cond_9
    :goto_1
    return-object p0
.end method

.method public static toJSONObject(Ljava/io/Reader;)Lorg/librera/LinkedJSONObject;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 509
    sget-object v0, Lorg/librera/XMLParserConfiguration;->ORIGINAL:Lorg/librera/XMLParserConfiguration;

    invoke-static {p0, v0}, Lorg/librera/XML;->toJSONObject(Ljava/io/Reader;Lorg/librera/XMLParserConfiguration;)Lorg/librera/LinkedJSONObject;

    move-result-object p0

    return-object p0
.end method

.method public static toJSONObject(Ljava/io/Reader;Lorg/librera/XMLParserConfiguration;)Lorg/librera/LinkedJSONObject;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 559
    new-instance v0, Lorg/librera/LinkedJSONObject;

    invoke-direct {v0}, Lorg/librera/LinkedJSONObject;-><init>()V

    .line 560
    new-instance v1, Lorg/librera/XMLTokener;

    invoke-direct {v1, p0}, Lorg/librera/XMLTokener;-><init>(Ljava/io/Reader;)V

    .line 561
    :cond_0
    :goto_0
    invoke-virtual {v1}, Lorg/librera/XMLTokener;->more()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 562
    const-string p0, "<"

    invoke-virtual {v1, p0}, Lorg/librera/XMLTokener;->skipPast(Ljava/lang/String;)V

    .line 563
    invoke-virtual {v1}, Lorg/librera/XMLTokener;->more()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    .line 564
    invoke-static {v1, v0, p0, p1}, Lorg/librera/XML;->parse(Lorg/librera/XMLTokener;Lorg/librera/LinkedJSONObject;Ljava/lang/String;Lorg/librera/XMLParserConfiguration;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public static toJSONObject(Ljava/io/Reader;Z)Lorg/librera/LinkedJSONObject;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 534
    sget-object p1, Lorg/librera/XMLParserConfiguration;->KEEP_STRINGS:Lorg/librera/XMLParserConfiguration;

    invoke-static {p0, p1}, Lorg/librera/XML;->toJSONObject(Ljava/io/Reader;Lorg/librera/XMLParserConfiguration;)Lorg/librera/LinkedJSONObject;

    move-result-object p0

    return-object p0

    .line 536
    :cond_0
    sget-object p1, Lorg/librera/XMLParserConfiguration;->ORIGINAL:Lorg/librera/XMLParserConfiguration;

    invoke-static {p0, p1}, Lorg/librera/XML;->toJSONObject(Ljava/io/Reader;Lorg/librera/XMLParserConfiguration;)Lorg/librera/LinkedJSONObject;

    move-result-object p0

    return-object p0
.end method

.method public static toJSONObject(Ljava/lang/String;)Lorg/librera/LinkedJSONObject;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 490
    sget-object v0, Lorg/librera/XMLParserConfiguration;->ORIGINAL:Lorg/librera/XMLParserConfiguration;

    invoke-static {p0, v0}, Lorg/librera/XML;->toJSONObject(Ljava/lang/String;Lorg/librera/XMLParserConfiguration;)Lorg/librera/LinkedJSONObject;

    move-result-object p0

    return-object p0
.end method

.method public static toJSONObject(Ljava/lang/String;Lorg/librera/XMLParserConfiguration;)Lorg/librera/LinkedJSONObject;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 616
    new-instance v0, Ljava/io/StringReader;

    invoke-direct {v0, p0}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-static {v0, p1}, Lorg/librera/XML;->toJSONObject(Ljava/io/Reader;Lorg/librera/XMLParserConfiguration;)Lorg/librera/LinkedJSONObject;

    move-result-object p0

    return-object p0
.end method

.method public static toJSONObject(Ljava/lang/String;Z)Lorg/librera/LinkedJSONObject;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 592
    new-instance v0, Ljava/io/StringReader;

    invoke-direct {v0, p0}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-static {v0, p1}, Lorg/librera/XML;->toJSONObject(Ljava/io/Reader;Z)Lorg/librera/LinkedJSONObject;

    move-result-object p0

    return-object p0
.end method

.method public static toString(Ljava/lang/Object;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 628
    sget-object v1, Lorg/librera/XMLParserConfiguration;->ORIGINAL:Lorg/librera/XMLParserConfiguration;

    invoke-static {p0, v0, v1}, Lorg/librera/XML;->toString(Ljava/lang/Object;Ljava/lang/String;Lorg/librera/XMLParserConfiguration;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 642
    sget-object v0, Lorg/librera/XMLParserConfiguration;->ORIGINAL:Lorg/librera/XMLParserConfiguration;

    invoke-static {p0, p1, v0}, Lorg/librera/XML;->toString(Ljava/lang/Object;Ljava/lang/String;Lorg/librera/XMLParserConfiguration;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toString(Ljava/lang/Object;Ljava/lang/String;Lorg/librera/XMLParserConfiguration;)Ljava/lang/String;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 659
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 664
    instance-of v1, p0, Lorg/librera/LinkedJSONObject;

    const-string v2, "/>"

    const-string v3, "</"

    const/4 v4, 0x0

    if-eqz v1, :cond_c

    const/16 v1, 0x3c

    const/16 v5, 0x3e

    if-eqz p1, :cond_0

    .line 668
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 669
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 670
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 675
    :cond_0
    check-cast p0, Lorg/librera/LinkedJSONObject;

    .line 676
    invoke-virtual {p0}, Lorg/librera/LinkedJSONObject;->keySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_1
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 677
    invoke-virtual {p0, v7}, Lorg/librera/LinkedJSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    .line 678
    const-string v9, ""

    if-nez v8, :cond_2

    move-object v8, v9

    goto :goto_1

    .line 680
    :cond_2
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Class;->isArray()Z

    move-result v10

    if-eqz v10, :cond_3

    .line 681
    new-instance v10, Lorg/librera/JSONArray;

    invoke-direct {v10, v8}, Lorg/librera/JSONArray;-><init>(Ljava/lang/Object;)V

    move-object v8, v10

    .line 685
    :cond_3
    :goto_1
    iget-object v10, p2, Lorg/librera/XMLParserConfiguration;->cDataTagName:Ljava/lang/String;

    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6

    .line 686
    instance-of v7, v8, Lorg/librera/JSONArray;

    if-eqz v7, :cond_5

    .line 687
    check-cast v8, Lorg/librera/JSONArray;

    .line 688
    invoke-virtual {v8}, Lorg/librera/JSONArray;->length()I

    move-result v7

    move v9, v4

    :goto_2
    if-ge v9, v7, :cond_1

    if-lez v9, :cond_4

    const/16 v10, 0xa

    .line 692
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 694
    :cond_4
    invoke-virtual {v8, v9}, Lorg/librera/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v10

    .line 695
    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lorg/librera/XML;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 698
    :cond_5
    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lorg/librera/XML;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 703
    :cond_6
    instance-of v10, v8, Lorg/librera/JSONArray;

    if-eqz v10, :cond_8

    .line 704
    check-cast v8, Lorg/librera/JSONArray;

    .line 705
    invoke-virtual {v8}, Lorg/librera/JSONArray;->length()I

    move-result v9

    move v10, v4

    :goto_3
    if-ge v10, v9, :cond_1

    .line 708
    invoke-virtual {v8, v10}, Lorg/librera/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v11

    .line 709
    instance-of v12, v11, Lorg/librera/JSONArray;

    if-eqz v12, :cond_7

    .line 710
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 711
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 712
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v12, 0x0

    .line 713
    invoke-static {v11, v12, p2}, Lorg/librera/XML;->toString(Ljava/lang/Object;Ljava/lang/String;Lorg/librera/XMLParserConfiguration;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 714
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 715
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 716
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 718
    :cond_7
    invoke-static {v11, v7, p2}, Lorg/librera/XML;->toString(Ljava/lang/Object;Ljava/lang/String;Lorg/librera/XMLParserConfiguration;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_4
    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    .line 721
    :cond_8
    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_9

    .line 722
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 723
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 724
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_0

    .line 729
    :cond_9
    invoke-static {v8, v7, p2}, Lorg/librera/XML;->toString(Ljava/lang/Object;Ljava/lang/String;Lorg/librera/XMLParserConfiguration;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_0

    :cond_a
    if-eqz p1, :cond_b

    .line 735
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 736
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 737
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 739
    :cond_b
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_c
    if-eqz p0, :cond_11

    .line 743
    instance-of v1, p0, Lorg/librera/JSONArray;

    if-nez v1, :cond_d

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->isArray()Z

    move-result v1

    if-eqz v1, :cond_11

    .line 744
    :cond_d
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->isArray()Z

    move-result v1

    if-eqz v1, :cond_e

    .line 745
    new-instance v1, Lorg/librera/JSONArray;

    invoke-direct {v1, p0}, Lorg/librera/JSONArray;-><init>(Ljava/lang/Object;)V

    goto :goto_5

    .line 747
    :cond_e
    move-object v1, p0

    check-cast v1, Lorg/librera/JSONArray;

    .line 749
    :goto_5
    invoke-virtual {v1}, Lorg/librera/JSONArray;->length()I

    move-result p0

    :goto_6
    if-ge v4, p0, :cond_10

    .line 752
    invoke-virtual {v1, v4}, Lorg/librera/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v2

    if-nez p1, :cond_f

    .line 756
    const-string v3, "array"

    goto :goto_7

    :cond_f
    move-object v3, p1

    :goto_7
    invoke-static {v2, v3, p2}, Lorg/librera/XML;->toString(Ljava/lang/Object;Ljava/lang/String;Lorg/librera/XMLParserConfiguration;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    .line 758
    :cond_10
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_11
    if-nez p0, :cond_12

    .line 761
    const-string p0, "null"

    goto :goto_8

    :cond_12
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/librera/XML;->escape(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_8
    if-nez p1, :cond_13

    .line 762
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "\""

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 763
    :cond_13
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p2

    const-string v0, "<"

    if-nez p2, :cond_14

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 764
    :cond_14
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ">"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static unescape(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 194
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 195
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    .line 196
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x26

    if-ne v3, v4, :cond_1

    const/16 v4, 0x3b

    .line 198
    invoke-virtual {p0, v4, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v4

    if-le v4, v2, :cond_0

    add-int/lit8 v3, v2, 0x1

    .line 200
    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 201
    invoke-static {v3}, Lorg/librera/XMLTokener;->unescapeEntity(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 203
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    add-int/2addr v2, v3

    goto :goto_1

    .line 207
    :cond_0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 211
    :cond_1
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 214
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
