.class public final synthetic Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda29;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;


# direct methods
.method public synthetic constructor <init>(Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda29;->f$0:Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda29;->f$0:Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;

    check-cast p1, Ljava/util/List;

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->$r8$lambda$gaw6tOpSlD1BQIF_buZjLajvWwY(Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;Ljava/util/List;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1
.end method
