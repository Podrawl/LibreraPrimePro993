.class Lorg/zwobble/mammoth/internal/util/Iterables$3;
.super Ljava/lang/Object;
.source "Iterables.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zwobble/mammoth/internal/util/Iterables;->lazyConcat(Ljava/lang/Iterable;Ljava/lang/Iterable;)Ljava/lang/Iterable;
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
.field final synthetic val$iterable1:Ljava/lang/Iterable;

.field final synthetic val$iterable2:Ljava/lang/Iterable;


# direct methods
.method constructor <init>(Ljava/lang/Iterable;Ljava/lang/Iterable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 77
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/util/Iterables$3;->val$iterable1:Ljava/lang/Iterable;

    iput-object p2, p0, Lorg/zwobble/mammoth/internal/util/Iterables$3;->val$iterable2:Ljava/lang/Iterable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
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

    .line 80
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/util/Iterables$3;->val$iterable1:Ljava/lang/Iterable;

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/util/Iterables;->stream(Ljava/lang/Iterable;)Ljava/util/stream/Stream;

    move-result-object v0

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/util/Iterables$3;->val$iterable2:Ljava/lang/Iterable;

    invoke-static {v1}, Lorg/zwobble/mammoth/internal/util/Iterables;->stream(Ljava/lang/Iterable;)Ljava/util/stream/Stream;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/stream/Stream;->concat(Ljava/util/stream/Stream;Ljava/util/stream/Stream;)Ljava/util/stream/Stream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/Stream;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method
