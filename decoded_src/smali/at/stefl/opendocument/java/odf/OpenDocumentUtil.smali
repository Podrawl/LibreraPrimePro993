.class public Lat/stefl/opendocument/java/odf/OpenDocumentUtil;
.super Ljava/lang/Object;
.source "OpenDocumentUtil.java"


# static fields
.field private static final POSSIBLY_EMPTY_ELEMENT_SET:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x2

    .line 13
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "text:p"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "text:h"

    aput-object v2, v0, v1

    .line 14
    invoke-static {v0}, Lat/stefl/commons/util/array/ArrayUtil;->toHashSet([Ljava/lang/Object;)Ljava/util/HashSet;

    move-result-object v0

    sput-object v0, Lat/stefl/opendocument/java/odf/OpenDocumentUtil;->POSSIBLY_EMPTY_ELEMENT_SET:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isEmptyElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 18
    :goto_0
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    .line 20
    sget-object v1, Lat/stefl/opendocument/java/odf/OpenDocumentUtil$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v1, v2, :cond_3

    const/4 v4, 0x2

    if-eq v1, v4, :cond_2

    const/4 v3, 0x3

    if-eq v1, v3, :cond_1

    const/4 v3, 0x4

    if-eq v1, v3, :cond_1

    const/4 v2, 0x5

    if-eq v1, v2, :cond_0

    goto :goto_0

    .line 35
    :cond_0
    new-instance p0, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;

    invoke-direct {p0, v0}, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;-><init>(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    throw p0

    :cond_1
    return v2

    :cond_2
    return v3

    .line 22
    :cond_3
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readValue()Ljava/lang/String;

    move-result-object v0

    .line 24
    sget-object v1, Lat/stefl/opendocument/java/odf/OpenDocumentUtil;->POSSIBLY_EMPTY_ELEMENT_SET:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 25
    invoke-static {p0}, Lat/stefl/opendocument/java/odf/OpenDocumentUtil;->isEmptyElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;)Z

    :cond_4
    return v3
.end method
