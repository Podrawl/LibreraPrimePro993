.class Lcom/foobnix/ui2/adapter/EntryAdapter$2;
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
.field final synthetic this$0:Lcom/foobnix/ui2/adapter/EntryAdapter;

.field final synthetic val$entry:Lcom/foobnix/opds/Entry;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/adapter/EntryAdapter;Lcom/foobnix/opds/Entry;)V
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

    .line 97
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$2;->this$0:Lcom/foobnix/ui2/adapter/EntryAdapter;

    iput-object p2, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$2;->val$entry:Lcom/foobnix/opds/Entry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 101
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$2;->this$0:Lcom/foobnix/ui2/adapter/EntryAdapter;

    invoke-static {p1}, Lcom/foobnix/ui2/adapter/EntryAdapter;->-$$Nest$fgetonRemoveLinkClickListener(Lcom/foobnix/ui2/adapter/EntryAdapter;)Lcom/foobnix/android/utils/ResultResponse;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$2;->val$entry:Lcom/foobnix/opds/Entry;

    invoke-interface {p1, v0}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    return-void
.end method
