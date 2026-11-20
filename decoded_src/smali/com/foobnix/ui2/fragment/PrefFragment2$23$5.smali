.class Lcom/foobnix/ui2/fragment/PrefFragment2$23$5;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2$23;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$23;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2$23;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 910
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$23$5;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$23;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 913
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->isSystemThemeColor:Z

    .line 914
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->clearDiscCache()V

    .line 915
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->clearMemoryCache()V

    .line 917
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$23$5;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$23;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$23;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-static {p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->-$$Nest$monEink(Lcom/foobnix/ui2/fragment/PrefFragment2;)V

    return v0
.end method
