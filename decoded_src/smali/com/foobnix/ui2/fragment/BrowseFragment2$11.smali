.class Lcom/foobnix/ui2/fragment/BrowseFragment2$11;
.super Ljava/lang/Object;
.source "BrowseFragment2.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/BrowseFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/foobnix/android/utils/ResultResponse<",
        "Lcom/foobnix/dao2/FileMeta;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 645
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$11;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(Lcom/foobnix/dao2/FileMeta;)Z
    .locals 2

    .line 647
    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getCusType()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getCusType()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    .line 649
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/sys/TempHolder;->copyFromPath:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 650
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$11;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcom/foobnix/ui2/fragment/BrowseFragment2$11$1;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$11$1;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$11;)V

    invoke-static {v0, p1, v1}, Lcom/foobnix/pdf/info/widget/ShareDialog;->dirLongPress(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V

    goto :goto_0

    .line 657
    :cond_0
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$11;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->-$$Nest$mdeleteFolderPopup(Lcom/foobnix/ui2/fragment/BrowseFragment2;Landroid/app/Activity;Ljava/lang/String;)V

    goto :goto_0

    .line 660
    :cond_1
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$11;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$11;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    iget-object v1, v1, Lcom/foobnix/ui2/fragment/BrowseFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-static {v0, v1}, Lcom/foobnix/ui2/adapter/DefaultListeners;->onLongClickChooser(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Lcom/foobnix/android/utils/ResultResponse;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic onResultRecive(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 645
    check-cast p1, Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2$11;->onResultRecive(Lcom/foobnix/dao2/FileMeta;)Z

    move-result p1

    return p1
.end method
