.class Lcom/foobnix/ui2/fragment/BrowseFragment2$21;
.super Ljava/lang/Object;
.source "BrowseFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/BrowseFragment2;->showPathHeader()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

.field final synthetic val$ldir:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;Ljava/lang/String;)V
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

    .line 1346
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$21;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$21;->val$ldir:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1349
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$21;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/BrowseFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    .line 1350
    invoke-virtual {p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lorg/ebookdroid/droids/FolderContext;->genarateXML(Ljava/util/List;Ljava/lang/String;Z)Ljava/io/File;

    move-result-object p1

    .line 1352
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    .line 1353
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/foobnix/ui2/AppDB;->getOrCreate(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object v0

    .line 1354
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-static {p1, v1}, Lcom/foobnix/ui2/FileMetaCore;->createMetaIfNeed(Ljava/lang/String;Z)Lcom/foobnix/dao2/FileMeta;

    .line 1355
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$21;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/ui2/adapter/DefaultListeners;->getOnStarClick(Landroid/app/Activity;)Lcom/foobnix/android/utils/ResultResponse2;

    move-result-object p1

    const/4 v1, 0x0

    .line 1356
    invoke-interface {p1, v0, v1}, Lcom/foobnix/android/utils/ResultResponse2;->onResultRecive(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1357
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$21;->val$ldir:Ljava/lang/String;

    .line 1358
    invoke-virtual {p1, v0}, Lcom/foobnix/ui2/AppDB;->isStarFolder(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1359
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$21;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-static {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->-$$Nest$fgetstarIconDir(Lcom/foobnix/ui2/fragment/BrowseFragment2;)Landroid/widget/ImageView;

    move-result-object p1

    sget v0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_49_star:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 1361
    :cond_0
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$21;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-static {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->-$$Nest$fgetstarIconDir(Lcom/foobnix/ui2/fragment/BrowseFragment2;)Landroid/widget/ImageView;

    move-result-object p1

    sget v0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_50_star_empty:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1363
    :goto_0
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$21;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-static {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->-$$Nest$fgetstarIconDir(Lcom/foobnix/ui2/fragment/BrowseFragment2;)Landroid/widget/ImageView;

    move-result-object p1

    .line 1364
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$21;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    instance-of v0, v0, Lcom/foobnix/ui2/MainTabs2;

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/foobnix/pdf/info/TintUtil;->getColorInDayNighth()I

    move-result v0

    goto :goto_1

    .line 1365
    :cond_1
    invoke-static {}, Lcom/foobnix/pdf/info/TintUtil;->getColorInDayNighthBook()I

    move-result v0

    .line 1363
    :goto_1
    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    return-void
.end method
