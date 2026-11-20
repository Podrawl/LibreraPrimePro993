.class public Lorg/zwobble/mammoth/internal/documents/Note;
.super Ljava/lang/Object;
.source "Note.java"


# instance fields
.field private final body:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;"
        }
    .end annotation
.end field

.field private final id:Ljava/lang/String;

.field private final noteType:Lorg/zwobble/mammoth/internal/documents/NoteType;


# direct methods
.method public constructor <init>(Lorg/zwobble/mammoth/internal/documents/NoteType;Ljava/lang/String;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/documents/NoteType;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;)V"
        }
    .end annotation

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/documents/Note;->noteType:Lorg/zwobble/mammoth/internal/documents/NoteType;

    .line 12
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/documents/Note;->id:Ljava/lang/String;

    .line 13
    iput-object p3, p0, Lorg/zwobble/mammoth/internal/documents/Note;->body:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getBody()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;"
        }
    .end annotation

    .line 25
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/Note;->body:Ljava/util/List;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 21
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/Note;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getNoteType()Lorg/zwobble/mammoth/internal/documents/NoteType;
    .locals 1

    .line 17
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/Note;->noteType:Lorg/zwobble/mammoth/internal/documents/NoteType;

    return-object v0
.end method
