.class public final synthetic Lorg/zwobble/mammoth/internal/docx/NotesXmlReader$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;


# direct methods
.method public synthetic constructor <init>(Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader$$ExternalSyntheticLambda0;->f$0:Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader$$ExternalSyntheticLambda0;->f$0:Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;

    check-cast p1, Lorg/zwobble/mammoth/internal/xml/XmlElement;

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;->$r8$lambda$E2pbXjVk8A8cPhRB1ndOLhWicm4(Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;Lorg/zwobble/mammoth/internal/xml/XmlElement;)Z

    move-result p1

    return p1
.end method
