.class Lcom/foobnix/ui2/fragment/PrefFragment2$49;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ask:Ljava/lang/Runnable;

.field final synthetic val$handler:Landroid/os/Handler;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2;Landroid/os/Handler;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1556
    iput-object p2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$49;->val$handler:Landroid/os/Handler;

    iput-object p3, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$49;->val$ask:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 1559
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean p2, p1, Lcom/foobnix/model/AppState;->supportDOCX:Z

    .line 1560
    invoke-static {}, Lcom/foobnix/pdf/info/ExtUtils;->updateSearchExts()V

    .line 1561
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$49;->val$handler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$49;->val$ask:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1562
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$49;->val$handler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$49;->val$ask:Ljava/lang/Runnable;

    const-wide/16 v0, 0x5dc

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
