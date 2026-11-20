.class Lcom/foobnix/ui2/fragment/BrowseFragment2$14;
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
.method public static synthetic $r8$lambda$I_vxg7QIQL_0Ba396wR5tb8hzbs(Lcom/foobnix/ui2/fragment/BrowseFragment2$14;Landroid/view/MenuItem;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2$14;->lambda$onClick$2(Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$uQW6N3zxGBrNr-H0JJZzMasYofI(Lcom/foobnix/ui2/fragment/BrowseFragment2$14;Landroid/view/MenuItem;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2$14;->lambda$onClick$3(Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method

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

    .line 747
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$14;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$onClick$0(Landroid/view/MenuItem;)Z
    .locals 4

    .line 758
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object p0

    new-instance v0, Lcom/foobnix/model/SimpleMeta;

    .line 759
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-direct {v0, v1, v2, v3}, Lcom/foobnix/model/SimpleMeta;-><init>(Ljava/lang/String;J)V

    invoke-virtual {p0, v0}, Lcom/foobnix/model/AppData;->addFavorite(Lcom/foobnix/model/SimpleMeta;)V

    .line 760
    sget p0, Lcom/foobnix/sys/TempHolder;->listHash:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lcom/foobnix/sys/TempHolder;->listHash:I

    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$onClick$1(Landroid/view/MenuItem;)Z
    .locals 1

    .line 769
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object p0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/foobnix/model/AppData;->removeFavorite(Ljava/lang/String;)V

    .line 770
    sget p0, Lcom/foobnix/sys/TempHolder;->listHash:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lcom/foobnix/sys/TempHolder;->listHash:I

    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$onClick$2(Landroid/view/MenuItem;)Z
    .locals 3

    .line 779
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$14;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v1, Lcom/foobnix/ui2/fragment/BrowseFragment2$14$1;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$14$1;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$14;)V

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v1}, Lcom/foobnix/pdf/info/view/AlertDialogs;->editFileTxt(Landroid/app/Activity;Ljava/io/File;Ljava/io/File;Lcom/foobnix/StringResponse;)V

    const/4 p1, 0x0

    return p1
.end method

.method private synthetic lambda$onClick$3(Landroid/view/MenuItem;)Z
    .locals 3

    .line 792
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$14;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$14;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    sget v1, Lcom/foobnix/pdf/info/R$string;->create_folder:I

    invoke-virtual {v0, v1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$14;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    sget v2, Lcom/foobnix/pdf/info/R$string;->name:I

    .line 793
    invoke-virtual {v1, v2}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/foobnix/ui2/fragment/BrowseFragment2$14$2;

    invoke-direct {v2, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$14$2;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$14;)V

    .line 792
    invoke-static {p1, v0, v1, v2}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showEditDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/foobnix/StringResponse;)V

    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 750
    new-instance v0, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$14;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {v1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 752
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object p1

    .line 753
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/foobnix/ui2/AppDB;->isStarFolderByFiles(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 755
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u2605 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$14;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    sget v3, Lcom/foobnix/pdf/info/R$string;->add_to_favorites:I

    .line 756
    invoke-virtual {v2, v3}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    new-instance v1, Lcom/foobnix/ui2/fragment/BrowseFragment2$14$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/foobnix/ui2/fragment/BrowseFragment2$14$$ExternalSyntheticLambda0;-><init>()V

    .line 757
    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    goto :goto_0

    .line 765
    :cond_0
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u2606 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$14;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    sget v3, Lcom/foobnix/pdf/info/R$string;->remove_from_favorites:I

    .line 766
    invoke-virtual {v2, v3}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    new-instance v1, Lcom/foobnix/ui2/fragment/BrowseFragment2$14$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/foobnix/ui2/fragment/BrowseFragment2$14$$ExternalSyntheticLambda1;-><init>()V

    .line 768
    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 776
    :goto_0
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$string;->new_file_txt:I

    .line 777
    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    new-instance v1, Lcom/foobnix/ui2/fragment/BrowseFragment2$14$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$14$$ExternalSyntheticLambda2;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$14;)V

    .line 778
    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 789
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$string;->create_folder:I

    .line 790
    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    new-instance v1, Lcom/foobnix/ui2/fragment/BrowseFragment2$14$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$14$$ExternalSyntheticLambda3;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$14;)V

    .line 791
    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 814
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$string;->go_to_the_folder:I

    .line 815
    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    new-instance v1, Lcom/foobnix/ui2/fragment/BrowseFragment2$14$3;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$14$3;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$14;)V

    .line 816
    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 830
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->show()V

    return-void
.end method
