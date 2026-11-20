.class Lcom/foobnix/ui2/fragment/OpdsFragment2$10;
.super Ljava/lang/Object;
.source "OpdsFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/OpdsFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/OpdsFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 319
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 323
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/OpdsFragment2;->stack:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->clear()V

    .line 324
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getHome()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    .line 325
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    const-string v0, "ADD"

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "URLAction"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 326
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    const-string v0, ""

    iput-object v0, p1, Lcom/foobnix/ui2/fragment/OpdsFragment2;->urlRoot:Ljava/lang/String;

    .line 327
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->populate()V

    return-void
.end method
