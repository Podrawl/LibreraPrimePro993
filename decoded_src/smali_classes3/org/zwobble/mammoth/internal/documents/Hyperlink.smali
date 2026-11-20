.class public Lorg/zwobble/mammoth/internal/documents/Hyperlink;
.super Ljava/lang/Object;
.source "Hyperlink.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/documents/DocumentElement;
.implements Lorg/zwobble/mammoth/internal/documents/HasChildren;


# instance fields
.field private final anchor:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final children:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;"
        }
    .end annotation
.end field

.field private final href:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final targetFrame:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;)V"
        }
    .end annotation

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/documents/Hyperlink;->href:Ljava/util/Optional;

    .line 22
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/documents/Hyperlink;->anchor:Ljava/util/Optional;

    .line 23
    iput-object p3, p0, Lorg/zwobble/mammoth/internal/documents/Hyperlink;->targetFrame:Ljava/util/Optional;

    .line 24
    iput-object p4, p0, Lorg/zwobble/mammoth/internal/documents/Hyperlink;->children:Ljava/util/List;

    return-void
.end method

.method public static anchor(Ljava/lang/String;Ljava/util/Optional;Ljava/util/List;)Lorg/zwobble/mammoth/internal/documents/Hyperlink;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/documents/Hyperlink;"
        }
    .end annotation

    .line 12
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/Hyperlink;

    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v1

    invoke-static {p0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    invoke-direct {v0, v1, p0, p1, p2}, Lorg/zwobble/mammoth/internal/documents/Hyperlink;-><init>(Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/List;)V

    return-object v0
.end method

.method public static href(Ljava/lang/String;Ljava/util/Optional;Ljava/util/List;)Lorg/zwobble/mammoth/internal/documents/Hyperlink;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/documents/Hyperlink;"
        }
    .end annotation

    .line 8
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/Hyperlink;

    invoke-static {p0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1, p2}, Lorg/zwobble/mammoth/internal/documents/Hyperlink;-><init>(Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/List;)V

    return-object v0
.end method


# virtual methods
.method public accept(Lorg/zwobble/mammoth/internal/documents/DocumentElementVisitor;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "U:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElementVisitor<",
            "TT;TU;>;TU;)TT;"
        }
    .end annotation

    .line 46
    invoke-interface {p1, p0, p2}, Lorg/zwobble/mammoth/internal/documents/DocumentElementVisitor;->visit(Lorg/zwobble/mammoth/internal/documents/Hyperlink;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getAnchor()Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 32
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/Hyperlink;->anchor:Ljava/util/Optional;

    return-object v0
.end method

.method public getChildren()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;"
        }
    .end annotation

    .line 41
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/Hyperlink;->children:Ljava/util/List;

    return-object v0
.end method

.method public getHref()Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 28
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/Hyperlink;->href:Ljava/util/Optional;

    return-object v0
.end method

.method public getTargetFrame()Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 36
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/Hyperlink;->targetFrame:Ljava/util/Optional;

    return-object v0
.end method
