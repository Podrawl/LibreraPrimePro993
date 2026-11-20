.class Lcom/foobnix/ui2/fragment/FavoritesFragment2$9;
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

    .line 164
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$9;->this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 12

    const/16 v0, 0x9

    .line 168
    new-array v1, v0, [Ljava/lang/String;

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$9;->this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    .line 169
    invoke-virtual {v2}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    sget v3, Lcom/foobnix/pdf/info/R$string;->date_added:I

    invoke-virtual {v2, v3}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$9;->this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    .line 170
    invoke-virtual {v2}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    sget v4, Lcom/foobnix/pdf/info/R$string;->by_file_name:I

    invoke-virtual {v2, v4}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x1

    aput-object v2, v1, v4

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$9;->this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    .line 171
    invoke-virtual {v2}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    sget v5, Lcom/foobnix/pdf/info/R$string;->by_date:I

    invoke-virtual {v2, v5}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x2

    aput-object v2, v1, v5

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$9;->this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    .line 172
    invoke-virtual {v2}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    sget v6, Lcom/foobnix/pdf/info/R$string;->by_size:I

    invoke-virtual {v2, v6}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x3

    aput-object v2, v1, v6

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$9;->this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    .line 173
    invoke-virtual {v2}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    sget v7, Lcom/foobnix/pdf/info/R$string;->by_title:I

    invoke-virtual {v2, v7}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v7, 0x4

    aput-object v2, v1, v7

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$9;->this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    .line 174
    invoke-virtual {v2}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    sget v8, Lcom/foobnix/pdf/info/R$string;->by_author:I

    invoke-virtual {v2, v8}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v8, 0x5

    aput-object v2, v1, v8

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$9;->this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    .line 175
    invoke-virtual {v2}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    sget v9, Lcom/foobnix/pdf/info/R$string;->by_number_in_serie:I

    invoke-virtual {v2, v9}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v9, 0x6

    aput-object v2, v1, v9

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$9;->this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    .line 176
    invoke-virtual {v2}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    sget v10, Lcom/foobnix/pdf/info/R$string;->by_number_of_pages:I

    invoke-virtual {v2, v10}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v10, 0x7

    aput-object v2, v1, v10

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$9;->this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    .line 177
    invoke-virtual {v2}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    sget v11, Lcom/foobnix/pdf/info/R$string;->by_extension:I

    invoke-virtual {v2, v11}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v11, 0x8

    aput-object v2, v1, v11

    .line 168
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 180
    new-array v0, v0, [Ljava/lang/Integer;

    .line 181
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v3

    .line 182
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v4

    .line 183
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v5

    .line 184
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v6

    .line 185
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v7

    .line 186
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v8

    .line 187
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v9

    .line 188
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v10

    .line 189
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v11

    .line 180
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 192
    new-instance v2, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    iget-object v4, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$9;->this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    invoke-virtual {v4}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    invoke-direct {v2, v4, p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 193
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p1

    if-ge v3, p1, :cond_0

    .line 194
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 196
    invoke-virtual {v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v4

    .line 197
    invoke-virtual {v4, p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    new-instance v4, Lcom/foobnix/ui2/fragment/FavoritesFragment2$9$1;

    invoke-direct {v4, p0, v0, v3}, Lcom/foobnix/ui2/fragment/FavoritesFragment2$9$1;-><init>(Lcom/foobnix/ui2/fragment/FavoritesFragment2$9;Ljava/util/List;I)V

    .line 198
    invoke-virtual {p1, v4}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 207
    :cond_0
    invoke-virtual {v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->show()V

    return-void
.end method
