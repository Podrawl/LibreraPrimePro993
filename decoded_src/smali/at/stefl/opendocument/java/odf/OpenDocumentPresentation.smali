.class public final Lat/stefl/opendocument/java/odf/OpenDocumentPresentation;
.super Lat/stefl/opendocument/java/odf/OpenDocument;
.source "OpenDocumentPresentation.java"


# static fields
.field private static final PAGE_NAME_ATTRIBUTE:Ljava/lang/String; = "draw:name"

.field private static final PAGE_PATH:Lat/stefl/commons/lwxml/path/LWXMLPath;


# instance fields
.field private pageNames:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 15
    new-instance v0, Lat/stefl/commons/lwxml/path/LWXMLPath;

    const-string v1, "office:document-content/office:body/office:presentation"

    invoke-direct {v0, v1}, Lat/stefl/commons/lwxml/path/LWXMLPath;-><init>(Ljava/lang/String;)V

    sput-object v0, Lat/stefl/opendocument/java/odf/OpenDocumentPresentation;->PAGE_PATH:Lat/stefl/commons/lwxml/path/LWXMLPath;

    return-void
.end method

.method public constructor <init>(Lat/stefl/opendocument/java/odf/OpenDocumentFile;)V
    .locals 0

    .line 22
    invoke-direct {p0, p1}, Lat/stefl/opendocument/java/odf/OpenDocument;-><init>(Lat/stefl/opendocument/java/odf/OpenDocumentFile;)V

    return-void
.end method


# virtual methods
.method public getDocumentType()Lat/stefl/opendocument/java/odf/OpenDocumentType;
    .locals 1

    .line 27
    sget-object v0, Lat/stefl/opendocument/java/odf/OpenDocumentType;->PRESENTATION:Lat/stefl/opendocument/java/odf/OpenDocumentType;

    return-object v0
.end method

.method public getPageCount()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 31
    invoke-virtual {p0}, Lat/stefl/opendocument/java/odf/OpenDocumentPresentation;->getPageNames()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getPageNames()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 36
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentPresentation;->pageNames:Ljava/util/List;

    if-nez v0, :cond_0

    .line 37
    new-instance v0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;

    invoke-virtual {p0}, Lat/stefl/opendocument/java/odf/OpenDocumentPresentation;->getContent()Ljava/io/InputStream;

    move-result-object v1

    invoke-direct {v0, v1}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 38
    sget-object v1, Lat/stefl/opendocument/java/odf/OpenDocumentPresentation;->PAGE_PATH:Lat/stefl/commons/lwxml/path/LWXMLPath;

    invoke-static {v0, v1}, Lat/stefl/commons/lwxml/LWXMLUtil;->flushUntilPath(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/path/LWXMLPath;)V

    .line 39
    new-instance v1, Lat/stefl/commons/lwxml/reader/LWXMLFlatReader;

    invoke-direct {v1, v0}, Lat/stefl/commons/lwxml/reader/LWXMLFlatReader;-><init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    .line 40
    const-string v0, "draw:name"

    .line 41
    invoke-static {v1, v0}, Lat/stefl/commons/lwxml/LWXMLUtil;->parseAllAttributeValues(Lat/stefl/commons/lwxml/reader/LWXMLReader;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 40
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentPresentation;->pageNames:Ljava/util/List;

    .line 44
    :cond_0
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentPresentation;->pageNames:Ljava/util/List;

    return-object v0
.end method
