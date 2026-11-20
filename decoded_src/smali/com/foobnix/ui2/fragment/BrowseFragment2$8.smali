.class Lcom/foobnix/ui2/fragment/BrowseFragment2$8;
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

.field final synthetic val$onHome:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;Landroid/view/View;)V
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

    .line 351
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$8;->val$onHome:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 354
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->getAllExternalStorages(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    .line 356
    new-instance v0, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {v1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$8;->val$onHome:Landroid/view/View;

    invoke-direct {v0, v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 358
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$string;->memory:I

    .line 359
    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    new-instance v2, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$1;

    invoke-direct {v2, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$1;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$8;)V

    .line 360
    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_336_folder:I

    .line 368
    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 370
    sget-object v1, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v1}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 371
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 372
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 373
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    sget v5, Lcom/foobnix/pdf/info/R$string;->memory:I

    .line 374
    invoke-virtual {v4, v5}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v1}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v2

    new-instance v3, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$2;

    invoke-direct {v3, p0, v1}, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$2;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$8;Ljava/lang/String;)V

    .line 375
    invoke-virtual {v2, v3}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_336_folder:I

    .line 383
    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 386
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 390
    invoke-static {v1}, Lcom/foobnix/pdf/info/ExtUtils;->isExteralSD(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 391
    iget-object v2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {v2}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/foobnix/pdf/info/ExtUtils;->getExtSDDisplayName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    .line 393
    :cond_1
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    .line 396
    :goto_1
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v3

    .line 397
    invoke-virtual {v3, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v2

    new-instance v3, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$3;

    invoke-direct {v3, p0, v1}, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$3;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$8;Ljava/lang/String;)V

    .line 398
    invoke-virtual {v2, v3}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_336_folder:I

    .line 405
    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    goto :goto_0

    .line 409
    :cond_2
    new-instance p1, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->downlodsPath:Ljava/lang/String;

    invoke-direct {p1, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 410
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Librera/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    sget v3, Lcom/foobnix/pdf/info/R$string;->downloads:I

    .line 411
    invoke-virtual {v2, v3}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    new-instance v1, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$4;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$4;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$8;)V

    .line 412
    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_336_folder:I

    .line 419
    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 421
    :cond_3
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppSP;->isEnableSync:Z

    if-eqz p1, :cond_4

    .line 422
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    const-string v1, "Librera/Sync"

    .line 423
    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    new-instance v1, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$5;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$5;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$8;)V

    .line 424
    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_336_folder:I

    .line 432
    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 446
    :cond_4
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    instance-of p1, p1, Lcom/foobnix/ui2/MainTabs2;

    if-eqz p1, :cond_6

    .line 447
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p1

    iget-object p1, p1, Lcom/foobnix/pdf/info/model/BookCSS;->pathSAF:Ljava/lang/String;

    invoke-static {p1}, Lcom/foobnix/android/utils/StringDB;->asList(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 449
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 450
    const-string v2, "saf"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 451
    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    goto :goto_2

    .line 454
    :cond_5
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-static {v2}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v2

    .line 455
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v3

    .line 456
    invoke-virtual {v3, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v2

    new-instance v3, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$7;

    invoke-direct {v3, p0, v1}, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$7;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$8;Ljava/lang/String;)V

    .line 457
    invoke-virtual {v2, v3}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v2

    new-instance v3, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$6;

    invoke-direct {v3, p0, v1}, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$6;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$8;Ljava/lang/String;)V

    .line 464
    invoke-virtual {v2, v3}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemLongClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_336_folder:I

    .line 472
    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    goto :goto_2

    .line 479
    :cond_6
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object p1

    .line 480
    invoke-virtual {p1}, Lcom/foobnix/model/AppData;->getAllFavoriteFolders()Ljava/util/List;

    move-result-object p1

    .line 481
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 482
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/foobnix/dao2/FileMeta;

    .line 483
    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 486
    :cond_7
    sget-object p1, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    invoke-static {v1, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 488
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 492
    invoke-static {v1}, Lcom/foobnix/pdf/info/ExtUtils;->isExteralSD(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 493
    iget-object v2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {v2}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/foobnix/pdf/info/ExtUtils;->getExtSDDisplayName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_5

    .line 495
    :cond_8
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    .line 498
    :goto_5
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v3

    .line 499
    invoke-virtual {v3, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v2

    new-instance v3, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$8;

    invoke-direct {v3, p0, v1}, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$8;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$8;Ljava/lang/String;)V

    .line 500
    invoke-virtual {v2, v3}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_150_folder_star:I

    .line 507
    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    goto :goto_4

    .line 511
    :cond_9
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    instance-of p1, p1, Lcom/foobnix/ui2/MainTabs2;

    if-eqz p1, :cond_a

    .line 512
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$string;->add_resource:I

    .line 513
    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    new-instance v1, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$9;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$9;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$8;)V

    .line 514
    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_145_folder_open:I

    .line 531
    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 535
    :cond_a
    sget-boolean p1, Lcom/foobnix/pdf/info/AppsConfig;->isCloudsEnable:Z

    if-eqz p1, :cond_b

    .line 537
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$string;->dropbox:I

    .line 538
    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    .line 539
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v1

    .line 540
    invoke-virtual {v1}, Lcom/foobnix/pdf/info/Clouds;->isDropbox()Z

    move-result v1

    .line 539
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->active(Ljava/lang/Boolean;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    new-instance v1, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$10;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$10;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$8;)V

    .line 541
    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$drawable;->dropbox:I

    .line 556
    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 558
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$string;->google_drive:I

    .line 559
    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    .line 560
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v1

    .line 561
    invoke-virtual {v1}, Lcom/foobnix/pdf/info/Clouds;->isGoogleDrive()Z

    move-result v1

    .line 560
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->active(Ljava/lang/Boolean;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    new-instance v1, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$11;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$11;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$8;)V

    .line 562
    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$drawable;->gdrive:I

    .line 576
    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 578
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$string;->one_drive:I

    .line 579
    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    .line 580
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v1

    .line 581
    invoke-virtual {v1}, Lcom/foobnix/pdf/info/Clouds;->isOneDrive()Z

    move-result v1

    .line 580
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->active(Ljava/lang/Boolean;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    new-instance v1, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$12;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$8$12;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$8;)V

    .line 582
    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$drawable;->onedrive:I

    .line 596
    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 599
    :cond_b
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->show()V

    return-void
.end method
