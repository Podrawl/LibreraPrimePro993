.class Lorg/zwobble/mammoth/internal/util/Lists$1$1;
.super Ljava/lang/Object;
.source "Lists.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zwobble/mammoth/internal/util/Lists$1;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/zwobble/mammoth/internal/util/Lists$1;

.field final synthetic val$iterator:Ljava/util/ListIterator;


# direct methods
.method constructor <init>(Lorg/zwobble/mammoth/internal/util/Lists$1;Ljava/util/ListIterator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 108
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/util/Lists$1$1;->this$0:Lorg/zwobble/mammoth/internal/util/Lists$1;

    iput-object p2, p0, Lorg/zwobble/mammoth/internal/util/Lists$1$1;->val$iterator:Ljava/util/ListIterator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 111
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/util/Lists$1$1;->val$iterator:Ljava/util/ListIterator;

    invoke-interface {v0}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v0

    return v0
.end method

.method public next()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 116
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/util/Lists$1$1;->val$iterator:Ljava/util/ListIterator;

    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
