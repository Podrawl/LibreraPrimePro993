.class public Lorg/librera/JSONWriter;
.super Ljava/lang/Object;
.source "JSONWriter.java"


# static fields
.field private static final maxdepth:I = 0xc8


# instance fields
.field private comma:Z

.field protected mode:C

.field private final stack:[Lorg/librera/LinkedJSONObject;

.field private top:I

.field protected writer:Ljava/lang/Appendable;


# direct methods
.method public constructor <init>(Ljava/lang/Appendable;)V
    .locals 2

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 98
    iput-boolean v0, p0, Lorg/librera/JSONWriter;->comma:Z

    const/16 v1, 0x69

    .line 99
    iput-char v1, p0, Lorg/librera/JSONWriter;->mode:C

    const/16 v1, 0xc8

    .line 100
    new-array v1, v1, [Lorg/librera/LinkedJSONObject;

    iput-object v1, p0, Lorg/librera/JSONWriter;->stack:[Lorg/librera/LinkedJSONObject;

    .line 101
    iput v0, p0, Lorg/librera/JSONWriter;->top:I

    .line 102
    iput-object p1, p0, Lorg/librera/JSONWriter;->writer:Ljava/lang/Appendable;

    return-void
.end method

.method private append(Ljava/lang/String;)Lorg/librera/JSONWriter;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    if-eqz p1, :cond_4

    .line 115
    iget-char v0, p0, Lorg/librera/JSONWriter;->mode:C

    const/16 v1, 0x61

    const/16 v2, 0x6f

    if-eq v0, v2, :cond_1

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 133
    :cond_0
    new-instance p1, Lorg/librera/JSONException;

    const-string v0, "Value out of sequence."

    invoke-direct {p1, v0}, Lorg/librera/JSONException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 117
    :cond_1
    :goto_0
    :try_start_0
    iget-boolean v3, p0, Lorg/librera/JSONWriter;->comma:Z

    if-eqz v3, :cond_2

    if-ne v0, v1, :cond_2

    .line 118
    iget-object v0, p0, Lorg/librera/JSONWriter;->writer:Ljava/lang/Appendable;

    const/16 v1, 0x2c

    invoke-interface {v0, v1}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    .line 120
    :cond_2
    iget-object v0, p0, Lorg/librera/JSONWriter;->writer:Ljava/lang/Appendable;

    invoke-interface {v0, p1}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 127
    iget-char p1, p0, Lorg/librera/JSONWriter;->mode:C

    if-ne p1, v2, :cond_3

    const/16 p1, 0x6b

    .line 128
    iput-char p1, p0, Lorg/librera/JSONWriter;->mode:C

    :cond_3
    const/4 p1, 0x1

    .line 130
    iput-boolean p1, p0, Lorg/librera/JSONWriter;->comma:Z

    return-object p0

    :catch_0
    move-exception p1

    .line 125
    new-instance v0, Lorg/librera/JSONException;

    invoke-direct {v0, p1}, Lorg/librera/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 113
    :cond_4
    new-instance p1, Lorg/librera/JSONException;

    const-string v0, "Null pointer"

    invoke-direct {p1, v0}, Lorg/librera/JSONException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private end(CC)Lorg/librera/JSONWriter;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 163
    iget-char v0, p0, Lorg/librera/JSONWriter;->mode:C

    if-eq v0, p1, :cond_1

    .line 164
    new-instance p2, Lorg/librera/JSONException;

    const/16 v0, 0x61

    if-ne p1, v0, :cond_0

    .line 165
    const-string p1, "Misplaced endArray."

    goto :goto_0

    .line 166
    :cond_0
    const-string p1, "Misplaced endObject."

    :goto_0
    invoke-direct {p2, p1}, Lorg/librera/JSONException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 168
    :cond_1
    invoke-direct {p0, p1}, Lorg/librera/JSONWriter;->pop(C)V

    .line 170
    :try_start_0
    iget-object p1, p0, Lorg/librera/JSONWriter;->writer:Ljava/lang/Appendable;

    invoke-interface {p1, p2}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    .line 177
    iput-boolean p1, p0, Lorg/librera/JSONWriter;->comma:Z

    return-object p0

    :catch_0
    move-exception p1

    .line 175
    new-instance p2, Lorg/librera/JSONException;

    invoke-direct {p2, p1}, Lorg/librera/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method private pop(C)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 270
    iget v0, p0, Lorg/librera/JSONWriter;->top:I

    const-string v1, "Nesting error."

    if-lez v0, :cond_4

    .line 273
    iget-object v2, p0, Lorg/librera/JSONWriter;->stack:[Lorg/librera/LinkedJSONObject;

    add-int/lit8 v3, v0, -0x1

    aget-object v3, v2, v3

    const/16 v4, 0x61

    const/16 v5, 0x6b

    if-nez v3, :cond_0

    move v3, v4

    goto :goto_0

    :cond_0
    move v3, v5

    :goto_0
    if-ne v3, p1, :cond_3

    add-int/lit8 p1, v0, -0x1

    .line 277
    iput p1, p0, Lorg/librera/JSONWriter;->top:I

    if-nez p1, :cond_1

    const/16 v4, 0x64

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, -0x2

    .line 280
    aget-object p1, v2, v0

    if-nez p1, :cond_2

    goto :goto_1

    :cond_2
    move v4, v5

    .line 282
    :goto_1
    iput-char v4, p0, Lorg/librera/JSONWriter;->mode:C

    return-void

    .line 275
    :cond_3
    new-instance p1, Lorg/librera/JSONException;

    invoke-direct {p1, v1}, Lorg/librera/JSONException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 271
    :cond_4
    new-instance p1, Lorg/librera/JSONException;

    invoke-direct {p1, v1}, Lorg/librera/JSONException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private push(Lorg/librera/LinkedJSONObject;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 291
    iget v0, p0, Lorg/librera/JSONWriter;->top:I

    const/16 v1, 0xc8

    if-ge v0, v1, :cond_1

    .line 294
    iget-object v1, p0, Lorg/librera/JSONWriter;->stack:[Lorg/librera/LinkedJSONObject;

    aput-object p1, v1, v0

    if-nez p1, :cond_0

    const/16 p1, 0x61

    goto :goto_0

    :cond_0
    const/16 p1, 0x6b

    .line 295
    :goto_0
    iput-char p1, p0, Lorg/librera/JSONWriter;->mode:C

    add-int/lit8 v0, v0, 0x1

    .line 296
    iput v0, p0, Lorg/librera/JSONWriter;->top:I

    return-void

    .line 292
    :cond_1
    new-instance p1, Lorg/librera/JSONException;

    const-string v0, "Nesting too deep."

    invoke-direct {p1, v0}, Lorg/librera/JSONException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static valueToString(Ljava/lang/Object;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    if-eqz p0, :cond_b

    const/4 v0, 0x0

    .line 324
    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 327
    :cond_0
    instance-of v0, p0, Lorg/librera/JSONString;

    if-eqz v0, :cond_2

    .line 330
    :try_start_0
    check-cast p0, Lorg/librera/JSONString;

    invoke-interface {p0}, Lorg/librera/JSONString;->toJSONString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_1

    return-object p0

    .line 337
    :cond_1
    new-instance v0, Lorg/librera/JSONException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Bad value from toJSONString: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/librera/JSONException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_0
    move-exception p0

    .line 332
    new-instance v0, Lorg/librera/JSONException;

    invoke-direct {v0, p0}, Lorg/librera/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 339
    :cond_2
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_4

    .line 341
    check-cast p0, Ljava/lang/Number;

    invoke-static {p0}, Lorg/librera/LinkedJSONObject;->numberToString(Ljava/lang/Number;)Ljava/lang/String;

    move-result-object p0

    .line 342
    sget-object v0, Lorg/librera/LinkedJSONObject;->NUMBER_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_3

    return-object p0

    .line 348
    :cond_3
    invoke-static {p0}, Lorg/librera/LinkedJSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 350
    :cond_4
    instance-of v0, p0, Ljava/lang/Boolean;

    if-nez v0, :cond_a

    instance-of v0, p0, Lorg/librera/LinkedJSONObject;

    if-nez v0, :cond_a

    instance-of v0, p0, Lorg/librera/JSONArray;

    if-eqz v0, :cond_5

    goto :goto_0

    .line 354
    :cond_5
    instance-of v0, p0, Ljava/util/Map;

    if-eqz v0, :cond_6

    .line 355
    check-cast p0, Ljava/util/Map;

    .line 356
    new-instance v0, Lorg/librera/LinkedJSONObject;

    invoke-direct {v0, p0}, Lorg/librera/LinkedJSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v0}, Lorg/librera/LinkedJSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 358
    :cond_6
    instance-of v0, p0, Ljava/util/Collection;

    if-eqz v0, :cond_7

    .line 359
    check-cast p0, Ljava/util/Collection;

    .line 360
    new-instance v0, Lorg/librera/JSONArray;

    invoke-direct {v0, p0}, Lorg/librera/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Lorg/librera/JSONArray;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 362
    :cond_7
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 363
    new-instance v0, Lorg/librera/JSONArray;

    invoke-direct {v0, p0}, Lorg/librera/JSONArray;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lorg/librera/JSONArray;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 365
    :cond_8
    instance-of v0, p0, Ljava/lang/Enum;

    if-eqz v0, :cond_9

    .line 366
    check-cast p0, Ljava/lang/Enum;

    invoke-virtual {p0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/librera/LinkedJSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 368
    :cond_9
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/librera/LinkedJSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 352
    :cond_a
    :goto_0
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 325
    :cond_b
    :goto_1
    const-string p0, "null"

    return-object p0
.end method


# virtual methods
.method public array()Lorg/librera/JSONWriter;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 146
    iget-char v0, p0, Lorg/librera/JSONWriter;->mode:C

    const/16 v1, 0x69

    if-eq v0, v1, :cond_1

    const/16 v1, 0x6f

    if-eq v0, v1, :cond_1

    const/16 v1, 0x61

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 152
    :cond_0
    new-instance v0, Lorg/librera/JSONException;

    const-string v1, "Misplaced array."

    invoke-direct {v0, v1}, Lorg/librera/JSONException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    .line 147
    invoke-direct {p0, v0}, Lorg/librera/JSONWriter;->push(Lorg/librera/LinkedJSONObject;)V

    .line 148
    const-string v0, "["

    invoke-direct {p0, v0}, Lorg/librera/JSONWriter;->append(Ljava/lang/String;)Lorg/librera/JSONWriter;

    const/4 v0, 0x0

    .line 149
    iput-boolean v0, p0, Lorg/librera/JSONWriter;->comma:Z

    return-object p0
.end method

.method public endArray()Lorg/librera/JSONWriter;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    const/16 v0, 0x61

    const/16 v1, 0x5d

    .line 188
    invoke-direct {p0, v0, v1}, Lorg/librera/JSONWriter;->end(CC)Lorg/librera/JSONWriter;

    move-result-object v0

    return-object v0
.end method

.method public endObject()Lorg/librera/JSONWriter;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    const/16 v0, 0x6b

    const/16 v1, 0x7d

    .line 198
    invoke-direct {p0, v0, v1}, Lorg/librera/JSONWriter;->end(CC)Lorg/librera/JSONWriter;

    move-result-object v0

    return-object v0
.end method

.method public key(Ljava/lang/String;)Lorg/librera/JSONWriter;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    const-string v0, "Duplicate key \""

    if-eqz p1, :cond_3

    .line 213
    iget-char v1, p0, Lorg/librera/JSONWriter;->mode:C

    const/16 v2, 0x6b

    if-ne v1, v2, :cond_2

    .line 215
    :try_start_0
    iget-object v1, p0, Lorg/librera/JSONWriter;->stack:[Lorg/librera/LinkedJSONObject;

    iget v2, p0, Lorg/librera/JSONWriter;->top:I

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    aget-object v1, v1, v2

    .line 217
    invoke-virtual {v1, p1}, Lorg/librera/LinkedJSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 220
    invoke-virtual {v1, p1, v3}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Z)Lorg/librera/LinkedJSONObject;

    .line 221
    iget-boolean v0, p0, Lorg/librera/JSONWriter;->comma:Z

    if-eqz v0, :cond_0

    .line 222
    iget-object v0, p0, Lorg/librera/JSONWriter;->writer:Ljava/lang/Appendable;

    const/16 v1, 0x2c

    invoke-interface {v0, v1}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    .line 224
    :cond_0
    iget-object v0, p0, Lorg/librera/JSONWriter;->writer:Ljava/lang/Appendable;

    invoke-static {p1}, Lorg/librera/LinkedJSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    .line 225
    iget-object p1, p0, Lorg/librera/JSONWriter;->writer:Ljava/lang/Appendable;

    const/16 v0, 0x3a

    invoke-interface {p1, v0}, Ljava/lang/Appendable;->append(C)Ljava/lang/Appendable;

    const/4 p1, 0x0

    .line 226
    iput-boolean p1, p0, Lorg/librera/JSONWriter;->comma:Z

    const/16 p1, 0x6f

    .line 227
    iput-char p1, p0, Lorg/librera/JSONWriter;->mode:C

    return-object p0

    .line 218
    :cond_1
    new-instance v1, Lorg/librera/JSONException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lorg/librera/JSONException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    .line 233
    new-instance v0, Lorg/librera/JSONException;

    invoke-direct {v0, p1}, Lorg/librera/JSONException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 236
    :cond_2
    new-instance p1, Lorg/librera/JSONException;

    const-string v0, "Misplaced key."

    invoke-direct {p1, v0}, Lorg/librera/JSONException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 211
    :cond_3
    new-instance p1, Lorg/librera/JSONException;

    const-string v0, "Null key."

    invoke-direct {p1, v0}, Lorg/librera/JSONException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public object()Lorg/librera/JSONWriter;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 250
    iget-char v0, p0, Lorg/librera/JSONWriter;->mode:C

    const/16 v1, 0x69

    const/16 v2, 0x6f

    if-ne v0, v1, :cond_0

    .line 251
    iput-char v2, p0, Lorg/librera/JSONWriter;->mode:C

    .line 253
    :cond_0
    iget-char v0, p0, Lorg/librera/JSONWriter;->mode:C

    if-eq v0, v2, :cond_2

    const/16 v1, 0x61

    if-ne v0, v1, :cond_1

    goto :goto_0

    .line 259
    :cond_1
    new-instance v0, Lorg/librera/JSONException;

    const-string v1, "Misplaced object."

    invoke-direct {v0, v1}, Lorg/librera/JSONException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 254
    :cond_2
    :goto_0
    const-string v0, "{"

    invoke-direct {p0, v0}, Lorg/librera/JSONWriter;->append(Ljava/lang/String;)Lorg/librera/JSONWriter;

    .line 255
    new-instance v0, Lorg/librera/LinkedJSONObject;

    invoke-direct {v0}, Lorg/librera/LinkedJSONObject;-><init>()V

    invoke-direct {p0, v0}, Lorg/librera/JSONWriter;->push(Lorg/librera/LinkedJSONObject;)V

    const/4 v0, 0x0

    .line 256
    iput-boolean v0, p0, Lorg/librera/JSONWriter;->comma:Z

    return-object p0
.end method

.method public value(D)Lorg/librera/JSONWriter;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 389
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/librera/JSONWriter;->value(Ljava/lang/Object;)Lorg/librera/JSONWriter;

    move-result-object p1

    return-object p1
.end method

.method public value(J)Lorg/librera/JSONWriter;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 399
    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/librera/JSONWriter;->append(Ljava/lang/String;)Lorg/librera/JSONWriter;

    move-result-object p1

    return-object p1
.end method

.method public value(Ljava/lang/Object;)Lorg/librera/JSONWriter;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 411
    invoke-static {p1}, Lorg/librera/JSONWriter;->valueToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/librera/JSONWriter;->append(Ljava/lang/String;)Lorg/librera/JSONWriter;

    move-result-object p1

    return-object p1
.end method

.method public value(Z)Lorg/librera/JSONWriter;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 379
    const-string p1, "true"

    goto :goto_0

    :cond_0
    const-string p1, "false"

    :goto_0
    invoke-direct {p0, p1}, Lorg/librera/JSONWriter;->append(Ljava/lang/String;)Lorg/librera/JSONWriter;

    move-result-object p1

    return-object p1
.end method
