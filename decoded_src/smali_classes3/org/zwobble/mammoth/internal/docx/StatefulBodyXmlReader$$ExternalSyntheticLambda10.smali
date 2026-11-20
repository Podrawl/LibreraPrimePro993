.class public final synthetic Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiFunction;


# instance fields
.field public final synthetic f$0:Lorg/zwobble/mammoth/internal/docx/Numbering;


# direct methods
.method public synthetic constructor <init>(Lorg/zwobble/mammoth/internal/docx/Numbering;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda10;->f$0:Lorg/zwobble/mammoth/internal/docx/Numbering;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda10;->f$0:Lorg/zwobble/mammoth/internal/docx/Numbering;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {v0, p1, p2}, Lorg/zwobble/mammoth/internal/docx/Numbering;->findLevel(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method
