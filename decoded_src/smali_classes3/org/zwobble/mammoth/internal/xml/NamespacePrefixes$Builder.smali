.class public Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;
.super Ljava/lang/Object;
.source "NamespacePrefixes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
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
.method public constructor <init>()V
    .locals 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;->uriToPrefix:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public build()Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;
    .locals 2

    .line 31
    new-instance v0, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;->uriToPrefix:Ljava/util/Map;

    invoke-direct {v0, v1}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;-><init>(Ljava/util/Map;)V

    return-object v0
.end method

.method public defaultPrefix(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;
    .locals 3

    .line 26
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;->uriToPrefix:Ljava/util/Map;

    new-instance v1, Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;

    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v2

    invoke-direct {v1, v2, p1}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;-><init>(Ljava/util/Optional;Ljava/lang/String;)V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public put(Ljava/lang/String;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;
    .locals 2

    .line 21
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;->uriToPrefix:Ljava/util/Map;

    new-instance v1, Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;

    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    invoke-direct {v1, p1, p2}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;-><init>(Ljava/util/Optional;Ljava/lang/String;)V

    invoke-interface {v0, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method
