.class Lcom/foobnix/ui2/fragment/SearchFragment2$26;
.super Ljava/lang/Object;
.source "SearchFragment2.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/SearchFragment2;->sortByPopup(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

.field final synthetic val$sortBy:Lcom/foobnix/ui2/AppDB$SORT_BY;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/SearchFragment2;Lcom/foobnix/ui2/AppDB$SORT_BY;)V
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

    .line 1037
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$26;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$26;->val$sortBy:Lcom/foobnix/ui2/AppDB$SORT_BY;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 1040
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$26;->val$sortBy:Lcom/foobnix/ui2/AppDB$SORT_BY;

    invoke-virtual {v0}, Lcom/foobnix/ui2/AppDB$SORT_BY;->getIndex()I

    move-result v0

    iput v0, p1, Lcom/foobnix/model/AppState;->sortBy:I

    .line 1041
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$26;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchAndOrderAsync()V

    const/4 p1, 0x0

    return p1
.end method
