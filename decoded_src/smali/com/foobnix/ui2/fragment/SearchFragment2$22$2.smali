.class Lcom/foobnix/ui2/fragment/SearchFragment2$22$2;
.super Ljava/lang/Object;
.source "SearchFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/SearchFragment2$22;->populateView(Landroid/view/View;ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/SearchFragment2$22;

.field final synthetic val$item:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/SearchFragment2$22;Ljava/lang/String;)V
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

    .line 624
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$22$2;->this$1:Lcom/foobnix/ui2/fragment/SearchFragment2$22;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$22$2;->val$item:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 627
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$22$2;->this$1:Lcom/foobnix/ui2/fragment/SearchFragment2$22;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/SearchFragment2$22;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$22$2;->val$item:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/AutoCompleteTextView;->setText(Ljava/lang/CharSequence;)V

    .line 628
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$22$2;->this$1:Lcom/foobnix/ui2/fragment/SearchFragment2$22;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/SearchFragment2$22;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchAndOrderAsync()V

    return-void
.end method
