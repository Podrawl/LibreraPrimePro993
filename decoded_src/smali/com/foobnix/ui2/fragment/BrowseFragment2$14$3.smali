.class Lcom/foobnix/ui2/fragment/BrowseFragment2$14$3;
.super Ljava/lang/Object;
.source "BrowseFragment2.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/BrowseFragment2$14;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$14;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$14;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 816
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$14$3;->this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$14;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 3

    .line 818
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object p1, p1, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    .line 820
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$14$3;->this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$14;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/BrowseFragment2$14;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$14$3;->this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$14;

    iget-object v1, v1, Lcom/foobnix/ui2/fragment/BrowseFragment2$14;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    sget v2, Lcom/foobnix/pdf/info/R$string;->go_to_the_folder:I

    invoke-virtual {v1, v2}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/foobnix/ui2/fragment/BrowseFragment2$14$3$1;

    invoke-direct {v2, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$14$3$1;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$14$3;)V

    invoke-static {v0, v1, p1, v2}, Lcom/foobnix/pdf/info/view/Dialogs;->showEditDialog2(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/foobnix/android/utils/ResultResponse;)V

    const/4 p1, 0x0

    return p1
.end method
