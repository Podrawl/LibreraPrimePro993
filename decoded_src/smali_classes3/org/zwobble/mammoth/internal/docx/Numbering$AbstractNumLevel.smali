.class public Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;
.super Ljava/lang/Object;
.source "Numbering.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zwobble/mammoth/internal/docx/Numbering;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AbstractNumLevel"
.end annotation


# instance fields
.field private final isOrdered:Z

.field private final levelIndex:Ljava/lang/String;

.field private final paragraphStyleId:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;ZLjava/util/Optional;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;->levelIndex:Ljava/lang/String;

    .line 39
    iput-boolean p2, p0, Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;->isOrdered:Z

    .line 40
    iput-object p3, p0, Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;->paragraphStyleId:Ljava/util/Optional;

    return-void
.end method

.method static synthetic access$300(Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;)Ljava/util/Optional;
    .locals 0

    .line 24
    iget-object p0, p0, Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;->paragraphStyleId:Ljava/util/Optional;

    return-object p0
.end method

.method public static ordered(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;
    .locals 3

    .line 26
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;

    const/4 v1, 0x1

    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v2

    invoke-direct {v0, p0, v1, v2}, Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;-><init>(Ljava/lang/String;ZLjava/util/Optional;)V

    return-object v0
.end method

.method public static unordered(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;
    .locals 3

    .line 30
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;

    const/4 v1, 0x0

    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v2

    invoke-direct {v0, p0, v1, v2}, Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;-><init>(Ljava/lang/String;ZLjava/util/Optional;)V

    return-object v0
.end method


# virtual methods
.method public toNumberingLevel()Lorg/zwobble/mammoth/internal/documents/NumberingLevel;
    .locals 3

    .line 44
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/NumberingLevel;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;->levelIndex:Ljava/lang/String;

    iget-boolean v2, p0, Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;->isOrdered:Z

    invoke-direct {v0, v1, v2}, Lorg/zwobble/mammoth/internal/documents/NumberingLevel;-><init>(Ljava/lang/String;Z)V

    return-object v0
.end method
