.class Lcom/foobnix/ui2/fragment/BrowseFragment2$8$11$1;
.super Ljava/lang/Object;
.source "BrowseFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/BrowseFragment2$8$11;->onMenuItemClick(Landroid/view/MenuItem;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/foobnix/ui2/fragment/BrowseFragment2$8$11;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$8$11;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 566
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$11$1;->this$2:Lcom/foobnix/ui2/fragment/BrowseFragment2$8$11;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 569
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$11$1;->this$2:Lcom/foobnix/ui2/fragment/BrowseFragment2$8$11;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$11;->this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$8;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/BrowseFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    const-string v1, "cloud-gdrive:/"

    invoke-virtual {v0, v1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->displayAnyPath(Ljava/lang/String;)V

    return-void
.end method
