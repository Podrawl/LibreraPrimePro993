.class public Lcom/foobnix/ui2/adapter/FileMetaAdapter$ContextViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "FileMetaAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ui2/adapter/FileMetaAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ContextViewHolder"
.end annotation


# instance fields
.field final c:Landroid/content/Context;

.field public parent:Landroid/view/View;


# direct methods
.method public constructor <init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1034
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 1035
    iput-object p2, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$ContextViewHolder;->parent:Landroid/view/View;

    .line 1036
    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$ContextViewHolder;->c:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getString(I)Ljava/lang/String;
    .locals 1

    .line 1040
    iget-object v0, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$ContextViewHolder;->c:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
