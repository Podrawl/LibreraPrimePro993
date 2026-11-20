.class public Lorg/zwobble/mammoth/internal/documents/NoteReference;
.super Ljava/lang/Object;
.source "NoteReference.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/documents/DocumentElement;


# instance fields
.field private final noteId:Ljava/lang/String;

.field private final noteType:Lorg/zwobble/mammoth/internal/documents/NoteType;


# direct methods
.method public constructor <init>(Lorg/zwobble/mammoth/internal/documents/NoteType;Ljava/lang/String;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/documents/NoteReference;->noteType:Lorg/zwobble/mammoth/internal/documents/NoteType;

    .line 17
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/documents/NoteReference;->noteId:Ljava/lang/String;

    return-void
.end method

.method public static endnoteReference(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/documents/NoteReference;
    .locals 2

    .line 9
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/NoteReference;

    sget-object v1, Lorg/zwobble/mammoth/internal/documents/NoteType;->ENDNOTE:Lorg/zwobble/mammoth/internal/documents/NoteType;

    invoke-direct {v0, v1, p0}, Lorg/zwobble/mammoth/internal/documents/NoteReference;-><init>(Lorg/zwobble/mammoth/internal/documents/NoteType;Ljava/lang/String;)V

    return-object v0
.end method

.method public static footnoteReference(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/documents/NoteReference;
    .locals 2

    .line 5
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/NoteReference;

    sget-object v1, Lorg/zwobble/mammoth/internal/documents/NoteType;->FOOTNOTE:Lorg/zwobble/mammoth/internal/documents/NoteType;

    invoke-direct {v0, v1, p0}, Lorg/zwobble/mammoth/internal/documents/NoteReference;-><init>(Lorg/zwobble/mammoth/internal/documents/NoteType;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public accept(Lorg/zwobble/mammoth/internal/documents/DocumentElementVisitor;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "U:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElementVisitor<",
            "TT;TU;>;TU;)TT;"
        }
    .end annotation

    .line 30
    invoke-interface {p1, p0, p2}, Lorg/zwobble/mammoth/internal/documents/DocumentElementVisitor;->visit(Lorg/zwobble/mammoth/internal/documents/NoteReference;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getNoteId()Ljava/lang/String;
    .locals 1

    .line 25
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/NoteReference;->noteId:Ljava/lang/String;

    return-object v0
.end method

.method public getNoteType()Lorg/zwobble/mammoth/internal/documents/NoteType;
    .locals 1

    .line 21
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/NoteReference;->noteType:Lorg/zwobble/mammoth/internal/documents/NoteType;

    return-object v0
.end method
