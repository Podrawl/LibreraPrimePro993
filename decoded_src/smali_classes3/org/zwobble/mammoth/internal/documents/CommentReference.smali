.class public Lorg/zwobble/mammoth/internal/documents/CommentReference;
.super Ljava/lang/Object;
.source "CommentReference.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/documents/DocumentElement;


# instance fields
.field private final commentId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/documents/CommentReference;->commentId:Ljava/lang/String;

    return-void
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

    .line 16
    invoke-interface {p1, p0, p2}, Lorg/zwobble/mammoth/internal/documents/DocumentElementVisitor;->visit(Lorg/zwobble/mammoth/internal/documents/CommentReference;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getCommentId()Ljava/lang/String;
    .locals 1

    .line 11
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/CommentReference;->commentId:Ljava/lang/String;

    return-object v0
.end method
