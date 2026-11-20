.class public interface abstract Lorg/zwobble/mammoth/internal/styles/HtmlPath;
.super Ljava/lang/Object;
.source "HtmlPath.java"


# static fields
.field public static final EMPTY:Lorg/zwobble/mammoth/internal/styles/HtmlPath;

.field public static final IGNORE:Lorg/zwobble/mammoth/internal/styles/HtmlPath;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 15
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/HtmlPathElements;

    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/zwobble/mammoth/internal/styles/HtmlPathElements;-><init>(Ljava/util/List;)V

    sput-object v0, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->EMPTY:Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    .line 16
    sget-object v0, Lorg/zwobble/mammoth/internal/styles/Ignore;->INSTANCE:Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    sput-object v0, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->IGNORE:Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    return-void
.end method

.method public static collapsibleElement(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/HtmlPath;
    .locals 1

    .line 32
    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Maps;->map()Ljava/util/Map;

    move-result-object v0

    invoke-static {p0, v0}, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->collapsibleElement(Ljava/lang/String;Ljava/util/Map;)Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    move-result-object p0

    return-object p0
.end method

.method public static collapsibleElement(Ljava/lang/String;Ljava/util/Map;)Lorg/zwobble/mammoth/internal/styles/HtmlPath;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;"
        }
    .end annotation

    .line 40
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0, p1}, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->collapsibleElement(Ljava/util/List;Ljava/util/Map;)Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    move-result-object p0

    return-object p0
.end method

.method public static collapsibleElement(Ljava/util/List;)Lorg/zwobble/mammoth/internal/styles/HtmlPath;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;"
        }
    .end annotation

    .line 36
    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Maps;->map()Ljava/util/Map;

    move-result-object v0

    invoke-static {p0, v0}, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->collapsibleElement(Ljava/util/List;Ljava/util/Map;)Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    move-result-object p0

    return-object p0
.end method

.method public static collapsibleElement(Ljava/util/List;Ljava/util/Map;)Lorg/zwobble/mammoth/internal/styles/HtmlPath;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;"
        }
    .end annotation

    .line 44
    new-instance v0, Lorg/zwobble/mammoth/internal/html/HtmlTag;

    const/4 v1, 0x1

    const-string v2, ""

    invoke-direct {v0, p0, p1, v1, v2}, Lorg/zwobble/mammoth/internal/html/HtmlTag;-><init>(Ljava/util/List;Ljava/util/Map;ZLjava/lang/String;)V

    .line 45
    new-instance p0, Lorg/zwobble/mammoth/internal/styles/HtmlPathElements;

    new-instance p1, Lorg/zwobble/mammoth/internal/styles/HtmlPathElement;

    invoke-direct {p1, v0}, Lorg/zwobble/mammoth/internal/styles/HtmlPathElement;-><init>(Lorg/zwobble/mammoth/internal/html/HtmlTag;)V

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/styles/HtmlPathElements;-><init>(Ljava/util/List;)V

    return-object p0
.end method

.method public static element(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/HtmlPath;
    .locals 1

    .line 23
    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Maps;->map()Ljava/util/Map;

    move-result-object v0

    invoke-static {p0, v0}, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->element(Ljava/lang/String;Ljava/util/Map;)Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    move-result-object p0

    return-object p0
.end method

.method public static element(Ljava/lang/String;Ljava/util/Map;)Lorg/zwobble/mammoth/internal/styles/HtmlPath;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;"
        }
    .end annotation

    .line 27
    new-instance v0, Lorg/zwobble/mammoth/internal/html/HtmlTag;

    invoke-static {p0}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    const/4 v1, 0x0

    const-string v2, ""

    invoke-direct {v0, p0, p1, v1, v2}, Lorg/zwobble/mammoth/internal/html/HtmlTag;-><init>(Ljava/util/List;Ljava/util/Map;ZLjava/lang/String;)V

    .line 28
    new-instance p0, Lorg/zwobble/mammoth/internal/styles/HtmlPathElements;

    new-instance p1, Lorg/zwobble/mammoth/internal/styles/HtmlPathElement;

    invoke-direct {p1, v0}, Lorg/zwobble/mammoth/internal/styles/HtmlPathElement;-><init>(Lorg/zwobble/mammoth/internal/html/HtmlTag;)V

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/styles/HtmlPathElements;-><init>(Ljava/util/List;)V

    return-object p0
.end method

.method public static varargs elements([Lorg/zwobble/mammoth/internal/styles/HtmlPathElement;)Lorg/zwobble/mammoth/internal/styles/HtmlPath;
    .locals 1

    .line 19
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/HtmlPathElements;

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/styles/HtmlPathElements;-><init>(Ljava/util/List;)V

    return-object v0
.end method


# virtual methods
.method public abstract wrap(Ljava/util/function/Supplier;)Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Supplier<",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;>;)",
            "Ljava/util/function/Supplier<",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;>;"
        }
    .end annotation
.end method
