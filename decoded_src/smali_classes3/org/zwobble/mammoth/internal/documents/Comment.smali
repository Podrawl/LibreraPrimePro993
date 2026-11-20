.class public Lorg/zwobble/mammoth/internal/documents/Comment;
.super Ljava/lang/Object;
.source "Comment.java"


# instance fields
.field private final authorInitials:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final authorName:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final body:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;"
        }
    .end annotation
.end field

.field private final commentId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/List;Ljava/util/Optional;Ljava/util/Optional;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/documents/Comment;->commentId:Ljava/lang/String;

    .line 14
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/documents/Comment;->body:Ljava/util/List;

    .line 15
    iput-object p3, p0, Lorg/zwobble/mammoth/internal/documents/Comment;->authorName:Ljava/util/Optional;

    .line 16
    iput-object p4, p0, Lorg/zwobble/mammoth/internal/documents/Comment;->authorInitials:Ljava/util/Optional;

    return-void
.end method


# virtual methods
.method public getAuthorInitials()Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 28
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/Comment;->authorInitials:Ljava/util/Optional;

    return-object v0
.end method

.method public getAuthorName()Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 32
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/Comment;->authorName:Ljava/util/Optional;

    return-object v0
.end method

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

    .line 24
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/Comment;->body:Ljava/util/List;

    return-object v0
.end method

.method public getCommentId()Ljava/lang/String;
    .locals 1

    .line 20
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/Comment;->commentId:Ljava/lang/String;

    return-object v0
.end method
