.class Lcom/foobnix/ui2/adapter/EntryAdapter$3;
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

    .line 120
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$3;->this$0:Lcom/foobnix/ui2/adapter/EntryAdapter;

    iput-object p2, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$3;->val$entry:Lcom/foobnix/opds/Entry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 124
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$3;->this$0:Lcom/foobnix/ui2/adapter/EntryAdapter;

    invoke-static {p1}, Lcom/foobnix/ui2/adapter/EntryAdapter;->-$$Nest$fgetonLinkClickListener(Lcom/foobnix/ui2/adapter/EntryAdapter;)Lcom/foobnix/android/utils/ResultResponse;

    move-result-object p1

    new-instance v0, Lcom/foobnix/opds/Link;

    iget-object v1, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$3;->val$entry:Lcom/foobnix/opds/Entry;

    iget-object v1, v1, Lcom/foobnix/opds/Entry;->authorUrl:Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/foobnix/opds/Link;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v0}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    return-void
.end method
