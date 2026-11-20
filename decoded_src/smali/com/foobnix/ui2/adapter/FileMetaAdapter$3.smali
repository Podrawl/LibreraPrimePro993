.class Lcom/foobnix/ui2/adapter/FileMetaAdapter$3;
.super Ljava/lang/Object;
.source "FileMetaAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$holder:Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsTitleViewHolder;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsTitleViewHolder;)V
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

    .line 200
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$3;->this$0:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    iput-object p2, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$3;->val$holder:Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsTitleViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 204
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$3;->this$0:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-static {p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->-$$Nest$fgetonGridOrList(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Lcom/foobnix/android/utils/ResultResponse;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$3;->val$holder:Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsTitleViewHolder;

    iget-object v0, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsTitleViewHolder;->onGridList:Landroid/widget/ImageView;

    invoke-interface {p1, v0}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    return-void
.end method
