.class Lcom/foobnix/ui2/AppRecycleAdapter$2;
.super Ljava/lang/Object;
.source "AppRecycleAdapter.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/AppRecycleAdapter;->bindItemClickAndLongClickListeners(Landroid/view/View;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/AppRecycleAdapter;

.field final synthetic val$item:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/AppRecycleAdapter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 66
    iput-object p1, p0, Lcom/foobnix/ui2/AppRecycleAdapter$2;->this$0:Lcom/foobnix/ui2/AppRecycleAdapter;

    iput-object p2, p0, Lcom/foobnix/ui2/AppRecycleAdapter$2;->val$item:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 1

    .line 70
    iget-object p1, p0, Lcom/foobnix/ui2/AppRecycleAdapter$2;->this$0:Lcom/foobnix/ui2/AppRecycleAdapter;

    iget-object p1, p1, Lcom/foobnix/ui2/AppRecycleAdapter;->onItemLongClickListener:Lcom/foobnix/android/utils/ResultResponse;

    if-eqz p1, :cond_0

    .line 71
    iget-object p1, p0, Lcom/foobnix/ui2/AppRecycleAdapter$2;->this$0:Lcom/foobnix/ui2/AppRecycleAdapter;

    iget-object p1, p1, Lcom/foobnix/ui2/AppRecycleAdapter;->onItemLongClickListener:Lcom/foobnix/android/utils/ResultResponse;

    iget-object v0, p0, Lcom/foobnix/ui2/AppRecycleAdapter$2;->val$item:Ljava/lang/Object;

    invoke-interface {p1, v0}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
