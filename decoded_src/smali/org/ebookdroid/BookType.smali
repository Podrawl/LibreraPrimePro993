.class public final enum Lorg/ebookdroid/BookType;
.super Ljava/lang/Enum;
.source "BookType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/ebookdroid/BookType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/ebookdroid/BookType;

.field public static final enum CBR:Lorg/ebookdroid/BookType;

.field public static final enum CBZ:Lorg/ebookdroid/BookType;

.field public static final enum DJVU:Lorg/ebookdroid/BookType;

.field public static final enum DOC:Lorg/ebookdroid/BookType;

.field public static final enum DOCX:Lorg/ebookdroid/BookType;

.field public static final enum EPUB:Lorg/ebookdroid/BookType;

.field public static final enum FB2:Lorg/ebookdroid/BookType;

.field public static final enum FOLDER:Lorg/ebookdroid/BookType;

.field public static final enum HTML:Lorg/ebookdroid/BookType;

.field public static final enum JSON:Lorg/ebookdroid/BookType;

.field public static final enum MD:Lorg/ebookdroid/BookType;

.field public static final enum MHT:Lorg/ebookdroid/BookType;

.field public static final enum MOBI:Lorg/ebookdroid/BookType;

.field public static final enum NULL:Lorg/ebookdroid/BookType;

.field public static final enum ODT:Lorg/ebookdroid/BookType;

.field public static final enum OKULAR:Lorg/ebookdroid/BookType;

.field public static final enum PDF:Lorg/ebookdroid/BookType;

.field public static final enum RTF:Lorg/ebookdroid/BookType;

.field public static final enum TIFF:Lorg/ebookdroid/BookType;

.field public static final enum TXT:Lorg/ebookdroid/BookType;

.field public static final enum ZIP:Lorg/ebookdroid/BookType;

.field private static final extensionToActivity:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/ebookdroid/BookType;",
            ">;"
        }
    .end annotation
.end field

.field private static final mimeTypesToActivity:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/ebookdroid/BookType;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final contextClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Lorg/ebookdroid/core/codec/CodecContext;",
            ">;"
        }
    .end annotation
.end field

.field private final extensions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private hasTitle:Z

.field private isTextFormat:Z

.field private final mimeTypes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private static synthetic $values()[Lorg/ebookdroid/BookType;
    .locals 22

    .line 35
    sget-object v1, Lorg/ebookdroid/BookType;->PDF:Lorg/ebookdroid/BookType;

    sget-object v2, Lorg/ebookdroid/BookType;->TIFF:Lorg/ebookdroid/BookType;

    sget-object v3, Lorg/ebookdroid/BookType;->CBZ:Lorg/ebookdroid/BookType;

    sget-object v4, Lorg/ebookdroid/BookType;->CBR:Lorg/ebookdroid/BookType;

    sget-object v5, Lorg/ebookdroid/BookType;->ODT:Lorg/ebookdroid/BookType;

    sget-object v6, Lorg/ebookdroid/BookType;->FOLDER:Lorg/ebookdroid/BookType;

    sget-object v7, Lorg/ebookdroid/BookType;->EPUB:Lorg/ebookdroid/BookType;

    sget-object v8, Lorg/ebookdroid/BookType;->FB2:Lorg/ebookdroid/BookType;

    sget-object v9, Lorg/ebookdroid/BookType;->MOBI:Lorg/ebookdroid/BookType;

    sget-object v10, Lorg/ebookdroid/BookType;->TXT:Lorg/ebookdroid/BookType;

    sget-object v11, Lorg/ebookdroid/BookType;->JSON:Lorg/ebookdroid/BookType;

    sget-object v12, Lorg/ebookdroid/BookType;->HTML:Lorg/ebookdroid/BookType;

    sget-object v13, Lorg/ebookdroid/BookType;->MHT:Lorg/ebookdroid/BookType;

    sget-object v14, Lorg/ebookdroid/BookType;->DOCX:Lorg/ebookdroid/BookType;

    sget-object v15, Lorg/ebookdroid/BookType;->DOC:Lorg/ebookdroid/BookType;

    sget-object v16, Lorg/ebookdroid/BookType;->MD:Lorg/ebookdroid/BookType;

    sget-object v17, Lorg/ebookdroid/BookType;->RTF:Lorg/ebookdroid/BookType;

    sget-object v18, Lorg/ebookdroid/BookType;->DJVU:Lorg/ebookdroid/BookType;

    sget-object v19, Lorg/ebookdroid/BookType;->ZIP:Lorg/ebookdroid/BookType;

    sget-object v20, Lorg/ebookdroid/BookType;->OKULAR:Lorg/ebookdroid/BookType;

    sget-object v21, Lorg/ebookdroid/BookType;->NULL:Lorg/ebookdroid/BookType;

    filled-new-array/range {v1 .. v21}, [Lorg/ebookdroid/BookType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 28

    .line 37
    new-instance v0, Lorg/ebookdroid/BookType;

    const-class v3, Lorg/ebookdroid/droids/mupdf/codec/PdfContext;

    const/4 v8, 0x2

    new-array v1, v8, [Ljava/lang/String;

    const-string v2, "pdf"

    const/4 v9, 0x0

    aput-object v2, v1, v9

    const-string/jumbo v2, "xps"

    const/4 v10, 0x1

    aput-object v2, v1, v10

    invoke-static {v1}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v6

    const/4 v11, 0x3

    new-array v1, v11, [Ljava/lang/String;

    const-string v2, "application/pdf"

    aput-object v2, v1, v9

    const-string v2, "application/oxps"

    aput-object v2, v1, v10

    const-string v2, "application/vnd.ms-xpsdocument"

    aput-object v2, v1, v8

    invoke-static {v1}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v7

    const-string v1, "PDF"

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v7}, Lorg/ebookdroid/BookType;-><init>(Ljava/lang/String;ILjava/lang/Class;ZZLjava/util/List;Ljava/util/List;)V

    sput-object v0, Lorg/ebookdroid/BookType;->PDF:Lorg/ebookdroid/BookType;

    .line 38
    new-instance v12, Lorg/ebookdroid/BookType;

    const-class v15, Lorg/ebookdroid/droids/mupdf/codec/PdfContext;

    new-array v0, v8, [Ljava/lang/String;

    const-string v1, "tiff"

    aput-object v1, v0, v9

    const-string v1, "tif"

    aput-object v1, v0, v10

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v18

    new-array v0, v10, [Ljava/lang/String;

    const-string v1, "image/tiff"

    aput-object v1, v0, v9

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v19

    const-string v13, "TIFF"

    const/4 v14, 0x1

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-direct/range {v12 .. v19}, Lorg/ebookdroid/BookType;-><init>(Ljava/lang/String;ILjava/lang/Class;ZZLjava/util/List;Ljava/util/List;)V

    sput-object v12, Lorg/ebookdroid/BookType;->TIFF:Lorg/ebookdroid/BookType;

    .line 40
    new-instance v0, Lorg/ebookdroid/BookType;

    const-class v3, Lorg/ebookdroid/droids/mupdf/codec/PdfContext;

    new-array v1, v10, [Ljava/lang/String;

    const-string v2, "cbz"

    aput-object v2, v1, v9

    invoke-static {v1}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v6

    new-array v1, v8, [Ljava/lang/String;

    const-string v2, "application/x-cbz"

    aput-object v2, v1, v9

    const-string v2, "application/comicbook+zip"

    aput-object v2, v1, v10

    invoke-static {v1}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v7

    const-string v1, "CBZ"

    const/4 v2, 0x2

    const/4 v5, 0x1

    invoke-direct/range {v0 .. v7}, Lorg/ebookdroid/BookType;-><init>(Ljava/lang/String;ILjava/lang/Class;ZZLjava/util/List;Ljava/util/List;)V

    sput-object v0, Lorg/ebookdroid/BookType;->CBZ:Lorg/ebookdroid/BookType;

    .line 41
    new-instance v12, Lorg/ebookdroid/BookType;

    const-class v15, Lorg/ebookdroid/droids/CbrContext;

    new-array v0, v10, [Ljava/lang/String;

    const-string v1, "cbr"

    aput-object v1, v0, v9

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v18

    new-array v0, v8, [Ljava/lang/String;

    const-string v1, "application/x-cbr"

    aput-object v1, v0, v9

    const-string v1, "application/comicbook+rar"

    aput-object v1, v0, v10

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v19

    const-string v13, "CBR"

    const/4 v14, 0x3

    const/16 v17, 0x1

    invoke-direct/range {v12 .. v19}, Lorg/ebookdroid/BookType;-><init>(Ljava/lang/String;ILjava/lang/Class;ZZLjava/util/List;Ljava/util/List;)V

    sput-object v12, Lorg/ebookdroid/BookType;->CBR:Lorg/ebookdroid/BookType;

    .line 43
    new-instance v0, Lorg/ebookdroid/BookType;

    const-class v3, Lorg/ebookdroid/droids/OdtContext;

    new-array v1, v10, [Ljava/lang/String;

    const-string v2, "odt"

    aput-object v2, v1, v9

    invoke-static {v1}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v6

    new-array v1, v10, [Ljava/lang/String;

    const-string v2, "application/vnd.oasis.opendocument.text"

    aput-object v2, v1, v9

    invoke-static {v1}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v7

    const-string v1, "ODT"

    const/4 v2, 0x4

    const/4 v4, 0x1

    invoke-direct/range {v0 .. v7}, Lorg/ebookdroid/BookType;-><init>(Ljava/lang/String;ILjava/lang/Class;ZZLjava/util/List;Ljava/util/List;)V

    sput-object v0, Lorg/ebookdroid/BookType;->ODT:Lorg/ebookdroid/BookType;

    .line 45
    new-instance v12, Lorg/ebookdroid/BookType;

    const-class v15, Lorg/ebookdroid/droids/FolderContext;

    new-array v0, v10, [Ljava/lang/String;

    sget-object v1, Lorg/ebookdroid/droids/FolderContext;->LXML:Ljava/lang/String;

    aput-object v1, v0, v9

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v18

    new-array v0, v10, [Ljava/lang/String;

    const-string v1, "application/lxml"

    aput-object v1, v0, v9

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v19

    const-string v13, "FOLDER"

    const/4 v14, 0x5

    const/16 v17, 0x0

    invoke-direct/range {v12 .. v19}, Lorg/ebookdroid/BookType;-><init>(Ljava/lang/String;ILjava/lang/Class;ZZLjava/util/List;Ljava/util/List;)V

    sput-object v12, Lorg/ebookdroid/BookType;->FOLDER:Lorg/ebookdroid/BookType;

    .line 47
    new-instance v0, Lorg/ebookdroid/BookType;

    const-class v3, Lorg/ebookdroid/droids/EpubContext;

    new-array v1, v10, [Ljava/lang/String;

    const-string v2, "epub"

    aput-object v2, v1, v9

    invoke-static {v1}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v6

    new-array v1, v10, [Ljava/lang/String;

    const-string v2, "application/epub+zip"

    aput-object v2, v1, v9

    invoke-static {v1}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v7

    const-string v1, "EPUB"

    const/4 v2, 0x6

    invoke-direct/range {v0 .. v7}, Lorg/ebookdroid/BookType;-><init>(Ljava/lang/String;ILjava/lang/Class;ZZLjava/util/List;Ljava/util/List;)V

    sput-object v0, Lorg/ebookdroid/BookType;->EPUB:Lorg/ebookdroid/BookType;

    .line 50
    new-instance v12, Lorg/ebookdroid/BookType;

    const-class v15, Lorg/ebookdroid/droids/Fb2Context;

    new-array v0, v8, [Ljava/lang/String;

    const-string v1, "fb2"

    aput-object v1, v0, v9

    const-string v1, "fbd"

    aput-object v1, v0, v10

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v18

    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "application/fb2"

    aput-object v1, v0, v9

    const-string v1, "application/x-fictionbook"

    aput-object v1, v0, v10

    const-string v1, "application/x-fictionbook+xml"

    aput-object v1, v0, v8

    const-string v1, "application/x-fb2"

    aput-object v1, v0, v11

    const-string v1, "application/fb2+zip"

    const/4 v2, 0x4

    aput-object v1, v0, v2

    const-string v1, "application/fb2.zip"

    const/4 v3, 0x5

    aput-object v1, v0, v3

    const-string v1, "application/x-zip-compressed-fb2"

    const/4 v4, 0x6

    aput-object v1, v0, v4

    .line 51
    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v19

    const-string v13, "FB2"

    const/4 v14, 0x7

    const/16 v16, 0x1

    const/16 v17, 0x1

    invoke-direct/range {v12 .. v19}, Lorg/ebookdroid/BookType;-><init>(Ljava/lang/String;ILjava/lang/Class;ZZLjava/util/List;Ljava/util/List;)V

    sput-object v12, Lorg/ebookdroid/BookType;->FB2:Lorg/ebookdroid/BookType;

    .line 53
    new-instance v13, Lorg/ebookdroid/BookType;

    const-class v16, Lorg/ebookdroid/droids/MobiContext;

    new-array v0, v4, [Ljava/lang/String;

    const-string v1, "mobi"

    aput-object v1, v0, v9

    const-string v1, "azw"

    aput-object v1, v0, v10

    const-string v1, "azw3"

    aput-object v1, v0, v8

    const-string v1, "azw4"

    aput-object v1, v0, v11

    const-string v1, "pdb"

    aput-object v1, v0, v2

    const-string v1, "prc"

    aput-object v1, v0, v3

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v19

    new-array v0, v3, [Ljava/lang/String;

    const-string v1, "application/x-mobipocket-ebook"

    aput-object v1, v0, v9

    const-string v1, "application/x-palm-database"

    aput-object v1, v0, v10

    const-string v1, "application/x-mobi8-ebook"

    aput-object v1, v0, v8

    const-string v1, "application/x-kindle-application"

    aput-object v1, v0, v11

    const-string v1, "application/vnd.amazon.mobi8-ebook"

    aput-object v1, v0, v2

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v20

    const-string v14, "MOBI"

    const/16 v15, 0x8

    const/16 v18, 0x1

    invoke-direct/range {v13 .. v20}, Lorg/ebookdroid/BookType;-><init>(Ljava/lang/String;ILjava/lang/Class;ZZLjava/util/List;Ljava/util/List;)V

    sput-object v13, Lorg/ebookdroid/BookType;->MOBI:Lorg/ebookdroid/BookType;

    .line 55
    new-instance v14, Lorg/ebookdroid/BookType;

    const-class v17, Lorg/ebookdroid/droids/TxtContext;

    new-array v0, v2, [Ljava/lang/String;

    const-string v1, "txt"

    aput-object v1, v0, v9

    const-string v1, "playlist"

    aput-object v1, v0, v10

    const-string v1, "log"

    aput-object v1, v0, v8

    const-string v1, "ini"

    aput-object v1, v0, v11

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v20

    new-array v0, v8, [Ljava/lang/String;

    const-string v1, "text/plain"

    aput-object v1, v0, v9

    const-string v1, "text/x-log"

    aput-object v1, v0, v10

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v21

    const-string v15, "TXT"

    const/16 v16, 0x9

    const/16 v19, 0x1

    invoke-direct/range {v14 .. v21}, Lorg/ebookdroid/BookType;-><init>(Ljava/lang/String;ILjava/lang/Class;ZZLjava/util/List;Ljava/util/List;)V

    sput-object v14, Lorg/ebookdroid/BookType;->TXT:Lorg/ebookdroid/BookType;

    .line 57
    new-instance v15, Lorg/ebookdroid/BookType;

    const-class v18, Lorg/ebookdroid/droids/TxtContext;

    new-array v0, v10, [Ljava/lang/String;

    const-string v1, "json"

    aput-object v1, v0, v9

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v21

    new-array v0, v10, [Ljava/lang/String;

    const-string v1, "application/json"

    aput-object v1, v0, v9

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v22

    const-string v16, "JSON"

    const/16 v17, 0xa

    const/16 v20, 0x1

    invoke-direct/range {v15 .. v22}, Lorg/ebookdroid/BookType;-><init>(Ljava/lang/String;ILjava/lang/Class;ZZLjava/util/List;Ljava/util/List;)V

    sput-object v15, Lorg/ebookdroid/BookType;->JSON:Lorg/ebookdroid/BookType;

    .line 59
    new-instance v16, Lorg/ebookdroid/BookType;

    const-class v19, Lorg/ebookdroid/droids/HtmlContext;

    new-array v0, v3, [Ljava/lang/String;

    const-string v1, "html"

    aput-object v1, v0, v9

    const-string v1, "htm"

    aput-object v1, v0, v10

    const-string/jumbo v1, "xhtml"

    aput-object v1, v0, v8

    const-string/jumbo v3, "xhtm"

    aput-object v3, v0, v11

    const-string/jumbo v3, "xml"

    aput-object v3, v0, v2

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v22

    new-array v0, v8, [Ljava/lang/String;

    const-string v3, "text/html"

    aput-object v3, v0, v9

    const-string v3, "text/xml"

    aput-object v3, v0, v10

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v23

    const-string v17, "HTML"

    const/16 v18, 0xb

    const/16 v21, 0x1

    invoke-direct/range {v16 .. v23}, Lorg/ebookdroid/BookType;-><init>(Ljava/lang/String;ILjava/lang/Class;ZZLjava/util/List;Ljava/util/List;)V

    sput-object v16, Lorg/ebookdroid/BookType;->HTML:Lorg/ebookdroid/BookType;

    .line 61
    new-instance v17, Lorg/ebookdroid/BookType;

    const-class v20, Lorg/ebookdroid/droids/MhtContext;

    new-array v0, v2, [Ljava/lang/String;

    const-string v3, "mht"

    aput-object v3, v0, v9

    const-string v3, "mhtml"

    aput-object v3, v0, v10

    aput-object v1, v0, v8

    const-string v1, "shtml"

    aput-object v1, v0, v11

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v23

    new-array v0, v10, [Ljava/lang/String;

    const-string v1, "message/rfc822"

    aput-object v1, v0, v9

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v24

    const-string v18, "MHT"

    const/16 v19, 0xc

    const/16 v22, 0x1

    invoke-direct/range {v17 .. v24}, Lorg/ebookdroid/BookType;-><init>(Ljava/lang/String;ILjava/lang/Class;ZZLjava/util/List;Ljava/util/List;)V

    sput-object v17, Lorg/ebookdroid/BookType;->MHT:Lorg/ebookdroid/BookType;

    .line 63
    new-instance v18, Lorg/ebookdroid/BookType;

    const-class v21, Lorg/ebookdroid/droids/DocxContext;

    new-array v0, v10, [Ljava/lang/String;

    sget-boolean v1, Lcom/foobnix/pdf/info/AppsConfig;->isDOCXSupported:Z

    if-eqz v1, :cond_0

    const-string v1, "docx"

    goto :goto_0

    :cond_0
    const-string/jumbo v1, "xxx"

    :goto_0
    aput-object v1, v0, v9

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v24

    new-array v0, v10, [Ljava/lang/String;

    const-string v1, "application/vnd.openxmlformats-officedocument.wordprocessingml.document"

    aput-object v1, v0, v9

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v25

    const-string v19, "DOCX"

    const/16 v20, 0xd

    const/16 v22, 0x1

    const/16 v23, 0x1

    invoke-direct/range {v18 .. v25}, Lorg/ebookdroid/BookType;-><init>(Ljava/lang/String;ILjava/lang/Class;ZZLjava/util/List;Ljava/util/List;)V

    sput-object v18, Lorg/ebookdroid/BookType;->DOCX:Lorg/ebookdroid/BookType;

    .line 65
    new-instance v19, Lorg/ebookdroid/BookType;

    const-class v22, Lorg/ebookdroid/droids/DocContext;

    new-array v0, v10, [Ljava/lang/String;

    const-string v1, "doc"

    aput-object v1, v0, v9

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v25

    new-array v0, v10, [Ljava/lang/String;

    const-string v1, "application/msword"

    aput-object v1, v0, v9

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v26

    const-string v20, "DOC"

    const/16 v21, 0xe

    const/16 v24, 0x1

    invoke-direct/range {v19 .. v26}, Lorg/ebookdroid/BookType;-><init>(Ljava/lang/String;ILjava/lang/Class;ZZLjava/util/List;Ljava/util/List;)V

    sput-object v19, Lorg/ebookdroid/BookType;->DOC:Lorg/ebookdroid/BookType;

    .line 67
    new-instance v20, Lorg/ebookdroid/BookType;

    const-class v23, Lorg/ebookdroid/droids/MdContext;

    new-array v0, v10, [Ljava/lang/String;

    const-string v1, "md"

    aput-object v1, v0, v9

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v26

    new-array v0, v8, [Ljava/lang/String;

    const-string v1, "text/markdown"

    aput-object v1, v0, v9

    const-string v1, "text/x-markdown"

    aput-object v1, v0, v10

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v27

    const-string v21, "MD"

    const/16 v22, 0xf

    const/16 v25, 0x1

    invoke-direct/range {v20 .. v27}, Lorg/ebookdroid/BookType;-><init>(Ljava/lang/String;ILjava/lang/Class;ZZLjava/util/List;Ljava/util/List;)V

    sput-object v20, Lorg/ebookdroid/BookType;->MD:Lorg/ebookdroid/BookType;

    .line 69
    new-instance v12, Lorg/ebookdroid/BookType;

    const-class v15, Lorg/ebookdroid/droids/RtfContext;

    new-array v0, v10, [Ljava/lang/String;

    const-string v1, "rtf"

    aput-object v1, v0, v9

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v18

    new-array v0, v2, [Ljava/lang/String;

    const-string v1, "application/rtf"

    aput-object v1, v0, v9

    const-string v1, "application/x-rtf"

    aput-object v1, v0, v10

    const-string v1, "text/rtf"

    aput-object v1, v0, v8

    const-string v1, "text/richtext"

    aput-object v1, v0, v11

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v19

    const-string v13, "RTF"

    const/16 v14, 0x10

    const/16 v16, 0x1

    const/16 v17, 0x1

    invoke-direct/range {v12 .. v19}, Lorg/ebookdroid/BookType;-><init>(Ljava/lang/String;ILjava/lang/Class;ZZLjava/util/List;Ljava/util/List;)V

    sput-object v12, Lorg/ebookdroid/BookType;->RTF:Lorg/ebookdroid/BookType;

    .line 71
    new-instance v13, Lorg/ebookdroid/BookType;

    const-class v16, Lorg/ebookdroid/droids/djvu/codec/DjvuContext;

    new-array v0, v10, [Ljava/lang/String;

    const-string v1, "djvu"

    aput-object v1, v0, v9

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v19

    new-array v0, v11, [Ljava/lang/String;

    const-string v1, "image/vnd.djvu"

    aput-object v1, v0, v9

    const-string v1, "image/djvu"

    aput-object v1, v0, v10

    const-string v1, "image/x-djvu"

    aput-object v1, v0, v8

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v20

    const-string v14, "DJVU"

    const/16 v15, 0x11

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-direct/range {v13 .. v20}, Lorg/ebookdroid/BookType;-><init>(Ljava/lang/String;ILjava/lang/Class;ZZLjava/util/List;Ljava/util/List;)V

    sput-object v13, Lorg/ebookdroid/BookType;->DJVU:Lorg/ebookdroid/BookType;

    .line 73
    new-instance v14, Lorg/ebookdroid/BookType;

    const-class v17, Lorg/ebookdroid/droids/ZipContext;

    new-array v0, v10, [Ljava/lang/String;

    const-string/jumbo v1, "zip"

    aput-object v1, v0, v9

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v20

    new-array v0, v2, [Ljava/lang/String;

    const-string v1, "application/zip"

    aput-object v1, v0, v9

    const-string v3, "application/x-compressed"

    aput-object v3, v0, v10

    const-string v4, "application/x-compressed-zip"

    aput-object v4, v0, v8

    const-string v5, "application/x-zip-compressed"

    aput-object v5, v0, v11

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v21

    const-string v15, "ZIP"

    const/16 v16, 0x12

    const/16 v18, 0x1

    const/16 v19, 0x1

    invoke-direct/range {v14 .. v21}, Lorg/ebookdroid/BookType;-><init>(Ljava/lang/String;ILjava/lang/Class;ZZLjava/util/List;Ljava/util/List;)V

    sput-object v14, Lorg/ebookdroid/BookType;->ZIP:Lorg/ebookdroid/BookType;

    .line 75
    new-instance v15, Lorg/ebookdroid/BookType;

    const-class v18, Lorg/ebookdroid/droids/ZipContext;

    new-array v0, v10, [Ljava/lang/String;

    const-string v6, "okular"

    aput-object v6, v0, v9

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v21

    new-array v0, v2, [Ljava/lang/String;

    aput-object v1, v0, v9

    aput-object v3, v0, v10

    aput-object v4, v0, v8

    aput-object v5, v0, v11

    invoke-static {v0}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v22

    const-string v16, "OKULAR"

    const/16 v17, 0x13

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-direct/range {v15 .. v22}, Lorg/ebookdroid/BookType;-><init>(Ljava/lang/String;ILjava/lang/Class;ZZLjava/util/List;Ljava/util/List;)V

    sput-object v15, Lorg/ebookdroid/BookType;->OKULAR:Lorg/ebookdroid/BookType;

    .line 77
    new-instance v0, Lorg/ebookdroid/BookType;

    const-class v3, Lorg/ebookdroid/droids/mupdf/codec/PdfContext;

    new-array v1, v10, [Ljava/lang/String;

    const-string v2, ""

    aput-object v2, v1, v9

    invoke-static {v1}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v6

    new-array v1, v10, [Ljava/lang/String;

    aput-object v2, v1, v9

    invoke-static {v1}, Lorg/ebookdroid/BookType;->list([Ljava/lang/String;)Ljava/util/List;

    move-result-object v7

    const-string v1, "NULL"

    const/16 v2, 0x14

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v7}, Lorg/ebookdroid/BookType;-><init>(Ljava/lang/String;ILjava/lang/Class;ZZLjava/util/List;Ljava/util/List;)V

    sput-object v0, Lorg/ebookdroid/BookType;->NULL:Lorg/ebookdroid/BookType;

    .line 35
    invoke-static {}, Lorg/ebookdroid/BookType;->$values()[Lorg/ebookdroid/BookType;

    move-result-object v0

    sput-object v0, Lorg/ebookdroid/BookType;->$VALUES:[Lorg/ebookdroid/BookType;

    .line 84
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/ebookdroid/BookType;->extensionToActivity:Ljava/util/Map;

    .line 85
    invoke-static {}, Lorg/ebookdroid/BookType;->values()[Lorg/ebookdroid/BookType;

    move-result-object v0

    array-length v1, v0

    move v2, v9

    :goto_1
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 86
    iget-object v4, v3, Lorg/ebookdroid/BookType;->extensions:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 87
    sget-object v6, Lorg/ebookdroid/BookType;->extensionToActivity:Ljava/util/Map;

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v5, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v6, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 90
    :cond_2
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/ebookdroid/BookType;->mimeTypesToActivity:Ljava/util/Map;

    .line 91
    invoke-static {}, Lorg/ebookdroid/BookType;->values()[Lorg/ebookdroid/BookType;

    move-result-object v0

    array-length v1, v0

    :goto_3
    if-ge v9, v1, :cond_4

    aget-object v2, v0, v9

    .line 92
    iget-object v3, v2, Lorg/ebookdroid/BookType;->mimeTypes:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 93
    sget-object v5, Lorg/ebookdroid/BookType;->mimeTypesToActivity:Ljava/util/Map;

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    :cond_3
    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    :cond_4
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/Class;ZZLjava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x10,
            0x0,
            0x0,
            0x10,
            0x10
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lorg/ebookdroid/core/codec/CodecContext;",
            ">;ZZ",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 110
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 111
    iput-object p3, p0, Lorg/ebookdroid/BookType;->contextClass:Ljava/lang/Class;

    .line 112
    iput-object p6, p0, Lorg/ebookdroid/BookType;->extensions:Ljava/util/List;

    .line 113
    iput-object p7, p0, Lorg/ebookdroid/BookType;->mimeTypes:Ljava/util/List;

    .line 114
    iput-boolean p4, p0, Lorg/ebookdroid/BookType;->isTextFormat:Z

    .line 115
    iput-boolean p5, p0, Lorg/ebookdroid/BookType;->hasTitle:Z

    return-void
.end method

.method public static getAllSupportedExtensions()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 145
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 147
    invoke-static {}, Lorg/ebookdroid/BookType;->values()[Lorg/ebookdroid/BookType;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 148
    iget-object v4, v4, Lorg/ebookdroid/BookType;->extensions:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 149
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 152
    :cond_1
    sget-object v1, Lorg/ebookdroid/droids/FolderContext;->LXML:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 153
    const-string v1, ""

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public static getByMimeType(Ljava/lang/String;)Lorg/ebookdroid/BookType;
    .locals 2

    if-nez p0, :cond_0

    .line 226
    sget-object p0, Lorg/ebookdroid/BookType;->NULL:Lorg/ebookdroid/BookType;

    return-object p0

    .line 228
    :cond_0
    sget-object v0, Lorg/ebookdroid/BookType;->mimeTypesToActivity:Ljava/util/Map;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/ebookdroid/BookType;

    return-object p0
.end method

.method public static getByUri(Ljava/lang/String;)Lorg/ebookdroid/BookType;
    .locals 4

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 214
    :cond_0
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 216
    sget-object v0, Lorg/ebookdroid/BookType;->extensionToActivity:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 217
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "."

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 218
    sget-object p0, Lorg/ebookdroid/BookType;->extensionToActivity:Ljava/util/Map;

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/ebookdroid/BookType;

    return-object p0

    .line 221
    :cond_2
    sget-object p0, Lorg/ebookdroid/BookType;->NULL:Lorg/ebookdroid/BookType;

    return-object p0
.end method

.method public static getCodecContextByPath(Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecContext;
    .locals 1

    .line 173
    :try_start_0
    invoke-static {p0}, Lorg/ebookdroid/BookType;->getByUri(Ljava/lang/String;)Lorg/ebookdroid/BookType;

    move-result-object p0

    iget-object p0, p0, Lorg/ebookdroid/BookType;->contextClass:Ljava/lang/Class;

    invoke-virtual {p0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/ebookdroid/core/codec/CodecContext;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    const/4 v0, 0x0

    .line 175
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static getCodecContextByType(Lorg/ebookdroid/BookType;)Lorg/ebookdroid/core/codec/CodecContext;
    .locals 1

    .line 163
    :try_start_0
    iget-object p0, p0, Lorg/ebookdroid/BookType;->contextClass:Ljava/lang/Class;

    invoke-virtual {p0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/ebookdroid/core/codec/CodecContext;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    const/4 v0, 0x0

    .line 165
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static isSupportedExtByPath(Ljava/lang/String;)Z
    .locals 7

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 189
    :cond_0
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 191
    sget-boolean v1, Lcom/foobnix/pdf/info/AppsConfig;->IS_FDROID:Z

    if-eqz v1, :cond_1

    const-string v1, ".cbr"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    .line 195
    :cond_1
    invoke-static {}, Lorg/ebookdroid/BookType;->values()[Lorg/ebookdroid/BookType;

    move-result-object v1

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_5

    aget-object v4, v1, v3

    .line 196
    iget-object v4, v4, Lorg/ebookdroid/BookType;->extensions:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 197
    invoke-static {v5}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    goto :goto_1

    .line 200
    :cond_3
    invoke-virtual {p0, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_5
    return v0
.end method

.method public static varargs list([Ljava/lang/String;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 98
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/ebookdroid/BookType;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 35
    const-class v0, Lorg/ebookdroid/BookType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/ebookdroid/BookType;

    return-object p0
.end method

.method public static values()[Lorg/ebookdroid/BookType;
    .locals 1

    .line 35
    sget-object v0, Lorg/ebookdroid/BookType;->$VALUES:[Lorg/ebookdroid/BookType;

    invoke-virtual {v0}, [Lorg/ebookdroid/BookType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/ebookdroid/BookType;

    return-object v0
.end method


# virtual methods
.method public getExt()Ljava/lang/String;
    .locals 2

    .line 133
    iget-object v0, p0, Lorg/ebookdroid/BookType;->extensions:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getFirstMimeTime()Ljava/lang/String;
    .locals 2

    .line 181
    iget-object v0, p0, Lorg/ebookdroid/BookType;->mimeTypes:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public hasTitle()Z
    .locals 1

    .line 232
    iget-boolean v0, p0, Lorg/ebookdroid/BookType;->hasTitle:Z

    return v0
.end method

.method public is(Landroid/content/Intent;)Z
    .locals 0

    .line 138
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    const/4 p1, 0x0

    return p1
.end method

.method public is(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 123
    :cond_0
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 124
    iget-object v1, p0, Lorg/ebookdroid/BookType;->extensions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 125
    invoke-virtual {p1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "."

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".zip"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_2
    const/4 p1, 0x1

    return p1

    :cond_3
    return v0
.end method

.method public isTextFormat()Z
    .locals 1

    .line 235
    iget-boolean v0, p0, Lorg/ebookdroid/BookType;->isTextFormat:Z

    return v0
.end method
