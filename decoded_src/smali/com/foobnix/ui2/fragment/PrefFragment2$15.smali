.class Lcom/foobnix/ui2/fragment/PrefFragment2$15;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 657
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$15;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 660
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->tapPositionTop:Z

    .line 661
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->tabWithNames:Z

    .line 662
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$15;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->onTheme()V

    const/4 p1, 0x0

    return p1
.end method
