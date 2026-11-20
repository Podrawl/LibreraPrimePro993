.class Lcom/foobnix/ui2/fragment/BrowseFragment2$8$12$1;
.super Ljava/lang/Object;
.source "BrowseFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/BrowseFragment2$8$12;->onMenuItemClick(Landroid/view/MenuItem;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/foobnix/ui2/fragment/BrowseFragment2$8$12;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$8$12;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 586
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$12$1;->this$2:Lcom/foobnix/ui2/fragment/BrowseFragment2$8$12;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 589
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$12$1;->this$2:Lcom/foobnix/ui2/fragment/BrowseFragment2$8$12;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$12;->this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$8;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/BrowseFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    const-string v1, "cloud-onedrive:/"

    invoke-virtual {v0, v1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->displayAnyPath(Ljava/lang/String;)V

    return-void
.end method
