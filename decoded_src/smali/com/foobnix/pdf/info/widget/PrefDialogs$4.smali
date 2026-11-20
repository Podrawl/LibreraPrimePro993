.class Lcom/foobnix/pdf/info/widget/PrefDialogs$4;
.super Ljava/lang/Object;
.source "PrefDialogs.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/PrefDialogs;->chooseFolderDialog(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/foobnix/android/utils/ResultResponse<",
        "Landroid/net/Uri;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$onChanges:Ljava/lang/Runnable;

.field final synthetic val$recentAdapter:Lcom/foobnix/pdf/info/presentation/PathAdapter;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/presentation/PathAdapter;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 153
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$4;->val$recentAdapter:Lcom/foobnix/pdf/info/presentation/PathAdapter;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$4;->val$onChanges:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(Landroid/net/Uri;)Z
    .locals 4

    .line 157
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    .line 158
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Remove "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "TEST"

    invoke-static {v2, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 159
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/pdf/info/model/BookCSS;->searchPathsJson:Ljava/lang/String;

    invoke-static {v3, p1}, Lcom/foobnix/android/utils/JsonDB;->remove(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/foobnix/pdf/info/model/BookCSS;->searchPathsJson:Ljava/lang/String;

    .line 160
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->searchPathsJson:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 161
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$4;->val$recentAdapter:Lcom/foobnix/pdf/info/presentation/PathAdapter;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->searchPathsJson:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/android/utils/JsonDB;->get(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/presentation/PathAdapter;->setPaths(Ljava/util/List;)V

    .line 162
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$4;->val$onChanges:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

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

    .line 153
    check-cast p1, Landroid/net/Uri;

    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/widget/PrefDialogs$4;->onResultRecive(Landroid/net/Uri;)Z

    move-result p1

    return p1
.end method
