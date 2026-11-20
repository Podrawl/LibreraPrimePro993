.class Lat/stefl/opendocument/java/translator/File2URITranslator$1;
.super Ljava/lang/Object;
.source "File2URITranslator.java"

# interfaces
.implements Lat/stefl/opendocument/java/translator/File2URITranslator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lat/stefl/opendocument/java/translator/File2URITranslator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public translate(Ljava/io/File;)Ljava/net/URI;
    .locals 0

    .line 12
    invoke-virtual {p1}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object p1

    return-object p1
.end method
