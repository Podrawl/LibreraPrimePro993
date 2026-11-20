.class public final synthetic Lorg/zwobble/mammoth/internal/styles/StyleMap$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lorg/zwobble/mammoth/internal/documents/Table;


# direct methods
.method public synthetic constructor <init>(Lorg/zwobble/mammoth/internal/documents/Table;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap$$ExternalSyntheticLambda3;->f$0:Lorg/zwobble/mammoth/internal/documents/Table;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap$$ExternalSyntheticLambda3;->f$0:Lorg/zwobble/mammoth/internal/documents/Table;

    check-cast p1, Lorg/zwobble/mammoth/internal/styles/StyleMapping;

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/styles/StyleMap;->lambda$getTableHtmlPath$2(Lorg/zwobble/mammoth/internal/documents/Table;Lorg/zwobble/mammoth/internal/styles/StyleMapping;)Z

    move-result p1

    return p1
.end method
