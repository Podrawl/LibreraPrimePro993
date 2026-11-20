.class Lcom/foobnix/ui2/fragment/FavoritesFragment2$9$1;
.super Ljava/lang/Object;
.source "FavoritesFragment2.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/FavoritesFragment2$9;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/FavoritesFragment2$9;

.field final synthetic val$ids:Ljava/util/List;

.field final synthetic val$j:I


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/FavoritesFragment2$9;Ljava/util/List;I)V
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

    .line 198
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$9$1;->this$1:Lcom/foobnix/ui2/fragment/FavoritesFragment2$9;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$9$1;->val$ids:Ljava/util/List;

    iput p3, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$9$1;->val$j:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 201
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$9$1;->val$ids:Ljava/util/List;

    iget v1, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$9$1;->val$j:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p1, Lcom/foobnix/model/AppState;->sortByFavorite:I

    .line 202
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$9$1;->this$1:Lcom/foobnix/ui2/fragment/FavoritesFragment2$9;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/FavoritesFragment2$9;->this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->populate()V

    const/4 p1, 0x0

    return p1
.end method
