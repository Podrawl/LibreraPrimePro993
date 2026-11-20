.class public Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNum;
.super Ljava/lang/Object;
.source "Numbering.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zwobble/mammoth/internal/docx/Numbering;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AbstractNum"
.end annotation


# instance fields
.field private final levels:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;",
            ">;"
        }
    .end annotation
.end field

.field private final numStyleLink:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Map;Ljava/util/Optional;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNumLevel;",
            ">;",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNum;->levels:Ljava/util/Map;

    .line 20
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNum;->numStyleLink:Ljava/util/Optional;

    return-void
.end method

.method static synthetic access$000(Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNum;)Ljava/util/Optional;
    .locals 0

    .line 14
    iget-object p0, p0, Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNum;->numStyleLink:Ljava/util/Optional;

    return-object p0
.end method

.method static synthetic access$100(Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNum;)Ljava/util/Map;
    .locals 0

    .line 14
    iget-object p0, p0, Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNum;->levels:Ljava/util/Map;

    return-object p0
.end method
