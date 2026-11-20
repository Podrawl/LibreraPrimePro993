.class public final synthetic Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/util/Optional;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Optional;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$$ExternalSyntheticLambda0;->f$0:Ljava/util/Optional;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$$ExternalSyntheticLambda0;->f$0:Ljava/util/Optional;

    check-cast p1, Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;->lambda$lookupPrefix$0(Ljava/util/Optional;Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;)Z

    move-result p1

    return p1
.end method
