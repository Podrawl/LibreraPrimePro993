.class Lcom/foobnix/ui2/MainTabs2$5;
.super Ljava/lang/Object;
.source "MainTabs2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/MainTabs2;->onCreate(Landroid/os/Bundle;)V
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

    .line 423
    iput-object p1, p0, Lcom/foobnix/ui2/MainTabs2$5;->this$0:Lcom/foobnix/ui2/MainTabs2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 426
    iget-object p1, p0, Lcom/foobnix/ui2/MainTabs2$5;->this$0:Lcom/foobnix/ui2/MainTabs2;

    invoke-static {p1}, Lcom/foobnix/ui2/MainTabs2;->-$$Nest$fgetdrawerLayout(Lcom/foobnix/ui2/MainTabs2;)Landroidx/drawerlayout/widget/DrawerLayout;

    move-result-object p1

    const v0, 0x800003

    invoke-virtual {p1, v0}, Landroidx/drawerlayout/widget/DrawerLayout;->isDrawerOpen(I)Z

    move-result p1

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x3

    if-eqz p1, :cond_1

    .line 427
    iget-object p1, p0, Lcom/foobnix/ui2/MainTabs2$5;->this$0:Lcom/foobnix/ui2/MainTabs2;

    invoke-static {p1}, Lcom/foobnix/ui2/MainTabs2;->-$$Nest$fgetdrawerLayout(Lcom/foobnix/ui2/MainTabs2;)Landroidx/drawerlayout/widget/DrawerLayout;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget v4, v4, Lcom/foobnix/model/AppState;->appTheme:I

    if-eq v4, v3, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    invoke-virtual {p1, v0, v1}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawer(IZ)V

    return-void

    .line 429
    :cond_1
    iget-object p1, p0, Lcom/foobnix/ui2/MainTabs2$5;->this$0:Lcom/foobnix/ui2/MainTabs2;

    invoke-static {p1}, Lcom/foobnix/ui2/MainTabs2;->-$$Nest$fgetdrawerLayout(Lcom/foobnix/ui2/MainTabs2;)Landroidx/drawerlayout/widget/DrawerLayout;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget v4, v4, Lcom/foobnix/model/AppState;->appTheme:I

    if-eq v4, v3, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    invoke-virtual {p1, v0, v1}, Landroidx/drawerlayout/widget/DrawerLayout;->openDrawer(IZ)V

    return-void
.end method
