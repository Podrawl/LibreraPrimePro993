.class Lcom/foobnix/ui2/adapter/EntryAdapter$9;
.super Ljava/lang/Object;
.source "EntryAdapter.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/adapter/EntryAdapter;->onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$holder:Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/adapter/EntryAdapter;Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;)V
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

    .line 253
    iput-object p2, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$9;->val$holder:Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 0

    .line 257
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$9;->val$holder:Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;

    iget-object p1, p1, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->parent:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->performLongClick()Z

    const/4 p1, 0x0

    return p1
.end method
