.class public abstract Lat/stefl/opendocument/java/odf/OpenDocument;
.super Ljava/lang/Object;
.source "OpenDocument.java"


# static fields
.field private static final CONTENT:Ljava/lang/String; = "content.xml"

.field private static final META:Ljava/lang/String; = "meta.xml"

.field protected static final META_DOCUMENT_STATISTICS_PATH:Lat/stefl/commons/lwxml/path/LWXMLPath;

.field private static final STYLES:Ljava/lang/String; = "styles.xml"


# instance fields
.field private documentFile:Lat/stefl/opendocument/java/odf/OpenDocumentFile;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 15
    new-instance v0, Lat/stefl/commons/lwxml/path/LWXMLPath;

    const-string v1, "office:document-meta/office:meta/meta:document-statistic"

    invoke-direct {v0, v1}, Lat/stefl/commons/lwxml/path/LWXMLPath;-><init>(Ljava/lang/String;)V

    sput-object v0, Lat/stefl/opendocument/java/odf/OpenDocument;->META_DOCUMENT_STATISTICS_PATH:Lat/stefl/commons/lwxml/path/LWXMLPath;

    return-void
.end method

.method constructor <init>(Lat/stefl/opendocument/java/odf/OpenDocumentFile;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lat/stefl/opendocument/java/odf/OpenDocument;->documentFile:Lat/stefl/opendocument/java/odf/OpenDocumentFile;

    return-void
.end method


# virtual methods
.method public getAsPresentation()Lat/stefl/opendocument/java/odf/OpenDocumentPresentation;
    .locals 1

    .line 63
    move-object v0, p0

    check-cast v0, Lat/stefl/opendocument/java/odf/OpenDocumentPresentation;

    return-object v0
.end method

.method public getAsSpreadsheet()Lat/stefl/opendocument/java/odf/OpenDocumentSpreadsheet;
    .locals 1

    .line 59
    move-object v0, p0

    check-cast v0, Lat/stefl/opendocument/java/odf/OpenDocumentSpreadsheet;

    return-object v0
.end method

.method public getAsText()Lat/stefl/opendocument/java/odf/OpenDocumentText;
    .locals 1

    .line 55
    move-object v0, p0

    check-cast v0, Lat/stefl/opendocument/java/odf/OpenDocumentText;

    return-object v0
.end method

.method public getContent()Ljava/io/InputStream;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocument;->documentFile:Lat/stefl/opendocument/java/odf/OpenDocumentFile;

    const-string v1, "content.xml"

    invoke-virtual {v0, v1}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->getFileStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method

.method public getContentSize()J
    .locals 2

    .line 51
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocument;->documentFile:Lat/stefl/opendocument/java/odf/OpenDocumentFile;

    const-string v1, "content.xml"

    invoke-virtual {v0, v1}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->getFileSize(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public getDocumentFile()Lat/stefl/opendocument/java/odf/OpenDocumentFile;
    .locals 1

    .line 27
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocument;->documentFile:Lat/stefl/opendocument/java/odf/OpenDocumentFile;

    return-object v0
.end method

.method public abstract getDocumentType()Lat/stefl/opendocument/java/odf/OpenDocumentType;
.end method

.method public getMeta()Ljava/io/InputStream;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 31
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocument;->documentFile:Lat/stefl/opendocument/java/odf/OpenDocumentFile;

    const-string v1, "meta.xml"

    invoke-virtual {v0, v1}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->getFileStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method

.method public getMetaSize()J
    .locals 2

    .line 35
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocument;->documentFile:Lat/stefl/opendocument/java/odf/OpenDocumentFile;

    const-string v1, "meta.xml"

    invoke-virtual {v0, v1}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->getFileSize(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public getStyles()Ljava/io/InputStream;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocument;->documentFile:Lat/stefl/opendocument/java/odf/OpenDocumentFile;

    const-string v1, "styles.xml"

    invoke-virtual {v0, v1}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->getFileStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method

.method public getStylesSize()J
    .locals 2

    .line 43
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocument;->documentFile:Lat/stefl/opendocument/java/odf/OpenDocumentFile;

    const-string v1, "styles.xml"

    invoke-virtual {v0, v1}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->getFileSize(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method
