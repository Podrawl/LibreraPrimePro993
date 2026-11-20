.class Lcom/foobnix/ui2/adapter/DefaultListeners$2;
.super Ljava/lang/Object;
.source "DefaultListeners.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/adapter/DefaultListeners;->getOnItemLongClickListenerFileInfo(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Lcom/foobnix/android/utils/ResultResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$result:Lcom/foobnix/dao2/FileMeta;

.field final synthetic val$searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 243
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$2;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$2;->val$searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    iput-object p3, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$2;->val$result:Lcom/foobnix/dao2/FileMeta;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 246
    iget-object v0, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$2;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$2;->val$searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    iget-object v2, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$2;->val$result:Lcom/foobnix/dao2/FileMeta;

    invoke-static {v0, v1, v2}, Lcom/foobnix/ui2/adapter/DefaultListeners;->-$$Nest$smdeleteFile(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;)V

    return-void
.end method
