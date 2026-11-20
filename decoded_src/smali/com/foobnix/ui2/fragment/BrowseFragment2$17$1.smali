.class Lcom/foobnix/ui2/fragment/BrowseFragment2$17$1;
.super Lcom/foobnix/pdf/search/view/AsyncProgressTask;
.source "BrowseFragment2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/BrowseFragment2$17;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/foobnix/pdf/search/view/AsyncProgressTask<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$17;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$17;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1183
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$17$1;->this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$17;

    invoke-direct {p0}, Lcom/foobnix/pdf/search/view/AsyncProgressTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;
    .locals 1

    .line 1191
    :try_start_0
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object p1

    .line 1192
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/Clouds;->logout(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    .line 1196
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :catch_0
    const/4 p1, 0x0

    .line 1194
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1183
    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2$17$1;->doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 1186
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$17$1;->this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$17;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/BrowseFragment2$17;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    return-object v0
.end method

.method protected onPostExecute(Ljava/lang/Boolean;)V
    .locals 1

    .line 1200
    invoke-super {p0, p1}, Lcom/foobnix/pdf/search/view/AsyncProgressTask;->onPostExecute(Ljava/lang/Object;)V

    .line 1201
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$17$1;->this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$17;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/BrowseFragment2$17;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    sget-object v0, Lcom/foobnix/model/AppProfile;->DOWNLOADS_DIR:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->displayAnyPath(Ljava/lang/String;)V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 1183
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2$17$1;->onPostExecute(Ljava/lang/Boolean;)V

    return-void
.end method
