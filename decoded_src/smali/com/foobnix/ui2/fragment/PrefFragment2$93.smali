.class Lcom/foobnix/ui2/fragment/PrefFragment2$93;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2684
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$93;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 2687
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$93;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/pdf/info/view/DragingPopup;->resetCache(Landroid/content/Context;)V

    .line 2689
    invoke-static {}, Lcom/foobnix/ext/CacheZipUtils;->emptyAllCacheDirs()V

    .line 2692
    new-instance v0, Lcom/foobnix/pdf/info/model/BookCSS;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/model/BookCSS;-><init>()V

    .line 2693
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$93;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {v1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/model/BookCSS;->resetToDefault(Landroid/content/Context;)V

    .line 2694
    sget-object v1, Lcom/foobnix/model/AppProfile;->syncCSS:Ljava/io/File;

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/IO;->writeObjAsync(Ljava/io/File;Ljava/lang/Object;)V

    .line 2696
    new-instance v0, Lcom/foobnix/model/AppState;

    invoke-direct {v0}, Lcom/foobnix/model/AppState;-><init>()V

    .line 2697
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$93;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {v1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/foobnix/model/AppState;->defaults(Landroid/content/Context;)V

    .line 2699
    sget-object v1, Lcom/foobnix/model/AppProfile;->syncState:Ljava/io/File;

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/IO;->writeObjAsync(Ljava/io/File;Ljava/lang/Object;)V

    .line 2701
    sget-object v0, Lcom/foobnix/model/AppProfile;->syncExclude:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 2703
    sget-object v0, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_DEVICE_PROFILE:Ljava/io/File;

    if-eqz v0, :cond_1

    .line 2704
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 2705
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 2706
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    .line 2707
    const-string v5, ".css"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 2708
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 2709
    const-string v4, "Delete-css"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2717
    :cond_1
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$93;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/work/SearchAllBooksWorker;->run(Landroid/content/Context;)V

    .line 2718
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$93;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->onTheme()V

    return-void
.end method
