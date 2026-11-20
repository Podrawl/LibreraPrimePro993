.class public Lorg/zwobble/mammoth/internal/styles/TableMatcher;
.super Ljava/lang/Object;
.source "TableMatcher.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/styles/DocumentElementMatcher;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/zwobble/mammoth/internal/styles/DocumentElementMatcher<",
        "Lorg/zwobble/mammoth/internal/documents/Table;",
        ">;"
    }
.end annotation


# static fields
.field public static final ANY:Lorg/zwobble/mammoth/internal/styles/TableMatcher;


# instance fields
.field private final styleId:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final styleName:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/StringMatcher;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 8
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/TableMatcher;

    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v1

    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/zwobble/mammoth/internal/styles/TableMatcher;-><init>(Ljava/util/Optional;Ljava/util/Optional;)V

    sput-object v0, Lorg/zwobble/mammoth/internal/styles/TableMatcher;->ANY:Lorg/zwobble/mammoth/internal/styles/TableMatcher;

    return-void
.end method

.method public constructor <init>(Ljava/util/Optional;Ljava/util/Optional;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/StringMatcher;",
            ">;)V"
        }
    .end annotation

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/styles/TableMatcher;->styleId:Ljava/util/Optional;

    .line 23
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/styles/TableMatcher;->styleName:Ljava/util/Optional;

    return-void
.end method

.method public static styleId(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/TableMatcher;
    .locals 2

    .line 11
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/TableMatcher;

    invoke-static {p0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lorg/zwobble/mammoth/internal/styles/TableMatcher;-><init>(Ljava/util/Optional;Ljava/util/Optional;)V

    return-object v0
.end method

.method public static styleName(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/TableMatcher;
    .locals 3

    .line 15
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/TableMatcher;

    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v1

    new-instance v2, Lorg/zwobble/mammoth/internal/styles/EqualToStringMatcher;

    invoke-direct {v2, p0}, Lorg/zwobble/mammoth/internal/styles/EqualToStringMatcher;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lorg/zwobble/mammoth/internal/styles/TableMatcher;-><init>(Ljava/util/Optional;Ljava/util/Optional;)V

    return-object v0
.end method


# virtual methods
.method public bridge synthetic matches(Ljava/lang/Object;)Z
    .locals 0

    .line 7
    check-cast p1, Lorg/zwobble/mammoth/internal/documents/Table;

    invoke-virtual {p0, p1}, Lorg/zwobble/mammoth/internal/styles/TableMatcher;->matches(Lorg/zwobble/mammoth/internal/documents/Table;)Z

    move-result p1

    return p1
.end method

.method public matches(Lorg/zwobble/mammoth/internal/documents/Table;)Z
    .locals 2

    .line 28
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/TableMatcher;->styleId:Ljava/util/Optional;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/styles/TableMatcher;->styleName:Ljava/util/Optional;

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Table;->getStyle()Ljava/util/Optional;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lorg/zwobble/mammoth/internal/styles/DocumentElementMatching;->matchesStyle(Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;)Z

    move-result p1

    return p1
.end method
