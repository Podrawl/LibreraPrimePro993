.class Lcom/foobnix/ui2/fragment/RecentFragment2$1;
.super Ljava/lang/Object;
.source "RecentFragment2.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ui2/fragment/RecentFragment2;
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
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/RecentFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/RecentFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 44
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/RecentFragment2$1;->this$0:Lcom/foobnix/ui2/fragment/RecentFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(Lcom/foobnix/dao2/FileMeta;)Z
    .locals 3

    const/4 v0, 0x0

    .line 48
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/foobnix/dao2/FileMeta;->setIsRecent(Ljava/lang/Boolean;)V

    .line 49
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/foobnix/ui2/AppDB;->update(Lcom/foobnix/dao2/FileMeta;)V

    .line 51
    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/foobnix/ext/CacheZipUtils;->CACHE_RECENT:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 52
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 53
    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Delete cache recent file"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 57
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/foobnix/model/AppData;->removeRecent(Lcom/foobnix/dao2/FileMeta;)V

    .line 59
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/RecentFragment2$1;->this$0:Lcom/foobnix/ui2/fragment/RecentFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/RecentFragment2;->populate()V

    return v0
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

    .line 44
    check-cast p1, Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/fragment/RecentFragment2$1;->onResultRecive(Lcom/foobnix/dao2/FileMeta;)Z

    move-result p1

    return p1
.end method
