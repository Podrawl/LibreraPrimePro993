.class Lcom/foobnix/ui2/adapter/EntryAdapter$7;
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
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$link:Lcom/foobnix/opds/Link;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/adapter/EntryAdapter;Landroid/content/Context;Lcom/foobnix/opds/Link;)V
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

    .line 225
    iput-object p2, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$7;->val$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$7;->val$link:Lcom/foobnix/opds/Link;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 229
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$7;->val$context:Landroid/content/Context;

    iget-object v0, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$7;->val$link:Lcom/foobnix/opds/Link;

    iget-object v0, v0, Lcom/foobnix/opds/Link;->href:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->showImageHttpPath(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
