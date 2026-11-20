.class public Lorg/librera/JSONArray;
.super Ljava/lang/Object;
.source "JSONArray.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field private final myArrayList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 95
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/librera/JSONArray;->myArrayList:Ljava/util/ArrayList;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 195
    invoke-direct {p0}, Lorg/librera/JSONArray;-><init>()V

    .line 196
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 197
    invoke-static {p1}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    .line 198
    iget-object v1, p0, Lorg/librera/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->ensureCapacity(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 200
    invoke-static {p1, v1}, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lorg/librera/LinkedJSONObject;->wrap(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v2}, Lorg/librera/JSONArray;->put(Ljava/lang/Object;)Lorg/librera/JSONArray;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void

    .line 203
    :cond_1
    new-instance p1, Lorg/librera/JSONException;

    const-string v0, "JSONArray initial value should be a string or collection or array."

    invoke-direct {p1, v0}, Lorg/librera/JSONException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 162
    new-instance v0, Lorg/librera/JSONTokener;

    invoke-direct {v0, p1}, Lorg/librera/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lorg/librera/JSONArray;-><init>(Lorg/librera/JSONTokener;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Collection;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)V"
        }
    .end annotation

    .line 171
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-nez p1, :cond_0

    .line 173
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lorg/librera/JSONArray;->myArrayList:Ljava/util/ArrayList;

    return-void

    .line 175
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lorg/librera/JSONArray;->myArrayList:Ljava/util/ArrayList;

    .line 176
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 177
    iget-object v1, p0, Lorg/librera/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-static {v0}, Lorg/librera/LinkedJSONObject;->wrap(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-void
.end method

.method public constructor <init>(Lorg/librera/JSONTokener;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 107
    invoke-direct {p0}, Lorg/librera/JSONArray;-><init>()V

    .line 108
    invoke-virtual {p1}, Lorg/librera/JSONTokener;->nextClean()C

    move-result v0

    const/16 v1, 0x5b

    if-ne v0, v1, :cond_8

    .line 112
    invoke-virtual {p1}, Lorg/librera/JSONTokener;->nextClean()C

    move-result v0

    .line 113
    const-string v1, "Expected a \',\' or \']\'"

    if-eqz v0, :cond_7

    const/16 v2, 0x5d

    if-eq v0, v2, :cond_6

    .line 118
    invoke-virtual {p1}, Lorg/librera/JSONTokener;->back()V

    .line 120
    :goto_0
    invoke-virtual {p1}, Lorg/librera/JSONTokener;->nextClean()C

    move-result v0

    const/16 v3, 0x2c

    if-ne v0, v3, :cond_0

    .line 121
    invoke-virtual {p1}, Lorg/librera/JSONTokener;->back()V

    .line 122
    iget-object v0, p0, Lorg/librera/JSONArray;->myArrayList:Ljava/util/ArrayList;

    sget-object v4, Lorg/librera/LinkedJSONObject;->NULL:Ljava/lang/Object;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 124
    :cond_0
    invoke-virtual {p1}, Lorg/librera/JSONTokener;->back()V

    .line 125
    iget-object v0, p0, Lorg/librera/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {p1}, Lorg/librera/JSONTokener;->nextValue()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 127
    :goto_1
    invoke-virtual {p1}, Lorg/librera/JSONTokener;->nextClean()C

    move-result v0

    if-eqz v0, :cond_5

    if-eq v0, v3, :cond_2

    if-ne v0, v2, :cond_1

    goto :goto_2

    .line 145
    :cond_1
    invoke-virtual {p1, v1}, Lorg/librera/JSONTokener;->syntaxError(Ljava/lang/String;)Lorg/librera/JSONException;

    move-result-object p1

    throw p1

    .line 132
    :cond_2
    invoke-virtual {p1}, Lorg/librera/JSONTokener;->nextClean()C

    move-result v0

    if-eqz v0, :cond_4

    if-ne v0, v2, :cond_3

    goto :goto_2

    .line 140
    :cond_3
    invoke-virtual {p1}, Lorg/librera/JSONTokener;->back()V

    goto :goto_0

    .line 135
    :cond_4
    invoke-virtual {p1, v1}, Lorg/librera/JSONTokener;->syntaxError(Ljava/lang/String;)Lorg/librera/JSONException;

    move-result-object p1

    throw p1

    .line 130
    :cond_5
    invoke-virtual {p1, v1}, Lorg/librera/JSONTokener;->syntaxError(Ljava/lang/String;)Lorg/librera/JSONException;

    move-result-object p1

    throw p1

    :cond_6
    :goto_2
    return-void

    .line 115
    :cond_7
    invoke-virtual {p1, v1}, Lorg/librera/JSONTokener;->syntaxError(Ljava/lang/String;)Lorg/librera/JSONException;

    move-result-object p1

    throw p1

    .line 109
    :cond_8
    const-string v0, "A JSONArray text must start with \'[\'"

    invoke-virtual {p1, v0}, Lorg/librera/JSONTokener;->syntaxError(Ljava/lang/String;)Lorg/librera/JSONException;

    move-result-object p1

    throw p1
.end method


# virtual methods
.method public get(I)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 223
    invoke-virtual {p0, p1}, Lorg/librera/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 225
    :cond_0
    new-instance v0, Lorg/librera/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "JSONArray["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "] not found."

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/librera/JSONException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getBigDecimal(I)Ljava/math/BigDecimal;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 345
    invoke-virtual {p0, p1}, Lorg/librera/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    .line 346
    invoke-static {v0, v1}, Lorg/librera/LinkedJSONObject;->objectToBigDecimal(Ljava/lang/Object;Ljava/math/BigDecimal;)Ljava/math/BigDecimal;

    move-result-object v1

    if-eqz v1, :cond_0

    return-object v1

    .line 348
    :cond_0
    new-instance v1, Lorg/librera/JSONException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "JSONArray["

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "] could not convert to BigDecimal ("

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lorg/librera/JSONException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public getBigInteger(I)Ljava/math/BigInteger;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 365
    invoke-virtual {p0, p1}, Lorg/librera/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    .line 366
    invoke-static {v0, v1}, Lorg/librera/LinkedJSONObject;->objectToBigInteger(Ljava/lang/Object;Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    if-eqz v1, :cond_0

    return-object v1

    .line 368
    :cond_0
    new-instance v1, Lorg/librera/JSONException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "JSONArray["

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "] could not convert to BigDecimal ("

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lorg/librera/JSONException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public getBoolean(I)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 242
    invoke-virtual {p0, p1}, Lorg/librera/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 243
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_0

    move-object v2, v0

    check-cast v2, Ljava/lang/String;

    const-string v3, "false"

    .line 245
    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 247
    :cond_0
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    if-eqz v1, :cond_1

    check-cast v0, Ljava/lang/String;

    const-string v1, "true"

    .line 249
    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 252
    :cond_1
    new-instance v0, Lorg/librera/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "JSONArray["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "] is not a boolean."

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/librera/JSONException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    :goto_0
    const/4 p1, 0x1

    return p1

    :cond_3
    :goto_1
    const/4 p1, 0x0

    return p1
.end method

.method public getDouble(I)D
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 266
    invoke-virtual {p0, p1}, Lorg/librera/JSONArray;->getNumber(I)Ljava/lang/Number;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    return-wide v0
.end method

.method public getEnum(Ljava/lang/Class;I)Ljava/lang/Enum;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(",
            "Ljava/lang/Class<",
            "TE;>;I)TE;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 320
    invoke-virtual {p0, p1, p2}, Lorg/librera/JSONArray;->optEnum(Ljava/lang/Class;I)Ljava/lang/Enum;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 325
    :cond_0
    new-instance v0, Lorg/librera/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "JSONArray["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "] is not an enum of type "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 326
    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/librera/LinkedJSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/librera/JSONException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getFloat(I)F
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 280
    invoke-virtual {p0, p1}, Lorg/librera/JSONArray;->getNumber(I)Ljava/lang/Number;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    return p1
.end method

.method public getInt(I)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 384
    invoke-virtual {p0, p1}, Lorg/librera/JSONArray;->getNumber(I)Ljava/lang/Number;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    return p1
.end method

.method public getJSONArray(I)Lorg/librera/JSONArray;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 398
    invoke-virtual {p0, p1}, Lorg/librera/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 399
    instance-of v1, v0, Lorg/librera/JSONArray;

    if-eqz v1, :cond_0

    .line 400
    check-cast v0, Lorg/librera/JSONArray;

    return-object v0

    .line 402
    :cond_0
    new-instance v0, Lorg/librera/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "JSONArray["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "] is not a JSONArray."

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/librera/JSONException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getJSONObject(I)Lorg/librera/LinkedJSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 416
    invoke-virtual {p0, p1}, Lorg/librera/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 417
    instance-of v1, v0, Lorg/librera/LinkedJSONObject;

    if-eqz v1, :cond_0

    .line 418
    check-cast v0, Lorg/librera/LinkedJSONObject;

    return-object v0

    .line 420
    :cond_0
    new-instance v0, Lorg/librera/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "JSONArray["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "] is not a LinkedJSONObject."

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/librera/JSONException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getLong(I)J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 434
    invoke-virtual {p0, p1}, Lorg/librera/JSONArray;->getNumber(I)Ljava/lang/Number;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public getNumber(I)Ljava/lang/Number;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 294
    invoke-virtual {p0, p1}, Lorg/librera/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 296
    :try_start_0
    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_0

    .line 297
    check-cast v0, Ljava/lang/Number;

    return-object v0

    .line 299
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/librera/LinkedJSONObject;->stringToNumber(Ljava/lang/String;)Ljava/lang/Number;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception v0

    .line 301
    new-instance v1, Lorg/librera/JSONException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "JSONArray["

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "] is not a number."

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1, v0}, Lorg/librera/JSONException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public getString(I)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 447
    invoke-virtual {p0, p1}, Lorg/librera/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 448
    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 449
    check-cast v0, Ljava/lang/String;

    return-object v0

    .line 451
    :cond_0
    new-instance v0, Lorg/librera/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "JSONArray["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "] not a string."

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/librera/JSONException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 1455
    iget-object v0, p0, Lorg/librera/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public isNull(I)Z
    .locals 1

    .line 462
    sget-object v0, Lorg/librera/LinkedJSONObject;->NULL:Ljava/lang/Object;

    invoke-virtual {p0, p1}, Lorg/librera/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 210
    iget-object v0, p0, Lorg/librera/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public join(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 477
    invoke-virtual {p0}, Lorg/librera/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_0

    .line 479
    const-string p1, ""

    return-object p1

    .line 482
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lorg/librera/JSONArray;->myArrayList:Ljava/util/ArrayList;

    const/4 v3, 0x0

    .line 483
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lorg/librera/LinkedJSONObject;->valueToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x1

    :goto_0
    if-ge v2, v0, :cond_1

    .line 486
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lorg/librera/JSONArray;->myArrayList:Ljava/util/ArrayList;

    .line 487
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lorg/librera/LinkedJSONObject;->valueToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 489
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public length()I
    .locals 1

    .line 498
    iget-object v0, p0, Lorg/librera/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public opt(I)Ljava/lang/Object;
    .locals 1

    if-ltz p1, :cond_1

    .line 509
    invoke-virtual {p0}, Lorg/librera/JSONArray;->length()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 510
    :cond_0
    iget-object v0, p0, Lorg/librera/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public optBigDecimal(ILjava/math/BigDecimal;)Ljava/math/BigDecimal;
    .locals 0

    .line 729
    invoke-virtual {p0, p1}, Lorg/librera/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object p1

    .line 730
    invoke-static {p1, p2}, Lorg/librera/LinkedJSONObject;->objectToBigDecimal(Ljava/lang/Object;Ljava/math/BigDecimal;)Ljava/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method

.method public optBigInteger(ILjava/math/BigInteger;)Ljava/math/BigInteger;
    .locals 0

    .line 710
    invoke-virtual {p0, p1}, Lorg/librera/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object p1

    .line 711
    invoke-static {p1, p2}, Lorg/librera/LinkedJSONObject;->objectToBigInteger(Ljava/lang/Object;Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    return-object p1
.end method

.method public optBoolean(I)Z
    .locals 1

    const/4 v0, 0x0

    .line 523
    invoke-virtual {p0, p1, v0}, Lorg/librera/JSONArray;->optBoolean(IZ)Z

    move-result p1

    return p1
.end method

.method public optBoolean(IZ)Z
    .locals 0

    .line 539
    :try_start_0
    invoke-virtual {p0, p1}, Lorg/librera/JSONArray;->getBoolean(I)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    return p2
.end method

.method public optDouble(I)D
    .locals 2

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 555
    invoke-virtual {p0, p1, v0, v1}, Lorg/librera/JSONArray;->optDouble(ID)D

    move-result-wide v0

    return-wide v0
.end method

.method public optDouble(ID)D
    .locals 1

    const/4 v0, 0x0

    .line 570
    invoke-virtual {p0, p1, v0}, Lorg/librera/JSONArray;->optNumber(ILjava/lang/Number;)Ljava/lang/Number;

    move-result-object p1

    if-nez p1, :cond_0

    return-wide p2

    .line 574
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p1

    return-wide p1
.end method

.method public optEnum(Ljava/lang/Class;I)Ljava/lang/Enum;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(",
            "Ljava/lang/Class<",
            "TE;>;I)TE;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 661
    invoke-virtual {p0, p1, p2, v0}, Lorg/librera/JSONArray;->optEnum(Ljava/lang/Class;ILjava/lang/Enum;)Ljava/lang/Enum;

    move-result-object p1

    return-object p1
.end method

.method public optEnum(Ljava/lang/Class;ILjava/lang/Enum;)Ljava/lang/Enum;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Enum<",
            "TE;>;>(",
            "Ljava/lang/Class<",
            "TE;>;ITE;)TE;"
        }
    .end annotation

    .line 680
    :try_start_0
    invoke-virtual {p0, p2}, Lorg/librera/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object p2

    .line 681
    sget-object v0, Lorg/librera/LinkedJSONObject;->NULL:Ljava/lang/Object;

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 684
    :cond_0
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 687
    check-cast p2, Ljava/lang/Enum;

    return-object p2

    .line 690
    :cond_1
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    :goto_0
    return-object p3
.end method

.method public optFloat(I)F
    .locals 1

    const/high16 v0, 0x7fc00000    # Float.NaN

    .line 591
    invoke-virtual {p0, p1, v0}, Lorg/librera/JSONArray;->optFloat(IF)F

    move-result p1

    return p1
.end method

.method public optFloat(IF)F
    .locals 1

    const/4 v0, 0x0

    .line 606
    invoke-virtual {p0, p1, v0}, Lorg/librera/JSONArray;->optNumber(ILjava/lang/Number;)Ljava/lang/Number;

    move-result-object p1

    if-nez p1, :cond_0

    return p2

    .line 610
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    return p1
.end method

.method public optInt(I)I
    .locals 1

    const/4 v0, 0x0

    .line 627
    invoke-virtual {p0, p1, v0}, Lorg/librera/JSONArray;->optInt(II)I

    move-result p1

    return p1
.end method

.method public optInt(II)I
    .locals 1

    const/4 v0, 0x0

    .line 642
    invoke-virtual {p0, p1, v0}, Lorg/librera/JSONArray;->optNumber(ILjava/lang/Number;)Ljava/lang/Number;

    move-result-object p1

    if-nez p1, :cond_0

    return p2

    .line 646
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    return p1
.end method

.method public optJSONArray(I)Lorg/librera/JSONArray;
    .locals 1

    .line 742
    invoke-virtual {p0, p1}, Lorg/librera/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object p1

    .line 743
    instance-of v0, p1, Lorg/librera/JSONArray;

    if-eqz v0, :cond_0

    check-cast p1, Lorg/librera/JSONArray;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public optJSONObject(I)Lorg/librera/LinkedJSONObject;
    .locals 1

    .line 756
    invoke-virtual {p0, p1}, Lorg/librera/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object p1

    .line 757
    instance-of v0, p1, Lorg/librera/LinkedJSONObject;

    if-eqz v0, :cond_0

    check-cast p1, Lorg/librera/LinkedJSONObject;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public optLong(I)J
    .locals 2

    const-wide/16 v0, 0x0

    .line 770
    invoke-virtual {p0, p1, v0, v1}, Lorg/librera/JSONArray;->optLong(IJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public optLong(IJ)J
    .locals 1

    const/4 v0, 0x0

    .line 785
    invoke-virtual {p0, p1, v0}, Lorg/librera/JSONArray;->optNumber(ILjava/lang/Number;)Ljava/lang/Number;

    move-result-object p1

    if-nez p1, :cond_0

    return-wide p2

    .line 789
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p1

    return-wide p1
.end method

.method public optNumber(I)Ljava/lang/Number;
    .locals 1

    const/4 v0, 0x0

    .line 803
    invoke-virtual {p0, p1, v0}, Lorg/librera/JSONArray;->optNumber(ILjava/lang/Number;)Ljava/lang/Number;

    move-result-object p1

    return-object p1
.end method

.method public optNumber(ILjava/lang/Number;)Ljava/lang/Number;
    .locals 1

    .line 819
    invoke-virtual {p0, p1}, Lorg/librera/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object p1

    .line 820
    sget-object v0, Lorg/librera/LinkedJSONObject;->NULL:Ljava/lang/Object;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 823
    :cond_0
    instance-of v0, p1, Ljava/lang/Number;

    if-eqz v0, :cond_1

    .line 824
    check-cast p1, Ljava/lang/Number;

    return-object p1

    .line 827
    :cond_1
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 829
    :try_start_0
    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lorg/librera/LinkedJSONObject;->stringToNumber(Ljava/lang/String;)Ljava/lang/Number;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    :cond_2
    :goto_0
    return-object p2
.end method

.method public optQuery(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 1187
    new-instance v0, Lorg/librera/JSONPointer;

    invoke-direct {v0, p1}, Lorg/librera/JSONPointer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lorg/librera/JSONArray;->optQuery(Lorg/librera/JSONPointer;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public optQuery(Lorg/librera/JSONPointer;)Ljava/lang/Object;
    .locals 0

    .line 1200
    :try_start_0
    invoke-virtual {p1, p0}, Lorg/librera/JSONPointer;->queryFrom(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Lorg/librera/JSONPointerException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public optString(I)Ljava/lang/String;
    .locals 1

    .line 847
    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Lorg/librera/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public optString(ILjava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 861
    invoke-virtual {p0, p1}, Lorg/librera/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object p1

    .line 862
    sget-object v0, Lorg/librera/LinkedJSONObject;->NULL:Ljava/lang/Object;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p2

    .line 863
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public put(D)Lorg/librera/JSONArray;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 901
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/librera/JSONArray;->put(Ljava/lang/Object;)Lorg/librera/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public put(F)Lorg/librera/JSONArray;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 914
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/librera/JSONArray;->put(Ljava/lang/Object;)Lorg/librera/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public put(I)Lorg/librera/JSONArray;
    .locals 0

    .line 925
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/librera/JSONArray;->put(Ljava/lang/Object;)Lorg/librera/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public put(ID)Lorg/librera/JSONArray;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 1019
    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/librera/JSONArray;->put(ILjava/lang/Object;)Lorg/librera/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public put(IF)Lorg/librera/JSONArray;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 1036
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/librera/JSONArray;->put(ILjava/lang/Object;)Lorg/librera/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public put(II)Lorg/librera/JSONArray;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 1053
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/librera/JSONArray;->put(ILjava/lang/Object;)Lorg/librera/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public put(IJ)Lorg/librera/JSONArray;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 1070
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/librera/JSONArray;->put(ILjava/lang/Object;)Lorg/librera/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public put(ILjava/lang/Object;)Lorg/librera/JSONArray;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    if-ltz p1, :cond_3

    .line 1113
    invoke-virtual {p0}, Lorg/librera/JSONArray;->length()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 1114
    invoke-static {p2}, Lorg/librera/LinkedJSONObject;->testValidity(Ljava/lang/Object;)V

    .line 1115
    iget-object v0, p0, Lorg/librera/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1, p2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    return-object p0

    .line 1118
    :cond_0
    invoke-virtual {p0}, Lorg/librera/JSONArray;->length()I

    move-result v0

    if-ne p1, v0, :cond_1

    .line 1120
    invoke-virtual {p0, p2}, Lorg/librera/JSONArray;->put(Ljava/lang/Object;)Lorg/librera/JSONArray;

    move-result-object p1

    return-object p1

    .line 1124
    :cond_1
    iget-object v0, p0, Lorg/librera/JSONArray;->myArrayList:Ljava/util/ArrayList;

    add-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->ensureCapacity(I)V

    .line 1125
    :goto_0
    invoke-virtual {p0}, Lorg/librera/JSONArray;->length()I

    move-result v0

    if-eq p1, v0, :cond_2

    .line 1127
    iget-object v0, p0, Lorg/librera/JSONArray;->myArrayList:Ljava/util/ArrayList;

    sget-object v1, Lorg/librera/LinkedJSONObject;->NULL:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1129
    :cond_2
    invoke-virtual {p0, p2}, Lorg/librera/JSONArray;->put(Ljava/lang/Object;)Lorg/librera/JSONArray;

    move-result-object p1

    return-object p1

    .line 1111
    :cond_3
    new-instance p2, Lorg/librera/JSONException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "JSONArray["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "] not found."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/librera/JSONException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public put(ILjava/util/Collection;)Lorg/librera/JSONArray;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Collection<",
            "*>;)",
            "Lorg/librera/JSONArray;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 1002
    new-instance v0, Lorg/librera/JSONArray;

    invoke-direct {v0, p2}, Lorg/librera/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p0, p1, v0}, Lorg/librera/JSONArray;->put(ILjava/lang/Object;)Lorg/librera/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public put(ILjava/util/Map;)Lorg/librera/JSONArray;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Map<",
            "**>;)",
            "Lorg/librera/JSONArray;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 1089
    new-instance v0, Lorg/librera/LinkedJSONObject;

    invoke-direct {v0, p2}, Lorg/librera/LinkedJSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {p0, p1, v0}, Lorg/librera/JSONArray;->put(ILjava/lang/Object;)Lorg/librera/JSONArray;

    return-object p0
.end method

.method public put(IZ)Lorg/librera/JSONArray;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 986
    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_0

    :cond_0
    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_0
    invoke-virtual {p0, p1, p2}, Lorg/librera/JSONArray;->put(ILjava/lang/Object;)Lorg/librera/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public put(J)Lorg/librera/JSONArray;
    .locals 0

    .line 936
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/librera/JSONArray;->put(Ljava/lang/Object;)Lorg/librera/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public put(Ljava/lang/Object;)Lorg/librera/JSONArray;
    .locals 1

    .line 967
    invoke-static {p1}, Lorg/librera/LinkedJSONObject;->testValidity(Ljava/lang/Object;)V

    .line 968
    iget-object v0, p0, Lorg/librera/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public put(Ljava/util/Collection;)Lorg/librera/JSONArray;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)",
            "Lorg/librera/JSONArray;"
        }
    .end annotation

    .line 888
    new-instance v0, Lorg/librera/JSONArray;

    invoke-direct {v0, p1}, Lorg/librera/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p0, v0}, Lorg/librera/JSONArray;->put(Ljava/lang/Object;)Lorg/librera/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public put(Ljava/util/Map;)Lorg/librera/JSONArray;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "**>;)",
            "Lorg/librera/JSONArray;"
        }
    .end annotation

    .line 952
    new-instance v0, Lorg/librera/LinkedJSONObject;

    invoke-direct {v0, p1}, Lorg/librera/LinkedJSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {p0, v0}, Lorg/librera/JSONArray;->put(Ljava/lang/Object;)Lorg/librera/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public put(Z)Lorg/librera/JSONArray;
    .locals 0

    if-eqz p1, :cond_0

    .line 874
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_0

    :cond_0
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :goto_0
    invoke-virtual {p0, p1}, Lorg/librera/JSONArray;->put(Ljava/lang/Object;)Lorg/librera/JSONArray;

    move-result-object p1

    return-object p1
.end method

.method public query(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 1152
    new-instance v0, Lorg/librera/JSONPointer;

    invoke-direct {v0, p1}, Lorg/librera/JSONPointer;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lorg/librera/JSONArray;->query(Lorg/librera/JSONPointer;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public query(Lorg/librera/JSONPointer;)Ljava/lang/Object;
    .locals 0

    .line 1175
    invoke-virtual {p1, p0}, Lorg/librera/JSONPointer;->queryFrom(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public remove(I)Ljava/lang/Object;
    .locals 1

    if-ltz p1, :cond_0

    .line 1215
    invoke-virtual {p0}, Lorg/librera/JSONArray;->length()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 1216
    iget-object v0, p0, Lorg/librera/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public similar(Ljava/lang/Object;)Z
    .locals 6

    .line 1228
    instance-of v0, p1, Lorg/librera/JSONArray;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1231
    :cond_0
    invoke-virtual {p0}, Lorg/librera/JSONArray;->length()I

    move-result v0

    .line 1232
    check-cast p1, Lorg/librera/JSONArray;

    invoke-virtual {p1}, Lorg/librera/JSONArray;->length()I

    move-result v2

    if-eq v0, v2, :cond_1

    return v1

    :cond_1
    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_7

    .line 1236
    iget-object v3, p0, Lorg/librera/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 1237
    iget-object v4, p1, Lorg/librera/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    if-ne v3, v4, :cond_2

    goto :goto_1

    :cond_2
    if-nez v3, :cond_3

    return v1

    .line 1244
    :cond_3
    instance-of v5, v3, Lorg/librera/LinkedJSONObject;

    if-eqz v5, :cond_4

    .line 1245
    check-cast v3, Lorg/librera/LinkedJSONObject;

    invoke-virtual {v3, v4}, Lorg/librera/LinkedJSONObject;->similar(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    return v1

    .line 1248
    :cond_4
    instance-of v5, v3, Lorg/librera/JSONArray;

    if-eqz v5, :cond_5

    .line 1249
    check-cast v3, Lorg/librera/JSONArray;

    invoke-virtual {v3, v4}, Lorg/librera/JSONArray;->similar(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    return v1

    .line 1252
    :cond_5
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    return v1

    :cond_6
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_7
    const/4 p1, 0x1

    return p1
.end method

.method public toJSONObject(Lorg/librera/JSONArray;)Lorg/librera/LinkedJSONObject;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 1272
    invoke-virtual {p1}, Lorg/librera/JSONArray;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lorg/librera/JSONArray;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1275
    :cond_0
    new-instance v0, Lorg/librera/LinkedJSONObject;

    invoke-virtual {p1}, Lorg/librera/JSONArray;->length()I

    move-result v1

    invoke-direct {v0, v1}, Lorg/librera/LinkedJSONObject;-><init>(I)V

    const/4 v1, 0x0

    .line 1276
    :goto_0
    invoke-virtual {p1}, Lorg/librera/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1277
    invoke-virtual {p1, v1}, Lorg/librera/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1}, Lorg/librera/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0

    :cond_2
    :goto_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public toList()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 1434
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lorg/librera/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 1435
    iget-object v1, p0, Lorg/librera/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 1436
    sget-object v3, Lorg/librera/LinkedJSONObject;->NULL:Ljava/lang/Object;

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    .line 1438
    :cond_0
    instance-of v3, v2, Lorg/librera/JSONArray;

    if-eqz v3, :cond_1

    .line 1439
    check-cast v2, Lorg/librera/JSONArray;

    invoke-virtual {v2}, Lorg/librera/JSONArray;->toList()Ljava/util/List;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1440
    :cond_1
    instance-of v3, v2, Lorg/librera/LinkedJSONObject;

    if-eqz v3, :cond_2

    .line 1441
    check-cast v2, Lorg/librera/LinkedJSONObject;

    invoke-virtual {v2}, Lorg/librera/LinkedJSONObject;->toMap()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1443
    :cond_2
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    :goto_1
    const/4 v2, 0x0

    .line 1437
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 1297
    :try_start_0
    invoke-virtual {p0, v0}, Lorg/librera/JSONArray;->toString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public toString(I)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 1331
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 1332
    invoke-virtual {v0}, Ljava/io/StringWriter;->getBuffer()Ljava/lang/StringBuffer;

    move-result-object v1

    monitor-enter v1

    const/4 v2, 0x0

    .line 1333
    :try_start_0
    invoke-virtual {p0, v0, p1, v2}, Lorg/librera/JSONArray;->write(Ljava/io/Writer;II)Ljava/io/Writer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    monitor-exit v1

    return-object p1

    :catchall_0
    move-exception p1

    .line 1334
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public write(Ljava/io/Writer;)Ljava/io/Writer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1348
    invoke-virtual {p0, p1, v0, v0}, Lorg/librera/JSONArray;->write(Ljava/io/Writer;II)Ljava/io/Writer;

    move-result-object p1

    return-object p1
.end method

.method public write(Ljava/io/Writer;II)Ljava/io/Writer;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 1383
    :try_start_0
    invoke-virtual {p0}, Lorg/librera/JSONArray;->length()I

    move-result v0

    const/16 v1, 0x5b

    .line 1384
    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    .line 1388
    :try_start_1
    iget-object v0, p0, Lorg/librera/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0, p2, p3}, Lorg/librera/LinkedJSONObject;->writeValue(Ljava/io/Writer;Ljava/lang/Object;II)Ljava/io/Writer;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_1

    :catch_0
    move-exception p1

    .line 1391
    :try_start_2
    new-instance p2, Lorg/librera/JSONException;

    const-string p3, "Unable to write JSONArray value at index: 0"

    invoke-direct {p2, p3, p1}, Lorg/librera/JSONException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :cond_0
    if-eqz v0, :cond_5

    add-int v3, p3, p2

    move v4, v2

    :goto_0
    const/16 v5, 0xa

    if-ge v2, v0, :cond_3

    if-eqz v4, :cond_1

    const/16 v4, 0x2c

    .line 1398
    invoke-virtual {p1, v4}, Ljava/io/Writer;->write(I)V

    :cond_1
    if-lez p2, :cond_2

    .line 1401
    invoke-virtual {p1, v5}, Ljava/io/Writer;->write(I)V

    .line 1403
    :cond_2
    invoke-static {p1, v3}, Lorg/librera/LinkedJSONObject;->indent(Ljava/io/Writer;I)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    .line 1405
    :try_start_3
    iget-object v4, p0, Lorg/librera/JSONArray;->myArrayList:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {p1, v4, p2, v3}, Lorg/librera/LinkedJSONObject;->writeValue(Ljava/io/Writer;Ljava/lang/Object;II)Ljava/io/Writer;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    add-int/lit8 v2, v2, 0x1

    move v4, v1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 1408
    :try_start_4
    new-instance p2, Lorg/librera/JSONException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Unable to write JSONArray value at index: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Lorg/librera/JSONException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :cond_3
    if-lez p2, :cond_4

    .line 1413
    invoke-virtual {p1, v5}, Ljava/io/Writer;->write(I)V

    .line 1415
    :cond_4
    invoke-static {p1, p3}, Lorg/librera/LinkedJSONObject;->indent(Ljava/io/Writer;I)V

    :cond_5
    :goto_1
    const/16 p2, 0x5d

    .line 1417
    invoke-virtual {p1, p2}, Ljava/io/Writer;->write(I)V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    return-object p1

    :catch_2
    move-exception p1

    .line 1420
    new-instance p2, Lorg/librera/JSONException;

    invoke-direct {p2, p1}, Lorg/librera/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method
