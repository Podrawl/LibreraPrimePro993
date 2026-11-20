.class Lcom/foobnix/ui2/adapter/FileMetaAdapter$9;
.super Ljava/lang/Object;
.source "FileMetaAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 607
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$9;->this$0:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    iput-object p2, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$9;->val$fileMeta:Lcom/foobnix/dao2/FileMeta;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 611
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$9;->this$0:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-static {p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->-$$Nest$fgetonSeriesClickListener(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Lcom/foobnix/android/utils/ResultResponse;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 612
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$9;->this$0:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-static {p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->-$$Nest$fgetonSeriesClickListener(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Lcom/foobnix/android/utils/ResultResponse;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$9;->val$fileMeta:Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMeta;->getSequence()Ljava/lang/String;

    move-result-object v0

    const-string v1, ","

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method
