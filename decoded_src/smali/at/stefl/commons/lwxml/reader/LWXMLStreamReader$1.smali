.class Lat/stefl/commons/lwxml/reader/LWXMLStreamReader$1;
.super Ljava/lang/Object;
.source "LWXMLStreamReader.java"

# interfaces
.implements Lat/stefl/commons/io/CharFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(C)Z
    .locals 0

    .line 35
    invoke-static {p1}, Lat/stefl/commons/lwxml/LWXMLConstants;->isWhitespace(C)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method
