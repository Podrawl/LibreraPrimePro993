.class Lorg/zwobble/mammoth/internal/util/Iterables$2;
.super Ljava/lang/Object;
.source "Iterables.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zwobble/mammoth/internal/util/Iterables;->lazyMapWithIndex(Ljava/lang/Iterable;Ljava/util/function/BiFunction;)Ljava/lang/Iterable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "TR;>;"
    }
.end annotation


# instance fields
.field final synthetic val$function:Ljava/util/function/BiFunction;

.field final synthetic val$iterable:Ljava/lang/Iterable;


# direct methods
.method constructor <init>(Ljava/lang/Iterable;Ljava/util/function/BiFunction;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 32
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/util/Iterables$2;->val$iterable:Ljava/lang/Iterable;

    iput-object p2, p0, Lorg/zwobble/mammoth/internal/util/Iterables$2;->val$function:Ljava/util/function/BiFunction;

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
            "TR;>;"
        }
    .end annotation

    .line 35
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/util/Iterables$2;->val$iterable:Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/util/Iterables$2;->val$function:Ljava/util/function/BiFunction;

    invoke-static {v0, v1}, Lorg/zwobble/mammoth/internal/util/Iterables;->access$100(Ljava/util/Iterator;Ljava/util/function/BiFunction;)Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method
