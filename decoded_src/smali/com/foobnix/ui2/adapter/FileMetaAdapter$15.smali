.class Lcom/foobnix/ui2/adapter/FileMetaAdapter$15;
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
.field final synthetic val$fileMeta:Lcom/foobnix/dao2/FileMeta;

.field final synthetic val$holder:Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 782
    iput-object p2, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$15;->val$fileMeta:Lcom/foobnix/dao2/FileMeta;

    iput-object p3, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$15;->val$holder:Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 786
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroidx/fragment/app/FragmentActivity;

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$15;->val$fileMeta:Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$15$1;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$15$1;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter$15;)V

    const/4 v2, 0x0

    invoke-static {p1, v0, v2, v1}, Lcom/foobnix/pdf/info/view/Dialogs;->showTagsDialog(Landroid/app/Activity;Ljava/io/File;ZLjava/lang/Runnable;)V

    return-void
.end method
