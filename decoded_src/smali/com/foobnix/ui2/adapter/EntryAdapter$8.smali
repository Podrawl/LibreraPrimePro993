.class Lcom/foobnix/ui2/adapter/EntryAdapter$8;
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

.field final synthetic val$link:Lcom/foobnix/opds/Link;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/adapter/EntryAdapter;Lcom/foobnix/opds/Link;)V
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

    .line 245
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$8;->this$0:Lcom/foobnix/ui2/adapter/EntryAdapter;

    iput-object p2, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$8;->val$link:Lcom/foobnix/opds/Link;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 249
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$8;->this$0:Lcom/foobnix/ui2/adapter/EntryAdapter;

    invoke-static {p1}, Lcom/foobnix/ui2/adapter/EntryAdapter;->-$$Nest$fgetonLinkClickListener(Lcom/foobnix/ui2/adapter/EntryAdapter;)Lcom/foobnix/android/utils/ResultResponse;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$8;->val$link:Lcom/foobnix/opds/Link;

    invoke-interface {p1, v0}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    return-void
.end method
