.class Lorg/zwobble/mammoth/internal/util/Iterables$9$1;
.super Ljava/lang/Object;
.source "Iterables.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zwobble/mammoth/internal/util/Iterables$9;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field private next:I

.field final synthetic this$0:Lorg/zwobble/mammoth/internal/util/Iterables$9;


# direct methods
.method constructor <init>(Lorg/zwobble/mammoth/internal/util/Iterables$9;)V
    .locals 0

    .line 172
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/util/Iterables$9$1;->this$0:Lorg/zwobble/mammoth/internal/util/Iterables$9;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 173
    iget p1, p1, Lorg/zwobble/mammoth/internal/util/Iterables$9;->val$start:I

    iput p1, p0, Lorg/zwobble/mammoth/internal/util/Iterables$9$1;->next:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 2

    .line 177
    iget v0, p0, Lorg/zwobble/mammoth/internal/util/Iterables$9$1;->next:I

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/util/Iterables$9$1;->this$0:Lorg/zwobble/mammoth/internal/util/Iterables$9;

    iget v1, v1, Lorg/zwobble/mammoth/internal/util/Iterables$9;->val$end:I

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public next()Ljava/lang/Integer;
    .locals 2

    .line 182
    iget v0, p0, Lorg/zwobble/mammoth/internal/util/Iterables$9$1;->next:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lorg/zwobble/mammoth/internal/util/Iterables$9$1;->next:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 1

    .line 172
    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/util/Iterables$9$1;->next()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method
