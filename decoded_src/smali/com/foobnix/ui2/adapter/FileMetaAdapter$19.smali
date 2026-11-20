.class Lcom/foobnix/ui2/adapter/FileMetaAdapter$19;
.super Ljava/lang/Object;
.source "FileMetaAdapter.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/adapter/FileMetaAdapter;->bindFileMetaView(Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;I)Lcom/foobnix/dao2/FileMeta;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

.field final synthetic val$fileMeta:Lcom/foobnix/dao2/FileMeta;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 928
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$19;->this$0:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    iput-object p2, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$19;->val$fileMeta:Lcom/foobnix/dao2/FileMeta;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 1

    .line 932
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$19;->this$0:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-static {p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->access$400(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Lcom/foobnix/android/utils/ResultResponse;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 933
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$19;->this$0:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-static {p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->access$500(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Lcom/foobnix/android/utils/ResultResponse;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$19;->val$fileMeta:Lcom/foobnix/dao2/FileMeta;

    invoke-interface {p1, v0}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
