.class public Lorg/librera/CDL;
.super Ljava/lang/Object;
.source "CDL.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getValue(Lorg/librera/JSONTokener;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 60
    :cond_0
    invoke-virtual {p0}, Lorg/librera/JSONTokener;->next()C

    move-result v0

    const/16 v1, 0x20

    if-eq v0, v1, :cond_0

    const/16 v1, 0x9

    if-eq v0, v1, :cond_0

    if-eqz v0, :cond_6

    const/16 v1, 0x22

    if-eq v0, v1, :cond_2

    const/16 v2, 0x27

    if-eq v0, v2, :cond_2

    const/16 v1, 0x2c

    if-eq v0, v1, :cond_1

    .line 92
    invoke-virtual {p0}, Lorg/librera/JSONTokener;->back()V

    .line 93
    invoke-virtual {p0, v1}, Lorg/librera/JSONTokener;->nextTo(C)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 89
    :cond_1
    invoke-virtual {p0}, Lorg/librera/JSONTokener;->back()V

    .line 90
    const-string p0, ""

    return-object p0

    .line 68
    :cond_2
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    .line 70
    :goto_0
    invoke-virtual {p0}, Lorg/librera/JSONTokener;->next()C

    move-result v3

    if-ne v3, v0, :cond_4

    .line 73
    invoke-virtual {p0}, Lorg/librera/JSONTokener;->next()C

    move-result v4

    if-eq v4, v1, :cond_4

    if-lez v4, :cond_3

    .line 77
    invoke-virtual {p0}, Lorg/librera/JSONTokener;->back()V

    .line 87
    :cond_3
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4
    if-eqz v3, :cond_5

    const/16 v4, 0xa

    if-eq v3, v4, :cond_5

    const/16 v4, 0xd

    if-eq v3, v4, :cond_5

    .line 85
    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 83
    :cond_5
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Missing close quote \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/librera/JSONTokener;->syntaxError(Ljava/lang/String;)Lorg/librera/JSONException;

    move-result-object p0

    throw p0

    :cond_6
    const/4 p0, 0x0

    return-object p0
.end method

.method public static rowToJSONArray(Lorg/librera/JSONTokener;)Lorg/librera/JSONArray;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 104
    new-instance v0, Lorg/librera/JSONArray;

    invoke-direct {v0}, Lorg/librera/JSONArray;-><init>()V

    .line 106
    :goto_0
    invoke-static {p0}, Lorg/librera/CDL;->getValue(Lorg/librera/JSONTokener;)Ljava/lang/String;

    move-result-object v1

    .line 107
    invoke-virtual {p0}, Lorg/librera/JSONTokener;->next()C

    move-result v2

    if-eqz v1, :cond_5

    .line 109
    invoke-virtual {v0}, Lorg/librera/JSONArray;->length()I

    move-result v3

    const/16 v4, 0x2c

    if-nez v3, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_0

    if-eq v2, v4, :cond_0

    goto :goto_3

    .line 112
    :cond_0
    invoke-virtual {v0, v1}, Lorg/librera/JSONArray;->put(Ljava/lang/Object;)Lorg/librera/JSONArray;

    :goto_1
    if-ne v2, v4, :cond_1

    goto :goto_0

    :cond_1
    const/16 v1, 0x20

    if-eq v2, v1, :cond_4

    const/16 v1, 0xa

    if-eq v2, v1, :cond_3

    const/16 v1, 0xd

    if-eq v2, v1, :cond_3

    if-nez v2, :cond_2

    goto :goto_2

    .line 121
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Bad character \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\' ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/librera/JSONTokener;->syntaxError(Ljava/lang/String;)Lorg/librera/JSONException;

    move-result-object p0

    throw p0

    :cond_3
    :goto_2
    return-object v0

    .line 124
    :cond_4
    invoke-virtual {p0}, Lorg/librera/JSONTokener;->next()C

    move-result v2

    goto :goto_1

    :cond_5
    :goto_3
    const/4 p0, 0x0

    return-object p0
.end method

.method public static rowToJSONObject(Lorg/librera/JSONArray;Lorg/librera/JSONTokener;)Lorg/librera/LinkedJSONObject;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 141
    invoke-static {p1}, Lorg/librera/CDL;->rowToJSONArray(Lorg/librera/JSONTokener;)Lorg/librera/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 142
    invoke-virtual {p1, p0}, Lorg/librera/JSONArray;->toJSONObject(Lorg/librera/JSONArray;)Lorg/librera/LinkedJSONObject;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static rowToString(Lorg/librera/JSONArray;)Ljava/lang/String;
    .locals 9

    .line 153
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 154
    :goto_0
    invoke-virtual {p0}, Lorg/librera/JSONArray;->length()I

    move-result v3

    const/16 v4, 0xa

    if-ge v2, v3, :cond_6

    const/16 v3, 0x2c

    if-lez v2, :cond_0

    .line 156
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 158
    :cond_0
    invoke-virtual {p0, v2}, Lorg/librera/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_5

    .line 160
    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    .line 161
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_4

    invoke-virtual {v5, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    const/16 v6, 0x22

    if-gez v3, :cond_1

    .line 162
    invoke-virtual {v5, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-gez v3, :cond_1

    const/16 v3, 0xd

    invoke-virtual {v5, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-gez v3, :cond_1

    .line 163
    invoke-virtual {v5, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-gez v3, :cond_1

    invoke-virtual {v5, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-ne v3, v6, :cond_4

    .line 164
    :cond_1
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 165
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v3

    move v4, v1

    :goto_1
    if-ge v4, v3, :cond_3

    .line 167
    invoke-virtual {v5, v4}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0x20

    if-lt v7, v8, :cond_2

    if-eq v7, v6, :cond_2

    .line 169
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 172
    :cond_3
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 174
    :cond_4
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 178
    :cond_6
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 179
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toJSONArray(Ljava/lang/String;)Lorg/librera/JSONArray;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 190
    new-instance v0, Lorg/librera/JSONTokener;

    invoke-direct {v0, p0}, Lorg/librera/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lorg/librera/CDL;->toJSONArray(Lorg/librera/JSONTokener;)Lorg/librera/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public static toJSONArray(Lorg/librera/JSONArray;Ljava/lang/String;)Lorg/librera/JSONArray;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 214
    new-instance v0, Lorg/librera/JSONTokener;

    invoke-direct {v0, p1}, Lorg/librera/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v0}, Lorg/librera/CDL;->toJSONArray(Lorg/librera/JSONArray;Lorg/librera/JSONTokener;)Lorg/librera/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public static toJSONArray(Lorg/librera/JSONArray;Lorg/librera/JSONTokener;)Lorg/librera/JSONArray;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    .line 227
    invoke-virtual {p0}, Lorg/librera/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 230
    :cond_0
    new-instance v1, Lorg/librera/JSONArray;

    invoke-direct {v1}, Lorg/librera/JSONArray;-><init>()V

    .line 232
    :goto_0
    invoke-static {p0, p1}, Lorg/librera/CDL;->rowToJSONObject(Lorg/librera/JSONArray;Lorg/librera/JSONTokener;)Lorg/librera/LinkedJSONObject;

    move-result-object v2

    if-nez v2, :cond_2

    .line 238
    invoke-virtual {v1}, Lorg/librera/JSONArray;->length()I

    move-result p0

    if-nez p0, :cond_1

    return-object v0

    :cond_1
    return-object v1

    .line 236
    :cond_2
    invoke-virtual {v1, v2}, Lorg/librera/JSONArray;->put(Ljava/lang/Object;)Lorg/librera/JSONArray;

    goto :goto_0

    :cond_3
    :goto_1
    return-object v0
.end method

.method public static toJSONArray(Lorg/librera/JSONTokener;)Lorg/librera/JSONArray;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    .line 201
    invoke-static {p0}, Lorg/librera/CDL;->rowToJSONArray(Lorg/librera/JSONTokener;)Lorg/librera/JSONArray;

    move-result-object v0

    invoke-static {v0, p0}, Lorg/librera/CDL;->toJSONArray(Lorg/librera/JSONArray;Lorg/librera/JSONTokener;)Lorg/librera/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public static toString(Lorg/librera/JSONArray;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 254
    invoke-virtual {p0, v0}, Lorg/librera/JSONArray;->optJSONObject(I)Lorg/librera/LinkedJSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 256
    invoke-virtual {v0}, Lorg/librera/LinkedJSONObject;->names()Lorg/librera/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 258
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Lorg/librera/CDL;->rowToString(Lorg/librera/JSONArray;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0, p0}, Lorg/librera/CDL;->toString(Lorg/librera/JSONArray;Lorg/librera/JSONArray;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static toString(Lorg/librera/JSONArray;Lorg/librera/JSONArray;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/librera/JSONException;
        }
    .end annotation

    if-eqz p0, :cond_3

    .line 275
    invoke-virtual {p0}, Lorg/librera/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 278
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v1, 0x0

    .line 279
    :goto_0
    invoke-virtual {p1}, Lorg/librera/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 280
    invoke-virtual {p1, v1}, Lorg/librera/JSONArray;->optJSONObject(I)Lorg/librera/LinkedJSONObject;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 282
    invoke-virtual {v2, p0}, Lorg/librera/LinkedJSONObject;->toJSONArray(Lorg/librera/JSONArray;)Lorg/librera/JSONArray;

    move-result-object v2

    invoke-static {v2}, Lorg/librera/CDL;->rowToString(Lorg/librera/JSONArray;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 285
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    :goto_1
    const/4 p0, 0x0

    return-object p0
.end method
