.class public final synthetic Lorg/zwobble/mammoth/internal/docx/CommentXmlReader$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/zwobble/mammoth/internal/docx/CommentXmlReader;


# direct methods
.method public synthetic constructor <init>(Lorg/zwobble/mammoth/internal/docx/CommentXmlReader;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/CommentXmlReader$$ExternalSyntheticLambda1;->f$0:Lorg/zwobble/mammoth/internal/docx/CommentXmlReader;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/CommentXmlReader$$ExternalSyntheticLambda1;->f$0:Lorg/zwobble/mammoth/internal/docx/CommentXmlReader;

    check-cast p1, Lorg/zwobble/mammoth/internal/xml/XmlElement;

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/docx/CommentXmlReader;->$r8$lambda$5j6XSTvmtnEt7po72ajBOE2U5ew(Lorg/zwobble/mammoth/internal/docx/CommentXmlReader;Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    return-object p1
.end method
