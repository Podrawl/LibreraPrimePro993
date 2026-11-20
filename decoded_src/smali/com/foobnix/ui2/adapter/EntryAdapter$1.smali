.class Lcom/foobnix/ui2/adapter/EntryAdapter$1;
.super Ljava/lang/Object;
.source "EntryAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 78
    iput-object p2, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$1;->val$holder:Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 81
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$1;->val$holder:Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;

    iget-object p1, p1, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->expand:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 82
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$1;->val$holder:Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;

    iget-object p1, p1, Lcom/foobnix/ui2/adapter/EntryAdapter$EntryViewHolder;->content:Landroid/widget/TextView;

    const/16 v0, 0x64

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    return-void
.end method
