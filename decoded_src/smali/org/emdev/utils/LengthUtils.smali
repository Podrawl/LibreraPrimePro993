.class public final Lorg/emdev/utils/LengthUtils;
.super Ljava/lang/Object;
.source "LengthUtils.java"


# static fields
.field private static final SAFE_STRING:Ljava/lang/String; = ""


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static hashCode(Ljava/lang/Object;)I
    .locals 0

    if-eqz p0, :cond_0

    .line 539
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static varargs isAllEmpty([Ljava/lang/String;)Z
    .locals 4

    .line 54
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p0, v2

    .line 55
    invoke-static {v3}, Lorg/emdev/utils/LengthUtils;->length(Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_0

    return v1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public static varargs isAllNotEmpty([Ljava/lang/String;)Z
    .locals 4

    .line 70
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p0, v2

    .line 71
    invoke-static {v3}, Lorg/emdev/utils/LengthUtils;->length(Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_0

    return v1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public static varargs isAnyEmpty([Ljava/lang/String;)Z
    .locals 4

    .line 38
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p0, v2

    .line 39
    invoke-static {v3}, Lorg/emdev/utils/LengthUtils;->length(Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public static isEmpty(Ljava/lang/String;)Z
    .locals 0

    .line 27
    invoke-static {p0}, Lorg/emdev/utils/LengthUtils;->length(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isEmpty(Ljava/util/Collection;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    if-eqz p0, :cond_1

    .line 207
    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static isEmpty(Ljava/util/Map;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "**>;)Z"
        }
    .end annotation

    if-eqz p0, :cond_1

    .line 218
    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static isEmpty(Lorg/librera/JSONArray;)Z
    .locals 0

    .line 108
    invoke-static {p0}, Lorg/emdev/utils/LengthUtils;->length(Lorg/librera/JSONArray;)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isEmpty([B)Z
    .locals 0

    .line 141
    invoke-static {p0}, Lorg/emdev/utils/LengthUtils;->length([B)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isEmpty([D)Z
    .locals 0

    .line 196
    invoke-static {p0}, Lorg/emdev/utils/LengthUtils;->length([D)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isEmpty([F)Z
    .locals 0

    .line 185
    invoke-static {p0}, Lorg/emdev/utils/LengthUtils;->length([F)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isEmpty([I)Z
    .locals 0

    .line 163
    invoke-static {p0}, Lorg/emdev/utils/LengthUtils;->length([I)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isEmpty([J)Z
    .locals 0

    .line 174
    invoke-static {p0}, Lorg/emdev/utils/LengthUtils;->length([J)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isEmpty([Ljava/lang/Object;)Z
    .locals 0

    .line 97
    invoke-static {p0}, Lorg/emdev/utils/LengthUtils;->length([Ljava/lang/Object;)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isEmpty([S)Z
    .locals 0

    .line 152
    invoke-static {p0}, Lorg/emdev/utils/LengthUtils;->length([S)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isEmpty([Z)Z
    .locals 0

    .line 130
    invoke-static {p0}, Lorg/emdev/utils/LengthUtils;->length([Z)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isNotEmpty(Ljava/lang/String;)Z
    .locals 0

    .line 86
    invoke-static {p0}, Lorg/emdev/utils/LengthUtils;->length(Ljava/lang/String;)I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isNotEmpty(Ljava/util/Collection;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 317
    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isNotEmpty(Ljava/util/Map;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "**>;)Z"
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 328
    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isNotEmpty(Lorg/librera/JSONArray;)Z
    .locals 0

    .line 306
    invoke-static {p0}, Lorg/emdev/utils/LengthUtils;->length(Lorg/librera/JSONArray;)I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isNotEmpty([B)Z
    .locals 0

    .line 229
    invoke-static {p0}, Lorg/emdev/utils/LengthUtils;->length([B)I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isNotEmpty([D)Z
    .locals 0

    .line 284
    invoke-static {p0}, Lorg/emdev/utils/LengthUtils;->length([D)I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isNotEmpty([F)Z
    .locals 0

    .line 273
    invoke-static {p0}, Lorg/emdev/utils/LengthUtils;->length([F)I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isNotEmpty([I)Z
    .locals 0

    .line 251
    invoke-static {p0}, Lorg/emdev/utils/LengthUtils;->length([I)I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isNotEmpty([J)Z
    .locals 0

    .line 262
    invoke-static {p0}, Lorg/emdev/utils/LengthUtils;->length([J)I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isNotEmpty([Ljava/lang/Object;)Z
    .locals 0

    .line 295
    invoke-static {p0}, Lorg/emdev/utils/LengthUtils;->length([Ljava/lang/Object;)I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isNotEmpty([S)Z
    .locals 0

    .line 240
    invoke-static {p0}, Lorg/emdev/utils/LengthUtils;->length([S)I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isNotEmpty([Z)Z
    .locals 0

    .line 119
    invoke-static {p0}, Lorg/emdev/utils/LengthUtils;->length([Z)I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static length(Ljava/lang/String;)I
    .locals 0

    if-eqz p0, :cond_0

    .line 339
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static length(Ljava/util/Collection;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)I"
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 383
    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static length(Ljava/util/Map;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "**>;)I"
        }
    .end annotation

    if-eqz p0, :cond_0

    .line 394
    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static length(Lorg/librera/JSONArray;)I
    .locals 0

    if-eqz p0, :cond_0

    .line 361
    invoke-virtual {p0}, Lorg/librera/JSONArray;->length()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static length([B)I
    .locals 0

    if-eqz p0, :cond_0

    .line 405
    array-length p0, p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static length([D)I
    .locals 0

    if-eqz p0, :cond_0

    .line 460
    array-length p0, p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static length([F)I
    .locals 0

    if-eqz p0, :cond_0

    .line 449
    array-length p0, p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static length([I)I
    .locals 0

    if-eqz p0, :cond_0

    .line 427
    array-length p0, p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static length([J)I
    .locals 0

    if-eqz p0, :cond_0

    .line 438
    array-length p0, p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static length([Ljava/lang/Object;)I
    .locals 0

    if-eqz p0, :cond_0

    .line 350
    array-length p0, p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static length([S)I
    .locals 0

    if-eqz p0, :cond_0

    .line 416
    array-length p0, p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static length([Z)I
    .locals 0

    if-eqz p0, :cond_0

    .line 372
    array-length p0, p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static safeString()Ljava/lang/String;
    .locals 1

    .line 504
    const-string v0, ""

    return-object v0
.end method

.method public static safeString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 482
    invoke-static {}, Lorg/emdev/utils/LengthUtils;->safeString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lorg/emdev/utils/LengthUtils;->safeString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static safeString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 495
    invoke-static {p0}, Lorg/emdev/utils/LengthUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    return-object p1
.end method

.method public static varargs toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;)[TT;"
        }
    .end annotation

    return-object p0
.end method

.method public static toString(Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    if-eqz p0, :cond_0

    .line 528
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {}, Lorg/emdev/utils/LengthUtils;->safeString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static unsafeString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 471
    invoke-static {p0}, Lorg/emdev/utils/LengthUtils;->length(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    :cond_0
    return-object p0
.end method
