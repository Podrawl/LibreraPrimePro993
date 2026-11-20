.class Lat/stefl/commons/lwxml/reader/LWXMLStreamReader$2;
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


# instance fields
.field final synthetic this$0:Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;


# direct methods
.method constructor <init>(Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 39
    iput-object p1, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader$2;->this$0:Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(C)Z
    .locals 2

    .line 42
    invoke-static {p1}, Lat/stefl/commons/lwxml/LWXMLConstants;->isWhitespace(C)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/16 v0, 0x2f

    if-eq p1, v0, :cond_1

    const/16 v0, 0x3e

    if-eq p1, v0, :cond_1

    const/4 p1, 0x1

    return p1

    .line 48
    :cond_1
    :try_start_0
    iget-object v0, p0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader$2;->this$0:Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;

    invoke-static {v0}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;->-$$Nest$fgetin(Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;)Ljava/io/PushbackReader;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/io/PushbackReader;->unread(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    .line 51
    :catch_0
    new-instance p1, Lat/stefl/commons/util/InaccessibleSectionException;

    invoke-direct {p1}, Lat/stefl/commons/util/InaccessibleSectionException;-><init>()V

    throw p1
.end method
