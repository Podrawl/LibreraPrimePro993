.class Lcom/foobnix/ui2/fragment/BrowseFragment2$8$2;
.super Ljava/lang/Object;
.source "BrowseFragment2.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/BrowseFragment2$8;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$8;

.field final synthetic val$pathDownloads:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$8;Ljava/lang/String;)V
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

    .line 375
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$2;->this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$8;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$2;->val$pathDownloads:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 379
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$2;->this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$8;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/BrowseFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$2;->val$pathDownloads:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->displayAnyPath(Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method
