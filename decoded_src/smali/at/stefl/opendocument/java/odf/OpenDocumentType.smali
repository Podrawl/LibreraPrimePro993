.class public abstract enum Lat/stefl/opendocument/java/odf/OpenDocumentType;
.super Ljava/lang/Enum;
.source "OpenDocumentType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lat/stefl/opendocument/java/odf/OpenDocumentType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lat/stefl/opendocument/java/odf/OpenDocumentType;

.field private static final BY_CLASS_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "+",
            "Lat/stefl/opendocument/java/odf/OpenDocument;",
            ">;",
            "Lat/stefl/opendocument/java/odf/OpenDocumentType;",
            ">;"
        }
    .end annotation
.end field

.field private static final BY_EXTESNION:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lat/stefl/opendocument/java/odf/OpenDocumentType;",
            ">;"
        }
    .end annotation
.end field

.field private static final MIME_TYPE_PARENT:Ljava/lang/String; = "application/vnd.oasis.opendocument"

.field public static final enum PRESENTATION:Lat/stefl/opendocument/java/odf/OpenDocumentType;

.field public static final enum SPREADSHEET:Lat/stefl/opendocument/java/odf/OpenDocumentType;

.field public static final enum TEXT:Lat/stefl/opendocument/java/odf/OpenDocumentType;


# instance fields
.field private final documentClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Lat/stefl/opendocument/java/odf/OpenDocument;",
            ">;"
        }
    .end annotation
.end field

.field private final extensions:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mimeType:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lat/stefl/opendocument/java/odf/OpenDocumentType;
    .locals 3

    .line 13
    sget-object v0, Lat/stefl/opendocument/java/odf/OpenDocumentType;->TEXT:Lat/stefl/opendocument/java/odf/OpenDocumentType;

    sget-object v1, Lat/stefl/opendocument/java/odf/OpenDocumentType;->SPREADSHEET:Lat/stefl/opendocument/java/odf/OpenDocumentType;

    sget-object v2, Lat/stefl/opendocument/java/odf/OpenDocumentType;->PRESENTATION:Lat/stefl/opendocument/java/odf/OpenDocumentType;

    filled-new-array {v0, v1, v2}, [Lat/stefl/opendocument/java/odf/OpenDocumentType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 17

    .line 15
    new-instance v0, Lat/stefl/opendocument/java/odf/OpenDocumentType$1;

    const/4 v7, 0x2

    new-array v3, v7, [Ljava/lang/String;

    const-string v1, "odt"

    const/4 v8, 0x0

    aput-object v1, v3, v8

    const-string v1, "fodt"

    const/4 v9, 0x1

    aput-object v1, v3, v9

    const-class v5, Lat/stefl/opendocument/java/odf/OpenDocumentText;

    const/4 v6, 0x0

    const-string v1, "TEXT"

    const/4 v2, 0x0

    const-string v4, "application/vnd.oasis.opendocument.text"

    invoke-direct/range {v0 .. v6}, Lat/stefl/opendocument/java/odf/OpenDocumentType$1;-><init>(Ljava/lang/String;I[Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;Lat/stefl/opendocument/java/odf/OpenDocumentType-IA;)V

    sput-object v0, Lat/stefl/opendocument/java/odf/OpenDocumentType;->TEXT:Lat/stefl/opendocument/java/odf/OpenDocumentType;

    .line 22
    new-instance v10, Lat/stefl/opendocument/java/odf/OpenDocumentType$2;

    new-array v13, v7, [Ljava/lang/String;

    const-string v0, "ods"

    aput-object v0, v13, v8

    const-string v0, "fods"

    aput-object v0, v13, v9

    const-class v15, Lat/stefl/opendocument/java/odf/OpenDocumentSpreadsheet;

    const/16 v16, 0x0

    const-string v11, "SPREADSHEET"

    const/4 v12, 0x1

    const-string v14, "application/vnd.oasis.opendocument.spreadsheet"

    invoke-direct/range {v10 .. v16}, Lat/stefl/opendocument/java/odf/OpenDocumentType$2;-><init>(Ljava/lang/String;I[Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;Lat/stefl/opendocument/java/odf/OpenDocumentType-IA;)V

    sput-object v10, Lat/stefl/opendocument/java/odf/OpenDocumentType;->SPREADSHEET:Lat/stefl/opendocument/java/odf/OpenDocumentType;

    .line 30
    new-instance v0, Lat/stefl/opendocument/java/odf/OpenDocumentType$3;

    new-array v3, v7, [Ljava/lang/String;

    const-string v1, "odp"

    aput-object v1, v3, v8

    const-string v1, "fodp"

    aput-object v1, v3, v9

    const-class v5, Lat/stefl/opendocument/java/odf/OpenDocumentPresentation;

    const-string v1, "PRESENTATION"

    const/4 v2, 0x2

    const-string v4, "application/vnd.oasis.opendocument.presentation"

    invoke-direct/range {v0 .. v6}, Lat/stefl/opendocument/java/odf/OpenDocumentType$3;-><init>(Ljava/lang/String;I[Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;Lat/stefl/opendocument/java/odf/OpenDocumentType-IA;)V

    sput-object v0, Lat/stefl/opendocument/java/odf/OpenDocumentType;->PRESENTATION:Lat/stefl/opendocument/java/odf/OpenDocumentType;

    .line 13
    invoke-static {}, Lat/stefl/opendocument/java/odf/OpenDocumentType;->$values()[Lat/stefl/opendocument/java/odf/OpenDocumentType;

    move-result-object v0

    sput-object v0, Lat/stefl/opendocument/java/odf/OpenDocumentType;->$VALUES:[Lat/stefl/opendocument/java/odf/OpenDocumentType;

    .line 41
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lat/stefl/opendocument/java/odf/OpenDocumentType;->BY_CLASS_MAP:Ljava/util/Map;

    .line 42
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lat/stefl/opendocument/java/odf/OpenDocumentType;->BY_EXTESNION:Ljava/util/Map;

    .line 45
    invoke-static {}, Lat/stefl/opendocument/java/odf/OpenDocumentType;->values()[Lat/stefl/opendocument/java/odf/OpenDocumentType;

    move-result-object v0

    array-length v1, v0

    :goto_0
    if-ge v8, v1, :cond_2

    aget-object v2, v0, v8

    .line 46
    sget-object v3, Lat/stefl/opendocument/java/odf/OpenDocumentType;->BY_CLASS_MAP:Ljava/util/Map;

    iget-object v4, v2, Lat/stefl/opendocument/java/odf/OpenDocumentType;->documentClass:Ljava/lang/Class;

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    iget-object v3, v2, Lat/stefl/opendocument/java/odf/OpenDocumentType;->extensions:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 49
    sget-object v5, Lat/stefl/opendocument/java/odf/OpenDocumentType;->BY_EXTESNION:Ljava/util/Map;

    invoke-interface {v5, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_0

    goto :goto_1

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "extension was overwritten!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I[Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)V
    .locals 0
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

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "+",
            "Lat/stefl/opendocument/java/odf/OpenDocument;",
            ">;)V"
        }
    .end annotation

    .line 98
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 99
    new-instance p1, Ljava/util/LinkedHashSet;

    array-length p2, p3

    invoke-direct {p1, p2}, Ljava/util/LinkedHashSet;-><init>(I)V

    invoke-static {p1, p3}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lat/stefl/opendocument/java/odf/OpenDocumentType;->extensions:Ljava/util/Set;

    .line 101
    iput-object p4, p0, Lat/stefl/opendocument/java/odf/OpenDocumentType;->mimeType:Ljava/lang/String;

    .line 102
    iput-object p5, p0, Lat/stefl/opendocument/java/odf/OpenDocumentType;->documentClass:Ljava/lang/Class;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;I[Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;Lat/stefl/opendocument/java/odf/OpenDocumentType-IA;)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lat/stefl/opendocument/java/odf/OpenDocumentType;-><init>(Ljava/lang/String;I[Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)V

    return-void
.end method

.method public static getByClass(Ljava/lang/Class;)Lat/stefl/opendocument/java/odf/OpenDocumentType;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lat/stefl/opendocument/java/odf/OpenDocument;",
            ">;)",
            "Lat/stefl/opendocument/java/odf/OpenDocumentType;"
        }
    .end annotation

    .line 57
    sget-object v0, Lat/stefl/opendocument/java/odf/OpenDocumentType;->BY_CLASS_MAP:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lat/stefl/opendocument/java/odf/OpenDocumentType;

    return-object p0
.end method

.method public static getByExtension(Ljava/lang/String;)Lat/stefl/opendocument/java/odf/OpenDocumentType;
    .locals 1

    .line 76
    sget-object v0, Lat/stefl/opendocument/java/odf/OpenDocumentType;->BY_EXTESNION:Ljava/util/Map;

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lat/stefl/opendocument/java/odf/OpenDocumentType;

    return-object p0
.end method

.method public static getByMimeType(Ljava/lang/String;)Lat/stefl/opendocument/java/odf/OpenDocumentType;
    .locals 5

    .line 61
    invoke-static {p0}, Lat/stefl/opendocument/java/odf/OpenDocumentType;->isOpenDocumentFile(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 64
    invoke-static {}, Lat/stefl/opendocument/java/odf/OpenDocumentType;->values()[Lat/stefl/opendocument/java/odf/OpenDocumentType;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 65
    invoke-virtual {v3, p0}, Lat/stefl/opendocument/java/odf/OpenDocumentType;->validMimeType(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 68
    :cond_1
    new-instance v0, Lat/stefl/opendocument/java/odf/UnsupportedMimeTypeException;

    invoke-direct {v0, p0}, Lat/stefl/opendocument/java/odf/UnsupportedMimeTypeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 61
    :cond_2
    new-instance v0, Lat/stefl/opendocument/java/odf/IllegalMimeTypeException;

    invoke-direct {v0, p0}, Lat/stefl/opendocument/java/odf/IllegalMimeTypeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static getExtensions()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 86
    sget-object v0, Lat/stefl/opendocument/java/odf/OpenDocumentType;->BY_EXTESNION:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public static getExtensionsArray()[Ljava/lang/String;
    .locals 2

    .line 90
    sget-object v0, Lat/stefl/opendocument/java/odf/OpenDocumentType;->BY_EXTESNION:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {v1, v0}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method public static getSuitableDocument(Lat/stefl/opendocument/java/odf/OpenDocumentFile;)Lat/stefl/opendocument/java/odf/OpenDocument;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 81
    invoke-virtual {p0}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->getMimetype()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lat/stefl/opendocument/java/odf/OpenDocumentType;->getByMimeType(Ljava/lang/String;)Lat/stefl/opendocument/java/odf/OpenDocumentType;

    move-result-object v0

    invoke-virtual {v0, p0}, Lat/stefl/opendocument/java/odf/OpenDocumentType;->getDocument(Lat/stefl/opendocument/java/odf/OpenDocumentFile;)Lat/stefl/opendocument/java/odf/OpenDocument;

    move-result-object p0

    return-object p0
.end method

.method public static isOpenDocumentFile(Ljava/lang/String;)Z
    .locals 1

    .line 72
    const-string v0, "application/vnd.oasis.opendocument"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static valueOf(Ljava/lang/String;)Lat/stefl/opendocument/java/odf/OpenDocumentType;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 13
    const-class v0, Lat/stefl/opendocument/java/odf/OpenDocumentType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lat/stefl/opendocument/java/odf/OpenDocumentType;

    return-object p0
.end method

.method public static values()[Lat/stefl/opendocument/java/odf/OpenDocumentType;
    .locals 1

    .line 13
    sget-object v0, Lat/stefl/opendocument/java/odf/OpenDocumentType;->$VALUES:[Lat/stefl/opendocument/java/odf/OpenDocumentType;

    invoke-virtual {v0}, [Lat/stefl/opendocument/java/odf/OpenDocumentType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lat/stefl/opendocument/java/odf/OpenDocumentType;

    return-object v0
.end method


# virtual methods
.method abstract getDocument(Lat/stefl/opendocument/java/odf/OpenDocumentFile;)Lat/stefl/opendocument/java/odf/OpenDocument;
.end method

.method public getDocumentClass()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Lat/stefl/opendocument/java/odf/OpenDocument;",
            ">;"
        }
    .end annotation

    .line 114
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentType;->documentClass:Ljava/lang/Class;

    return-object v0
.end method

.method public getExtension()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 106
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentType;->extensions:Ljava/util/Set;

    return-object v0
.end method

.method public getMimeType()Ljava/lang/String;
    .locals 1

    .line 110
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentType;->mimeType:Ljava/lang/String;

    return-object v0
.end method

.method public validMimeType(Ljava/lang/String;)Z
    .locals 1

    .line 118
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentType;->mimeType:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
