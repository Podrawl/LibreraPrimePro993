.class Lcom/foobnix/ui2/fragment/SearchFragment2$6;
.super Ljava/lang/Object;
.source "SearchFragment2.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ui2/fragment/SearchFragment2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/foobnix/android/utils/ResultResponse<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 239
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$6;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResultRecive(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 239
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/fragment/SearchFragment2$6;->onResultRecive(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public onResultRecive(Ljava/lang/String;)Z
    .locals 2

    .line 242
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$6;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object v1, v0, Lcom/foobnix/ui2/fragment/SearchFragment2;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->findLastVisibleItemPosition()I

    move-result v1

    iput v1, v0, Lcom/foobnix/ui2/fragment/SearchFragment2;->rememberPos:I

    .line 243
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$6;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->libraryMode:I

    invoke-static {v1}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->getByMode(I)Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lcom/foobnix/ui2/fragment/SearchFragment2;->-$$Nest$monMetaInfoClick(Lcom/foobnix/ui2/fragment/SearchFragment2;Lcom/foobnix/ui2/AppDB$SEARCH_IN;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method
