.class Lcom/foobnix/ui2/adapter/EntryAdapter$5;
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

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$link:Lcom/foobnix/opds/Link;

.field final synthetic val$search:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/adapter/EntryAdapter;Landroid/widget/EditText;Lcom/foobnix/opds/Link;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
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

    .line 181
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$5;->this$0:Lcom/foobnix/ui2/adapter/EntryAdapter;

    iput-object p2, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$5;->val$search:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$5;->val$link:Lcom/foobnix/opds/Link;

    iput-object p4, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$5;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 185
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$5;->val$search:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 186
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$5;->val$search:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/pdf/info/Urls;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 187
    const-string v0, " "

    const-string v1, "+"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 189
    iget-object v0, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$5;->val$link:Lcom/foobnix/opds/Link;

    iget-object v0, v0, Lcom/foobnix/opds/Link;->href:Ljava/lang/String;

    const-string/jumbo v1, "{searchterms}"

    invoke-virtual {v0, v1, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "{searchTerms}"

    invoke-virtual {v0, v1, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 190
    new-instance v0, Lcom/foobnix/opds/Link;

    invoke-direct {v0, p1}, Lcom/foobnix/opds/Link;-><init>(Ljava/lang/String;)V

    .line 191
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$5;->this$0:Lcom/foobnix/ui2/adapter/EntryAdapter;

    invoke-static {p1}, Lcom/foobnix/ui2/adapter/EntryAdapter;->-$$Nest$fgetonLinkClickListener(Lcom/foobnix/ui2/adapter/EntryAdapter;)Lcom/foobnix/android/utils/ResultResponse;

    move-result-object p1

    invoke-interface {p1, v0}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    .line 193
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$5;->val$search:Landroid/widget/EditText;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/view/View;)V

    return-void

    .line 195
    :cond_0
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/EntryAdapter$5;->val$context:Landroid/content/Context;

    sget v0, Lcom/foobnix/pdf/info/R$string;->incorrect_value:I

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
