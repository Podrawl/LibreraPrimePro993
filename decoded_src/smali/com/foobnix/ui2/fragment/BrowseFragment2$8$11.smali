.class Lcom/foobnix/ui2/fragment/BrowseFragment2$8$11;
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


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$8;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 562
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$11;->this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 565
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$11;->this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$8;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/BrowseFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    .line 566
    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    new-instance v1, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$11$1;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$11$1;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$8$11;)V

    invoke-virtual {p1, v0, v1}, Lcom/foobnix/pdf/info/Clouds;->loginToGoogleDrive(Landroid/app/Activity;Ljava/lang/Runnable;)V

    const/4 p1, 0x1

    return p1
.end method
