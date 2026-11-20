.class Lcom/foobnix/ui2/adapter/FileMetaAdapter$15$1;
.super Ljava/lang/Object;
.source "FileMetaAdapter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/adapter/FileMetaAdapter$15;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter$15;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter$15;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 786
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$15$1;->this$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter$15;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 790
    iget-object v0, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$15$1;->this$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter$15;

    iget-object v0, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$15;->val$holder:Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;

    iget-object v0, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->signIcon:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$15$1;->this$1:Lcom/foobnix/ui2/adapter/FileMetaAdapter$15;

    iget-object v1, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$15;->val$fileMeta:Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getTag()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget v1, Lcom/foobnix/pdf/info/TintUtil;->COLOR_TINT_GRAY:I

    goto :goto_0

    :cond_0
    sget v1, Lcom/foobnix/pdf/info/TintUtil;->color:I

    :goto_0
    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    return-void
.end method
