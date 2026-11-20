.class final enum Lat/stefl/opendocument/java/odf/OpenDocumentType$3;
.super Lat/stefl/opendocument/java/odf/OpenDocumentType;
.source "OpenDocumentType.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lat/stefl/opendocument/java/odf/OpenDocumentType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4010
    name = null
.end annotation


# direct methods
.method private constructor <init>(Ljava/lang/String;I[Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 30
    invoke-direct/range {v0 .. v6}, Lat/stefl/opendocument/java/odf/OpenDocumentType;-><init>(Ljava/lang/String;I[Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;Lat/stefl/opendocument/java/odf/OpenDocumentType-IA;)V

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;I[Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;Lat/stefl/opendocument/java/odf/OpenDocumentType-IA;)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lat/stefl/opendocument/java/odf/OpenDocumentType$3;-><init>(Ljava/lang/String;I[Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method bridge synthetic getDocument(Lat/stefl/opendocument/java/odf/OpenDocumentFile;)Lat/stefl/opendocument/java/odf/OpenDocument;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 30
    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/odf/OpenDocumentType$3;->getDocument(Lat/stefl/opendocument/java/odf/OpenDocumentFile;)Lat/stefl/opendocument/java/odf/OpenDocumentPresentation;

    move-result-object p1

    return-object p1
.end method

.method getDocument(Lat/stefl/opendocument/java/odf/OpenDocumentFile;)Lat/stefl/opendocument/java/odf/OpenDocumentPresentation;
    .locals 1

    .line 35
    new-instance v0, Lat/stefl/opendocument/java/odf/OpenDocumentPresentation;

    invoke-direct {v0, p1}, Lat/stefl/opendocument/java/odf/OpenDocumentPresentation;-><init>(Lat/stefl/opendocument/java/odf/OpenDocumentFile;)V

    return-object v0
.end method
