.class public Lorg/zwobble/mammoth/internal/styles/HtmlPathElements;
.super Ljava/lang/Object;
.source "HtmlPathElements.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/styles/HtmlPath;


# instance fields
.field private final elements:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPathElement;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPathElement;",
            ">;)V"
        }
    .end annotation

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/styles/HtmlPathElements;->elements:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public wrap(Ljava/util/function/Supplier;)Ljava/util/function/Supplier;
    .locals 2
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

    .line 19
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/HtmlPathElements;->elements:Ljava/util/List;

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/util/Lists;->reversed(Ljava/util/List;)Ljava/lang/Iterable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zwobble/mammoth/internal/styles/HtmlPathElement;

    .line 20
    invoke-virtual {v1, p1}, Lorg/zwobble/mammoth/internal/styles/HtmlPathElement;->wrap(Ljava/util/function/Supplier;)Ljava/util/function/Supplier;

    move-result-object p1

    goto :goto_0

    :cond_0
    return-object p1
.end method
