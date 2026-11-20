.class public Lorg/zwobble/mammoth/internal/docx/Numbering$Num;
.super Ljava/lang/Object;
.source "Numbering.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zwobble/mammoth/internal/docx/Numbering;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Num"
.end annotation


# instance fields
.field private final abstractNumId:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Optional;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/Numbering$Num;->abstractNumId:Ljava/util/Optional;

    return-void
.end method

.method static synthetic access$200(Lorg/zwobble/mammoth/internal/docx/Numbering$Num;)Ljava/util/Optional;
    .locals 0

    .line 48
    iget-object p0, p0, Lorg/zwobble/mammoth/internal/docx/Numbering$Num;->abstractNumId:Ljava/util/Optional;

    return-object p0
.end method
