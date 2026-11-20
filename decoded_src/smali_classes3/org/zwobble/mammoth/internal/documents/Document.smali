.class public Lorg/zwobble/mammoth/internal/documents/Document;
.super Ljava/lang/Object;
.source "Document.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/documents/HasChildren;


# instance fields
.field private final children:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;"
        }
    .end annotation
.end field

.field private final comments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/Comment;",
            ">;"
        }
    .end annotation
.end field

.field private final notes:Lorg/zwobble/mammoth/internal/documents/Notes;


# direct methods
.method public constructor <init>(Ljava/util/List;Lorg/zwobble/mammoth/internal/documents/Notes;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;",
            "Lorg/zwobble/mammoth/internal/documents/Notes;",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/Comment;",
            ">;)V"
        }
    .end annotation

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/documents/Document;->children:Ljava/util/List;

    .line 12
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/documents/Document;->notes:Lorg/zwobble/mammoth/internal/documents/Notes;

    .line 13
    iput-object p3, p0, Lorg/zwobble/mammoth/internal/documents/Document;->comments:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getChildren()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;"
        }
    .end annotation

    .line 17
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/Document;->children:Ljava/util/List;

    return-object v0
.end method

.method public getComments()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/Comment;",
            ">;"
        }
    .end annotation

    .line 25
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/Document;->comments:Ljava/util/List;

    return-object v0
.end method

.method public getNotes()Lorg/zwobble/mammoth/internal/documents/Notes;
    .locals 1

    .line 21
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/Document;->notes:Lorg/zwobble/mammoth/internal/documents/Notes;

    return-object v0
.end method
