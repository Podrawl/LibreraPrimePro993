.class public Lorg/zwobble/mammoth/internal/documents/ParagraphIndent;
.super Ljava/lang/Object;
.source "ParagraphIndent.java"


# instance fields
.field private final end:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final firstLine:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final hanging:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final start:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/documents/ParagraphIndent;->start:Ljava/util/Optional;

    .line 13
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/documents/ParagraphIndent;->end:Ljava/util/Optional;

    .line 14
    iput-object p3, p0, Lorg/zwobble/mammoth/internal/documents/ParagraphIndent;->firstLine:Ljava/util/Optional;

    .line 15
    iput-object p4, p0, Lorg/zwobble/mammoth/internal/documents/ParagraphIndent;->hanging:Ljava/util/Optional;

    return-void
.end method


# virtual methods
.method public getEnd()Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 23
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/ParagraphIndent;->end:Ljava/util/Optional;

    return-object v0
.end method

.method public getFirstLine()Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 27
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/ParagraphIndent;->firstLine:Ljava/util/Optional;

    return-object v0
.end method

.method public getHanging()Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 31
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/ParagraphIndent;->hanging:Ljava/util/Optional;

    return-object v0
.end method

.method public getStart()Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 19
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/ParagraphIndent;->start:Ljava/util/Optional;

    return-object v0
.end method
