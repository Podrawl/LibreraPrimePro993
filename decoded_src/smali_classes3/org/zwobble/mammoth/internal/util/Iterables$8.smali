.class Lorg/zwobble/mammoth/internal/util/Iterables$8;
.super Ljava/lang/Object;
.source "Iterables.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zwobble/mammoth/internal/util/Iterables;->map(Ljava/util/Iterator;Ljava/util/function/BiFunction;)Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TR;>;"
    }
.end annotation


# instance fields
.field private nextIndex:I

.field final synthetic val$function:Ljava/util/function/BiFunction;

.field final synthetic val$iterator:Ljava/util/Iterator;


# direct methods
.method constructor <init>(Ljava/util/Iterator;Ljava/util/function/BiFunction;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 134
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/util/Iterables$8;->val$iterator:Ljava/util/Iterator;

    iput-object p2, p0, Lorg/zwobble/mammoth/internal/util/Iterables$8;->val$function:Ljava/util/function/BiFunction;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 135
    iput p1, p0, Lorg/zwobble/mammoth/internal/util/Iterables$8;->nextIndex:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 139
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/util/Iterables$8;->val$iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    return v0
.end method

.method public next()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TR;"
        }
    .end annotation

    .line 144
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/util/Iterables$8;->val$function:Ljava/util/function/BiFunction;

    iget v1, p0, Lorg/zwobble/mammoth/internal/util/Iterables$8;->nextIndex:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/zwobble/mammoth/internal/util/Iterables$8;->nextIndex:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lorg/zwobble/mammoth/internal/util/Iterables$8;->val$iterator:Ljava/util/Iterator;

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
