.class Lcom/foobnix/ui2/fragment/RecentFragment2$2;
.super Ljava/lang/Object;
.source "RecentFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ui2/fragment/RecentFragment2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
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

    .line 65
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/RecentFragment2$2;->this$0:Lcom/foobnix/ui2/fragment/RecentFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 69
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/ui2/AppDB;->clearAllRecent()V

    .line 72
    sget-object v0, Lcom/foobnix/ext/CacheZipUtils;->CACHE_RECENT:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/ext/CacheZipUtils;->removeFiles([Ljava/io/File;)Z

    .line 74
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/model/AppData;->clearRecents()V

    .line 76
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/RecentFragment2$2;->this$0:Lcom/foobnix/ui2/fragment/RecentFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/RecentFragment2;->populate()V

    return-void
.end method
