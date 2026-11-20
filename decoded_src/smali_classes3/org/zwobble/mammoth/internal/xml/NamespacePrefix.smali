.class public Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;
.super Ljava/lang/Object;
.source "NamespacePrefix.java"


# instance fields
.field private final prefix:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final uri:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/util/Optional;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;->prefix:Ljava/util/Optional;

    .line 11
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;->uri:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getPrefix()Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 15
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;->prefix:Ljava/util/Optional;

    return-object v0
.end method

.method public getUri()Ljava/lang/String;
    .locals 1

    .line 19
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;->uri:Ljava/lang/String;

    return-object v0
.end method
