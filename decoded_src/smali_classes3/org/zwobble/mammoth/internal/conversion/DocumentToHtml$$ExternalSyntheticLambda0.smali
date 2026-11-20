.class public final synthetic Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/zwobble/mammoth/internal/documents/Document;


# direct methods
.method public synthetic constructor <init>(Lorg/zwobble/mammoth/internal/documents/Document;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$$ExternalSyntheticLambda0;->f$0:Lorg/zwobble/mammoth/internal/documents/Document;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$$ExternalSyntheticLambda0;->f$0:Lorg/zwobble/mammoth/internal/documents/Document;

    check-cast p1, Lorg/zwobble/mammoth/internal/documents/NoteReference;

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->lambda$findNotes$0(Lorg/zwobble/mammoth/internal/documents/Document;Lorg/zwobble/mammoth/internal/documents/NoteReference;)Lorg/zwobble/mammoth/internal/documents/Note;

    move-result-object p1

    return-object p1
.end method
