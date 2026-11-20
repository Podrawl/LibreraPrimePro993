.class Lcom/foobnix/ui2/adapter/FileMetaAdapter$4;
.super Ljava/lang/Object;
.source "FileMetaAdapter.java"

# interfaces
.implements Lcom/foobnix/pdf/info/IMG$ResourceReady;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/adapter/FileMetaAdapter;->onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

.field final synthetic val$fileMeta:Lcom/foobnix/dao2/FileMeta;

.field final synthetic val$holder:Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;ILcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 321
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$4;->this$0:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    iput-object p2, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$4;->val$fileMeta:Lcom/foobnix/dao2/FileMeta;

    iput p3, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$4;->val$position:I

    iput-object p4, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$4;->val$holder:Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResourceReady(Landroid/graphics/Bitmap;)V
    .locals 5

    const-string p1, ""

    const/4 v0, 0x0

    .line 325
    :try_start_0
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v1

    iget-object v2, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$4;->val$fileMeta:Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/foobnix/ui2/AppDB;->load(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 327
    iget v2, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$4;->val$position:I

    iget-object v3, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$4;->this$0:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-static {v3}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->access$000(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 328
    iget-object v2, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$4;->this$0:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-static {v2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->access$100(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Ljava/util/List;

    move-result-object v2

    iget v3, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$4;->val$position:I

    invoke-interface {v2, v3, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 329
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isFolderPreview:Z

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getFilesCount()Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getFilesCount()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-lez v2, :cond_0

    .line 330
    iget-object v2, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$4;->val$holder:Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;

    iget-object v2, v2, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->count:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 331
    iget-object v2, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$4;->val$holder:Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;

    iget-object v2, v2, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->count:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getFilesCount()Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 332
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isHideReadBook:Z

    if-eqz v2, :cond_1

    .line 333
    iget-object v2, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$4;->val$holder:Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;

    iget-object v2, v2, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->count:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getFilesCount()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, "/"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getReadCount()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 336
    :cond_0
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$4;->val$holder:Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;

    iget-object p1, p1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->count:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-void

    :catch_0
    move-exception p1

    .line 340
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method
