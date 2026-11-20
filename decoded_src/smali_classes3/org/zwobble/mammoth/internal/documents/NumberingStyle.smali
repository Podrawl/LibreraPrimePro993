.class public Lorg/zwobble/mammoth/internal/documents/NumberingStyle;
.super Ljava/lang/Object;
.source "NumberingStyle.java"


# instance fields
.field private final numId:Ljava/util/Optional;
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

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/documents/NumberingStyle;->numId:Ljava/util/Optional;

    return-void
.end method


# virtual methods
.method public getNumId()Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 13
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/NumberingStyle;->numId:Ljava/util/Optional;

    return-object v0
.end method
