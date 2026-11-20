.class Lcom/foobnix/pdf/info/view/Downloader$1;
.super Ljava/lang/Object;
.source "Downloader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/Downloader;->openOrDownload(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$fileCache:Ljava/io/File;

.field final synthetic val$meta:Lcom/foobnix/dao2/FileMeta;

.field final synthetic val$onFinish:Ljava/lang/Runnable;

.field final synthetic val$path:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;Ljava/lang/String;Ljava/io/File;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 32
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/Downloader$1;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/Downloader$1;->val$meta:Lcom/foobnix/dao2/FileMeta;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/Downloader$1;->val$path:Ljava/lang/String;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/Downloader$1;->val$fileCache:Ljava/io/File;

    iput-object p5, p0, Lcom/foobnix/pdf/info/view/Downloader$1;->val$onFinish:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 36
    new-instance v0, Lcom/foobnix/pdf/info/view/Downloader$1$1;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/view/Downloader$1$1;-><init>(Lcom/foobnix/pdf/info/view/Downloader$1;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    .line 72
    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/Downloader$1$1;->execute([Ljava/lang/Object;)V

    return-void
.end method
