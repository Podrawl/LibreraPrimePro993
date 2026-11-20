.class Lorg/zwobble/mammoth/internal/results/InternalResult$1;
.super Ljava/lang/Object;
.source "InternalResult.java"

# interfaces
.implements Lorg/zwobble/mammoth/Result;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zwobble/mammoth/internal/results/InternalResult;->toResult()Lorg/zwobble/mammoth/Result;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/zwobble/mammoth/Result<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/zwobble/mammoth/internal/results/InternalResult;

.field final synthetic val$warnings:Ljava/util/Set;


# direct methods
.method constructor <init>(Lorg/zwobble/mammoth/internal/results/InternalResult;Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 84
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/results/InternalResult$1;->this$0:Lorg/zwobble/mammoth/internal/results/InternalResult;

    iput-object p2, p0, Lorg/zwobble/mammoth/internal/results/InternalResult$1;->val$warnings:Ljava/util/Set;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getValue()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 87
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/results/InternalResult$1;->this$0:Lorg/zwobble/mammoth/internal/results/InternalResult;

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/results/InternalResult;->access$000(Lorg/zwobble/mammoth/internal/results/InternalResult;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getWarnings()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 92
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/results/InternalResult$1;->val$warnings:Ljava/util/Set;

    return-object v0
.end method
