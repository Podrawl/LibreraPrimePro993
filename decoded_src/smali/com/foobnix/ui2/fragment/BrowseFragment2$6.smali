.class Lcom/foobnix/ui2/fragment/BrowseFragment2$6;
.super Ljava/lang/Object;
.source "BrowseFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/BrowseFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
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

    .line 267
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$6;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 270
    new-instance p1, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    const-string v1, "SUMMARY.md"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 271
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 272
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$6;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    new-instance v1, Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lcom/foobnix/dao2/FileMeta;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/ExtUtils;->openFile(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;)V

    return-void

    .line 274
    :cond_0
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$6;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/BrowseFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    .line 275
    invoke-virtual {p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lorg/ebookdroid/droids/FolderContext;->genarateXML(Ljava/util/List;Ljava/lang/String;Z)Ljava/io/File;

    move-result-object p1

    .line 276
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$6;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/foobnix/pdf/info/ExtUtils;->showDocumentWithoutDialog2(Landroid/content/Context;Ljava/io/File;)Z

    return-void
.end method
