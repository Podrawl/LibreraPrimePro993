.class Lcom/foobnix/ui2/fragment/FavoritesFragment2$8;
.super Ljava/lang/Object;
.source "FavoritesFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/FavoritesFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/FavoritesFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 141
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 144
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->sortByFavoriteReverse:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->sortByFavoriteReverse:Z

    .line 145
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->onSort:Landroid/widget/ImageView;

    .line 146
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->sortByFavoriteReverse:Z

    if-eqz v0, :cond_0

    sget v0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_477_sort_attributes_alt:I

    goto :goto_0

    .line 147
    :cond_0
    sget v0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_476_sort_attributes:I

    .line 145
    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 148
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->sortOrder:Landroid/widget/ImageView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->sortByFavoriteReverse:Z

    if-eqz v0, :cond_1

    sget v0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_222_chevron_up:I

    goto :goto_1

    .line 149
    :cond_1
    sget v0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_221_chevron_down:I

    .line 148
    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 151
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->populate()V

    return-void
.end method
