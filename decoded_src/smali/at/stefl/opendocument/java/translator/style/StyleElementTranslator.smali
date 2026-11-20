.class public abstract Lat/stefl/opendocument/java/translator/style/StyleElementTranslator;
.super Ljava/lang/Object;
.source "StyleElementTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lat/stefl/opendocument/java/translator/style/DocumentStyle;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract translate(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/opendocument/java/translator/style/DocumentStyle;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/lwxml/reader/LWXMLReader;",
            "TT;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
