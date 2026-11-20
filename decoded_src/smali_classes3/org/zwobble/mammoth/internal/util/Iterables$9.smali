.class Lorg/zwobble/mammoth/internal/util/Iterables$9;
.super Ljava/lang/Object;
.source "Iterables.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zwobble/mammoth/internal/util/Iterables;->intRange(II)Ljava/lang/Iterable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$end:I

.field final synthetic val$start:I


# direct methods
.method constructor <init>(II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 169
    iput p1, p0, Lorg/zwobble/mammoth/internal/util/Iterables$9;->val$start:I

    iput p2, p0, Lorg/zwobble/mammoth/internal/util/Iterables$9;->val$end:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 172
    new-instance v0, Lorg/zwobble/mammoth/internal/util/Iterables$9$1;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/util/Iterables$9$1;-><init>(Lorg/zwobble/mammoth/internal/util/Iterables$9;)V

    return-object v0
.end method
