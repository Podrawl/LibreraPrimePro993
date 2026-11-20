.class Lcom/foobnix/ui2/MainTabs2$2;
.super Ljava/lang/Object;
.source "MainTabs2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ui2/MainTabs2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/MainTabs2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/MainTabs2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 158
    iput-object p1, p0, Lcom/foobnix/ui2/MainTabs2$2;->this$0:Lcom/foobnix/ui2/MainTabs2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 161
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2$2;->this$0:Lcom/foobnix/ui2/MainTabs2;

    invoke-static {v0}, Lcom/foobnix/ui2/MainTabs2;->-$$Nest$fgetdrawerLayout(Lcom/foobnix/ui2/MainTabs2;)Landroidx/drawerlayout/widget/DrawerLayout;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 162
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2$2;->this$0:Lcom/foobnix/ui2/MainTabs2;

    invoke-static {v0}, Lcom/foobnix/ui2/MainTabs2;->-$$Nest$fgetdrawerLayout(Lcom/foobnix/ui2/MainTabs2;)Landroidx/drawerlayout/widget/DrawerLayout;

    move-result-object v0

    const v1, 0x800003

    invoke-virtual {v0, v1}, Landroidx/drawerlayout/widget/DrawerLayout;->isDrawerOpen(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 163
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2$2;->this$0:Lcom/foobnix/ui2/MainTabs2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/MainTabs2;->onDestroyBanner()V

    .line 164
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2$2;->this$0:Lcom/foobnix/ui2/MainTabs2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/MainTabs2;->finish()V

    return-void

    .line 166
    :cond_0
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2$2;->this$0:Lcom/foobnix/ui2/MainTabs2;

    invoke-static {v0}, Lcom/foobnix/ui2/MainTabs2;->-$$Nest$fgetdrawerLayout(Lcom/foobnix/ui2/MainTabs2;)Landroidx/drawerlayout/widget/DrawerLayout;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->appTheme:I

    const/4 v3, 0x3

    if-eq v2, v3, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v0, v1, v2}, Landroidx/drawerlayout/widget/DrawerLayout;->openDrawer(IZ)V

    :cond_2
    return-void
.end method
