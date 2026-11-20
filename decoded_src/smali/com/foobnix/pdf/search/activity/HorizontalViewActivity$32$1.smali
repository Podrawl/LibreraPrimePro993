.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$1;
.super Ljava/lang/Object;
.source "HorizontalViewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->onPreExecute()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 948
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$1;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 952
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$1;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->-$$Nest$fputisCancelled(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;Z)V

    .line 953
    sget-object v0, Lcom/foobnix/ext/CacheZipUtils;->CACHE_BOOK_DIR:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/ext/CacheZipUtils;->removeFiles([Ljava/io/File;)Z

    .line 954
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$1;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->finish()V

    return-void
.end method
