.class public final Lat/stefl/opendocument/java/odf/OpenDocumentText;
.super Lat/stefl/opendocument/java/odf/OpenDocument;
.source "OpenDocumentText.java"


# static fields
.field private static final PAGE_COUNT_ATTRIBUTE:Ljava/lang/String; = "meta:page-count"

.field private static final SOFT_PAGE_BREAKS_ATTRIBUTE:Ljava/lang/String; = "text:use-soft-page-breaks"


# instance fields
.field private pageCount:I

.field private softPageBreaks:Ljava/lang/Boolean;


# direct methods
.method constructor <init>(Lat/stefl/opendocument/java/odf/OpenDocumentFile;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Lat/stefl/opendocument/java/odf/OpenDocument;-><init>(Lat/stefl/opendocument/java/odf/OpenDocumentFile;)V

    const/4 p1, -0x1

    .line 13
    iput p1, p0, Lat/stefl/opendocument/java/odf/OpenDocumentText;->pageCount:I

    return-void
.end method


# virtual methods
.method public getDocumentType()Lat/stefl/opendocument/java/odf/OpenDocumentType;
    .locals 1

    .line 22
    sget-object v0, Lat/stefl/opendocument/java/odf/OpenDocumentType;->TEXT:Lat/stefl/opendocument/java/odf/OpenDocumentType;

    return-object v0
.end method

.method public getPageCount()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    iget v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentText;->pageCount:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    .line 29
    :try_start_0
    invoke-virtual {p0}, Lat/stefl/opendocument/java/odf/OpenDocumentText;->getMeta()Ljava/io/InputStream;

    move-result-object v1

    sget-object v2, Lat/stefl/opendocument/java/odf/OpenDocumentText;->META_DOCUMENT_STATISTICS_PATH:Lat/stefl/commons/lwxml/path/LWXMLPath;

    const-string v3, "meta:page-count"

    .line 28
    invoke-static {v1, v2, v3}, Lat/stefl/commons/lwxml/LWXMLUtil;->parseAttributeValue(Ljava/io/InputStream;Lat/stefl/commons/lwxml/path/LWXMLPath;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lat/stefl/opendocument/java/odf/OpenDocumentText;->pageCount:I
    :try_end_0
    .catch Lat/stefl/opendocument/java/odf/ZipEntryNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 34
    :catch_0
    iput v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentText;->pageCount:I

    goto :goto_0

    .line 32
    :catch_1
    iput v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentText;->pageCount:I

    .line 38
    :cond_0
    :goto_0
    iget v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentText;->pageCount:I

    return v0
.end method

.method public isSoftPageBreaks()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 42
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentText;->softPageBreaks:Ljava/lang/Boolean;

    if-nez v0, :cond_1

    .line 43
    invoke-virtual {p0}, Lat/stefl/opendocument/java/odf/OpenDocumentText;->getContent()Ljava/io/InputStream;

    move-result-object v0

    const-string v1, "text:use-soft-page-breaks"

    invoke-static {v0, v1}, Lat/stefl/commons/lwxml/LWXMLUtil;->parseFirstAttributeValue(Ljava/io/InputStream;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 45
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentText;->softPageBreaks:Ljava/lang/Boolean;

    goto :goto_0

    .line 46
    :cond_0
    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentText;->softPageBreaks:Ljava/lang/Boolean;

    .line 49
    :cond_1
    :goto_0
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentText;->softPageBreaks:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method
