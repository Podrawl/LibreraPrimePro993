.class public final synthetic Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/Notes;

    check-cast p1, Ljava/util/List;

    invoke-direct {v0, p1}, Lorg/zwobble/mammoth/internal/documents/Notes;-><init>(Ljava/util/List;)V

    return-object v0
.end method
