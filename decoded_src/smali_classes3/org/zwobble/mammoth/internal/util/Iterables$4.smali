.class Lorg/zwobble/mammoth/internal/util/Iterables$4;
.super Ljava/lang/Object;
.source "Iterables.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zwobble/mammoth/internal/util/Iterables;->lazyFlatten(Ljava/lang/Iterable;)Ljava/lang/Iterable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic val$iterables:Ljava/lang/Iterable;


# direct methods
.method constructor <init>(Ljava/lang/Iterable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 86
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/util/Iterables$4;->val$iterables:Ljava/lang/Iterable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$iterator$0(Ljava/lang/Iterable;)Ljava/util/stream/Stream;
    .locals 0

    .line 90
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/util/Iterables;->stream(Ljava/lang/Iterable;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 89
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/util/Iterables$4;->val$iterables:Ljava/lang/Iterable;

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/util/Iterables;->stream(Ljava/lang/Iterable;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lorg/zwobble/mammoth/internal/util/Iterables$4$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/zwobble/mammoth/internal/util/Iterables$4$$ExternalSyntheticLambda0;-><init>()V

    .line 90
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 91
    invoke-interface {v0}, Ljava/util/stream/Stream;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method
