.class public Lat/stefl/opendocument/java/translator/style/PresentationStyleTranslator;
.super Lat/stefl/opendocument/java/translator/style/DefaultStyleTranslator;
.source "PresentationStyleTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/opendocument/java/translator/style/DefaultStyleTranslator<",
        "Lat/stefl/opendocument/java/translator/style/PresentationStyle;",
        ">;"
    }
.end annotation


# static fields
.field private static final MASTER_ELEMENT_NAME:Ljava/lang/String; = "style:master-page"


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 12
    invoke-direct {p0}, Lat/stefl/opendocument/java/translator/style/DefaultStyleTranslator;-><init>()V

    .line 13
    new-instance v0, Lat/stefl/opendocument/java/translator/style/MasterStyleElementTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/style/MasterStyleElementTranslator;-><init>()V

    const-string v1, "style:master-page"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/style/PresentationStyleTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/opendocument/java/translator/style/StyleElementTranslator;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic newDocumentStyle(Lat/stefl/opendocument/java/css/StyleSheetWriter;)Lat/stefl/opendocument/java/translator/style/DocumentStyle;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 7
    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/translator/style/PresentationStyleTranslator;->newDocumentStyle(Lat/stefl/opendocument/java/css/StyleSheetWriter;)Lat/stefl/opendocument/java/translator/style/PresentationStyle;

    move-result-object p1

    return-object p1
.end method

.method public newDocumentStyle(Lat/stefl/opendocument/java/css/StyleSheetWriter;)Lat/stefl/opendocument/java/translator/style/PresentationStyle;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 20
    new-instance v0, Lat/stefl/opendocument/java/translator/style/PresentationStyle;

    invoke-direct {v0, p1}, Lat/stefl/opendocument/java/translator/style/PresentationStyle;-><init>(Lat/stefl/opendocument/java/css/StyleSheetWriter;)V

    return-object v0
.end method
