.class public final synthetic Lorg/zwobble/mammoth/internal/docx/NotesXmlReader$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;

.field public final synthetic f$1:Lorg/zwobble/mammoth/internal/xml/XmlElement;


# direct methods
.method public synthetic constructor <init>(Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;Lorg/zwobble/mammoth/internal/xml/XmlElement;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader$$ExternalSyntheticLambda2;->f$0:Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;

    iput-object p2, p0, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader$$ExternalSyntheticLambda2;->f$1:Lorg/zwobble/mammoth/internal/xml/XmlElement;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader$$ExternalSyntheticLambda2;->f$0:Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader$$ExternalSyntheticLambda2;->f$1:Lorg/zwobble/mammoth/internal/xml/XmlElement;

    check-cast p1, Ljava/util/List;

    invoke-virtual {v0, v1, p1}, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;->lambda$readNoteElement$1$org-zwobble-mammoth-internal-docx-NotesXmlReader(Lorg/zwobble/mammoth/internal/xml/XmlElement;Ljava/util/List;)Lorg/zwobble/mammoth/internal/documents/Note;

    move-result-object p1

    return-object p1
.end method
