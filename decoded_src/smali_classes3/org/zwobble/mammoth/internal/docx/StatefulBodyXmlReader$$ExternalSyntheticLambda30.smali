.class public final synthetic Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda30;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiFunction;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/Table;

    check-cast p1, Ljava/util/Optional;

    check-cast p2, Ljava/util/List;

    invoke-direct {v0, p1, p2}, Lorg/zwobble/mammoth/internal/documents/Table;-><init>(Ljava/util/Optional;Ljava/util/List;)V

    check-cast v0, Lorg/zwobble/mammoth/internal/documents/DocumentElement;

    return-object v0
.end method
