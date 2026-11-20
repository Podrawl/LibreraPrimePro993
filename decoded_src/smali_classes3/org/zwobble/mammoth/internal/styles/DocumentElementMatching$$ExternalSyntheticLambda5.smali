.class public final synthetic Lorg/zwobble/mammoth/internal/styles/DocumentElementMatching$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Ljava/util/Optional;

.field public final synthetic f$1:Ljava/util/function/BiPredicate;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Optional;Ljava/util/function/BiPredicate;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/styles/DocumentElementMatching$$ExternalSyntheticLambda5;->f$0:Ljava/util/Optional;

    iput-object p2, p0, Lorg/zwobble/mammoth/internal/styles/DocumentElementMatching$$ExternalSyntheticLambda5;->f$1:Ljava/util/function/BiPredicate;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/DocumentElementMatching$$ExternalSyntheticLambda5;->f$0:Ljava/util/Optional;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/styles/DocumentElementMatching$$ExternalSyntheticLambda5;->f$1:Ljava/util/function/BiPredicate;

    invoke-static {v0, v1, p1}, Lorg/zwobble/mammoth/internal/styles/DocumentElementMatching;->lambda$matches$1(Ljava/util/Optional;Ljava/util/function/BiPredicate;Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
