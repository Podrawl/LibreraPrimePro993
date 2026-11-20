.class public Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;
.super Ljava/lang/Object;
.source "NamespacePrefixes.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;",
        ">;"
    }
.end annotation


# instance fields
.field private final uriToPrefix:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;",
            ">;)V"
        }
    .end annotation

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;->uriToPrefix:Ljava/util/Map;

    return-void
.end method

.method public static builder()Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;
    .locals 1

    .line 14
    new-instance v0, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;-><init>()V

    return-object v0
.end method

.method static synthetic lambda$lookupPrefix$0(Ljava/util/Optional;Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;)Z
    .locals 0

    .line 54
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;->getPrefix()Ljava/util/Optional;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/util/Optional;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private lookupPrefix(Ljava/util/Optional;)Ljava/util/Optional;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;",
            ">;"
        }
    .end annotation

    .line 54
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;->uriToPrefix:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    new-instance v1, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$$ExternalSyntheticLambda0;-><init>(Ljava/util/Optional;)V

    invoke-static {v0, v1}, Lorg/zwobble/mammoth/internal/util/Iterables;->tryFind(Ljava/lang/Iterable;Ljava/util/function/Predicate;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public defaultNamespace()Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;",
            ">;"
        }
    .end annotation

    .line 50
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;->lookupPrefix(Ljava/util/Optional;)Ljava/util/Optional;

    move-result-object v0

    return-object v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;",
            ">;"
        }
    .end annotation

    .line 59
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;->uriToPrefix:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public lookupPrefix(Ljava/lang/String;)Ljava/util/Optional;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;",
            ">;"
        }
    .end annotation

    .line 46
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;->lookupPrefix(Ljava/util/Optional;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method

.method public lookupUri(Ljava/lang/String;)Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;",
            ">;"
        }
    .end annotation

    .line 42
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;->uriToPrefix:Ljava/util/Map;

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/util/Maps;->lookup(Ljava/util/Map;Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method
