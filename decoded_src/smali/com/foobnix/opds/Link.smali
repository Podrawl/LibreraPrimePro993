.class public Lcom/foobnix/opds/Link;
.super Ljava/lang/Object;
.source "Link.java"


# static fields
.field public static final APPLICATION_ATOM_XML:Ljava/lang/String; = "application/atom+xml"

.field public static final APPLICATION_ATOM_XML2:Ljava/lang/String; = "atom/atom+xml"

.field public static final APPLICATION_ATOM_XML_PROFILE:Ljava/lang/String; = "application/atom+xml;profile"

.field public static final APPLICATION_ATOM_XML_SUBLINE:Ljava/lang/String; = "application/atom+xml;subline"

.field public static final DISABLED:Ljava/lang/String; = "disabled/"

.field public static final REL_THUMBNAIL1:Ljava/lang/String; = "http://opds-spec.org/image/thumbnail"

.field public static final REL_THUMBNAIL2:Ljava/lang/String; = "http://opds-spec.org/thumbnail"

.field public static final TYPE_LOGO:Ljava/lang/String; = "MY_LOGO"

.field public static final WEB_LINK:Ljava/lang/String; = "text/html"

.field static map:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public author:Ljava/lang/String;

.field public filePath:Ljava/lang/String;

.field public href:Ljava/lang/String;

.field public parentTitle:Ljava/lang/String;

.field public rel:Ljava/lang/String;

.field public title:Ljava/lang/String;

.field public type:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 23
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 4

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    const-string v0, ""

    iput-object v0, p0, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    .line 33
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "text/html"

    const-string/jumbo v2, "web"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "text/download"

    const-string v2, "txt"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "text/fb2+xml"

    const-string v2, "fb2"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/rtf"

    const-string v3, "rtf"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/msword"

    const-string v3, "doc"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/doc"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/docx"

    const-string v3, "docx"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/pdf"

    const-string v3, "pdf"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/pdb"

    const-string v3, "pdb"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/djvu"

    const-string v3, "djvu"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/epub+zip"

    const-string v3, "epub"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/epub"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/fb-ebook"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/fb2+xml"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/fb-ebook+zip"

    const-string v2, "fb2.zip"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/x-sony-bbeb"

    const-string v2, "lrf"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/x-mobipocket-ebook"

    const-string v2, "mobi"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/x-mobi8-ebook"

    const-string v2, "azw3"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/vnd.amazon.mobi8-ebook"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "text/x-markdown"

    const-string v2, "md"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    const-string v0, "application/atom+xml"

    iput-object v0, p0, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    .line 57
    iput-object p1, p0, Lcom/foobnix/opds/Link;->href:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    const-string v0, ""

    iput-object v0, p0, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    .line 33
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "text/html"

    const-string/jumbo v2, "web"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "text/download"

    const-string v2, "txt"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "text/fb2+xml"

    const-string v2, "fb2"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/rtf"

    const-string v3, "rtf"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/msword"

    const-string v3, "doc"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/doc"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/docx"

    const-string v3, "docx"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/pdf"

    const-string v3, "pdf"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/pdb"

    const-string v3, "pdb"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/djvu"

    const-string v3, "djvu"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/epub+zip"

    const-string v3, "epub"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/epub"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/fb-ebook"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/fb2+xml"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/fb-ebook+zip"

    const-string v2, "fb2.zip"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/x-sony-bbeb"

    const-string v2, "lrf"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/x-mobipocket-ebook"

    const-string v2, "mobi"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/x-mobi8-ebook"

    const-string v2, "azw3"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/vnd.amazon.mobi8-ebook"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "text/x-markdown"

    const-string v2, "md"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    iput-object p2, p0, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    .line 62
    iput-object p1, p0, Lcom/foobnix/opds/Link;->href:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    const-string v0, ""

    iput-object v0, p0, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    .line 33
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "text/html"

    const-string/jumbo v2, "web"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "text/download"

    const-string v2, "txt"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "text/fb2+xml"

    const-string v2, "fb2"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/rtf"

    const-string v3, "rtf"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/msword"

    const-string v3, "doc"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/doc"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/docx"

    const-string v3, "docx"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/pdf"

    const-string v3, "pdf"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/pdb"

    const-string v3, "pdb"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/djvu"

    const-string v3, "djvu"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/epub+zip"

    const-string v3, "epub"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/epub"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/fb-ebook"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/fb2+xml"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/fb-ebook+zip"

    const-string v2, "fb2.zip"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/x-sony-bbeb"

    const-string v2, "lrf"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/x-mobipocket-ebook"

    const-string v2, "mobi"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/x-mobi8-ebook"

    const-string v2, "azw3"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/vnd.amazon.mobi8-ebook"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "text/x-markdown"

    const-string v2, "md"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    iput-object p2, p0, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    .line 67
    iput-object p1, p0, Lcom/foobnix/opds/Link;->href:Ljava/lang/String;

    .line 68
    iput-object p3, p0, Lcom/foobnix/opds/Link;->title:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 4

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    const-string v0, ""

    iput-object v0, p0, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    .line 33
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "text/html"

    const-string/jumbo v2, "web"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "text/download"

    const-string v2, "txt"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "text/fb2+xml"

    const-string v2, "fb2"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/rtf"

    const-string v3, "rtf"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/msword"

    const-string v3, "doc"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/doc"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/docx"

    const-string v3, "docx"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/pdf"

    const-string v3, "pdf"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/pdb"

    const-string v3, "pdb"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/djvu"

    const-string v3, "djvu"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/epub+zip"

    const-string v3, "epub"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/epub"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/fb-ebook"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/fb2+xml"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/fb-ebook+zip"

    const-string v2, "fb2.zip"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/x-sony-bbeb"

    const-string v2, "lrf"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/x-mobipocket-ebook"

    const-string v2, "mobi"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/x-mobi8-ebook"

    const-string v2, "azw3"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "application/vnd.amazon.mobi8-ebook"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    const-string v1, "text/x-markdown"

    const-string v2, "md"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    const-string v0, "href"

    const/4 v1, 0x0

    invoke-interface {p1, v1, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/opds/Link;->href:Ljava/lang/String;

    .line 73
    const-string v0, "rel"

    invoke-interface {p1, v1, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/opds/Link;->rel:Ljava/lang/String;

    .line 74
    const-string v0, "type"

    invoke-interface {p1, v1, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    .line 75
    const-string v0, "title"

    invoke-interface {p1, v1, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/opds/Link;->title:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getDownloadDisplayFormat()Ljava/lang/String;
    .locals 5

    .line 104
    iget-object v0, p0, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 107
    :cond_0
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 108
    iget-object v3, p0, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 109
    sget-object v0, Lcom/foobnix/opds/Link;->map:Ljava/util/Map;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0

    .line 112
    :cond_2
    iget-object v0, p0, Lcom/foobnix/opds/Link;->href:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 113
    invoke-static {v0}, Lorg/ebookdroid/BookType;->isSupportedExtByPath(Ljava/lang/String;)Z

    move-result v2

    const-string v3, ""

    const-string v4, "."

    if-eqz v2, :cond_3

    .line 114
    invoke-virtual {v0, v4, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 116
    :cond_3
    iget-object v0, p0, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->getExtByMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 117
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    return-object v0

    .line 120
    :cond_4
    iget-object v0, p0, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    const-string v2, "application/"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 121
    iget-object v0, p0, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "+"

    invoke-virtual {v0, v1, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_5
    return-object v1
.end method

.method public getDownloadName()Ljava/lang/String;
    .locals 5

    .line 130
    iget-object v0, p0, Lcom/foobnix/opds/Link;->parentTitle:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 131
    const-string v0, ""

    return-object v0

    .line 133
    :cond_0
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->fixFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 134
    invoke-virtual {p0}, Lcom/foobnix/opds/Link;->getDownloadDisplayFormat()Ljava/lang/String;

    move-result-object v1

    .line 137
    const-string v2, "."

    if-eqz v1, :cond_1

    .line 138
    const-string/jumbo v3, "x-cbz"

    const-string v4, "cbz"

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v3, "x-cbr"

    const-string v4, "cbr"

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 139
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 141
    :cond_1
    iget-object v1, p0, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    if-nez v1, :cond_2

    return-object v0

    .line 145
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    const-string v3, "application/"

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "+"

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isDisabled()Z
    .locals 2

    .line 92
    iget-object v0, p0, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    const-string v1, "disabled/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    const-string v1, "image/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public isImageLink()Z
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->isImageMime(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public isOpdsLink()Z
    .locals 2

    .line 88
    iget-object v0, p0, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    if-eqz v0, :cond_1

    const-string v1, "application/atom+xml"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    const-string v1, "atom/atom+xml"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public isSearchLink()Z
    .locals 2

    .line 83
    const-string v0, "search"

    iget-object v1, p0, Lcom/foobnix/opds/Link;->rel:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "application/atom+xml"

    iget-object v1, p0, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isThumbnail()Z
    .locals 2

    .line 79
    iget-object v0, p0, Lcom/foobnix/opds/Link;->rel:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v1, "thumbnail"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->isImageMime(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isWebLink()Z
    .locals 2

    .line 100
    const-string v0, "text/html"

    iget-object v1, p0, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
