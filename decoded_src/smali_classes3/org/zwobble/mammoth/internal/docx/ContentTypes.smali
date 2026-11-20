.class public Lorg/zwobble/mammoth/internal/docx/ContentTypes;
.super Ljava/lang/Object;
.source "ContentTypes.java"


# static fields
.field public static final DEFAULT:Lorg/zwobble/mammoth/internal/docx/ContentTypes;

.field private static final imageExtensions:Ljava/util/Map;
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
.field private final extensionDefaults:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final overrides:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 13
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/ContentTypes;

    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Maps;->map()Ljava/util/Map;

    move-result-object v1

    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Maps;->map()Ljava/util/Map;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/zwobble/mammoth/internal/docx/ContentTypes;-><init>(Ljava/util/Map;Ljava/util/Map;)V

    sput-object v0, Lorg/zwobble/mammoth/internal/docx/ContentTypes;->DEFAULT:Lorg/zwobble/mammoth/internal/docx/ContentTypes;

    .line 15
    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Maps;->builder()Lorg/zwobble/mammoth/internal/util/Maps$Builder;

    move-result-object v0

    const-string v1, "png"

    .line 16
    invoke-virtual {v0, v1, v1}, Lorg/zwobble/mammoth/internal/util/Maps$Builder;->put(Ljava/lang/Object;Ljava/lang/Object;)Lorg/zwobble/mammoth/internal/util/Maps$Builder;

    move-result-object v0

    const-string v1, "gif"

    .line 17
    invoke-virtual {v0, v1, v1}, Lorg/zwobble/mammoth/internal/util/Maps$Builder;->put(Ljava/lang/Object;Ljava/lang/Object;)Lorg/zwobble/mammoth/internal/util/Maps$Builder;

    move-result-object v0

    .line 18
    const-string v1, "jpeg"

    invoke-virtual {v0, v1, v1}, Lorg/zwobble/mammoth/internal/util/Maps$Builder;->put(Ljava/lang/Object;Ljava/lang/Object;)Lorg/zwobble/mammoth/internal/util/Maps$Builder;

    move-result-object v0

    const-string v2, "jpg"

    .line 19
    invoke-virtual {v0, v2, v1}, Lorg/zwobble/mammoth/internal/util/Maps$Builder;->put(Ljava/lang/Object;Ljava/lang/Object;)Lorg/zwobble/mammoth/internal/util/Maps$Builder;

    move-result-object v0

    const-string v1, "bmp"

    .line 20
    invoke-virtual {v0, v1, v1}, Lorg/zwobble/mammoth/internal/util/Maps$Builder;->put(Ljava/lang/Object;Ljava/lang/Object;)Lorg/zwobble/mammoth/internal/util/Maps$Builder;

    move-result-object v0

    .line 21
    const-string v1, "tif"

    const-string v2, "tiff"

    invoke-virtual {v0, v1, v2}, Lorg/zwobble/mammoth/internal/util/Maps$Builder;->put(Ljava/lang/Object;Ljava/lang/Object;)Lorg/zwobble/mammoth/internal/util/Maps$Builder;

    move-result-object v0

    .line 22
    invoke-virtual {v0, v2, v2}, Lorg/zwobble/mammoth/internal/util/Maps$Builder;->put(Ljava/lang/Object;Ljava/lang/Object;)Lorg/zwobble/mammoth/internal/util/Maps$Builder;

    move-result-object v0

    .line 23
    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/util/Maps$Builder;->build()Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lorg/zwobble/mammoth/internal/docx/ContentTypes;->imageExtensions:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Ljava/util/Map;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/ContentTypes;->extensionDefaults:Ljava/util/Map;

    .line 30
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/docx/ContentTypes;->overrides:Ljava/util/Map;

    return-void
.end method

.method static synthetic lambda$findContentType$0(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 42
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "image/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public findContentType(Ljava/lang/String;)Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 34
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/ContentTypes;->overrides:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 35
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/ContentTypes;->overrides:Ljava/util/Map;

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/util/Maps;->lookup(Ljava/util/Map;Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    return-object p1

    .line 37
    :cond_0
    invoke-static {p1}, Lorg/zwobble/mammoth/internal/util/Paths;->getExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 38
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/ContentTypes;->extensionDefaults:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 39
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/ContentTypes;->extensionDefaults:Ljava/util/Map;

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/util/Maps;->lookup(Ljava/util/Map;Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    return-object p1

    .line 41
    :cond_1
    sget-object v0, Lorg/zwobble/mammoth/internal/docx/ContentTypes;->imageExtensions:Ljava/util/Map;

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/util/Maps;->lookup(Ljava/util/Map;Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/ContentTypes$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/docx/ContentTypes$$ExternalSyntheticLambda0;-><init>()V

    .line 42
    invoke-virtual {p1, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method
