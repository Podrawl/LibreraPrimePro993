.class Lcom/foobnix/ui2/fragment/BrowseFragment2$14$2;
.super Ljava/lang/Object;
.source "BrowseFragment2.java"

# interfaces
.implements Lcom/foobnix/StringResponse;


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

    .line 793
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$14$2;->this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$14;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(Ljava/lang/String;)Z
    .locals 3

    .line 796
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/foobnix/model/AppState;->isDisplayAllFilesInFolder:Z

    .line 797
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    invoke-direct {v0, v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 798
    const-string p1, "create_folder"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 799
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 800
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$14$2;->this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$14;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/BrowseFragment2$14;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$string;->fail:I

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 801
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return v0

    .line 805
    :cond_0
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$14$2;->this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$14;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/BrowseFragment2$14;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v2, Lcom/foobnix/pdf/info/R$string;->success:I

    invoke-static {p1, v2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 806
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 807
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$14$2;->this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$14;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/BrowseFragment2$14;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->populate()V

    return v1
.end method
