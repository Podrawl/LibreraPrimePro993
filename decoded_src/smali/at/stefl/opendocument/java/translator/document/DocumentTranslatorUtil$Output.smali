.class public Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;
.super Ljava/lang/Object;
.source "DocumentTranslatorUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Output"
.end annotation


# instance fields
.field private cache:Lat/stefl/opendocument/java/util/FileCache;

.field private count:I

.field private names:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private titles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private writer:Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;


# direct methods
.method static bridge synthetic -$$Nest$fgetcount(Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;)I
    .locals 0

    iget p0, p0, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->count:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetnames(Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->names:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettitles(Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->titles:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetwriter(Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;)Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;
    .locals 0

    iget-object p0, p0, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->writer:Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputcache(Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;Lat/stefl/opendocument/java/util/FileCache;)V
    .locals 0

    iput-object p1, p0, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->cache:Lat/stefl/opendocument/java/util/FileCache;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputcount(Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;I)V
    .locals 0

    iput p1, p0, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->count:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputnames(Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;Ljava/util/List;)V
    .locals 0

    iput-object p1, p0, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->names:Ljava/util/List;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputtitles(Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;Ljava/util/List;)V
    .locals 0

    iput-object p1, p0, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->titles:Ljava/util/List;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputwriter(Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;)V
    .locals 0

    iput-object p1, p0, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->writer:Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil-IA;)V
    .locals 0

    invoke-direct {p0}, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;-><init>()V

    return-void
.end method

.method public constructor <init>(Lat/stefl/opendocument/java/util/FileCache;Ljava/util/List;Ljava/util/List;[Lat/stefl/commons/lwxml/writer/LWXMLWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/opendocument/java/util/FileCache;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;[",
            "Lat/stefl/commons/lwxml/writer/LWXMLWriter;",
            ")V"
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 40
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    array-length v1, p4

    if-ne v0, v1, :cond_0

    .line 43
    iput-object p1, p0, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->cache:Lat/stefl/opendocument/java/util/FileCache;

    .line 44
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    iput p1, p0, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->count:I

    .line 45
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->names:Ljava/util/List;

    .line 46
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->titles:Ljava/util/List;

    .line 47
    new-instance p1, Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;

    invoke-direct {p1, p4}, Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;-><init>([Lat/stefl/commons/lwxml/writer/LWXMLWriter;)V

    iput-object p1, p0, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->writer:Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;

    return-void

    .line 41
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "different sizes"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 60
    iget v0, p0, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->count:I

    return v0
.end method

.method public getFileCache()Lat/stefl/opendocument/java/util/FileCache;
    .locals 1

    .line 56
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->cache:Lat/stefl/opendocument/java/util/FileCache;

    return-object v0
.end method

.method public getNames()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->names:Ljava/util/List;

    return-object v0
.end method

.method public getTitles()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 68
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->titles:Ljava/util/List;

    return-object v0
.end method

.method public getWriter()Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;
    .locals 1

    .line 72
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->writer:Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 52
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->names:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
