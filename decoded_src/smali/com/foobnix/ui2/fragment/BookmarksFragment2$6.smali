.class Lcom/foobnix/ui2/fragment/BookmarksFragment2$6;
.super Ljava/lang/Object;
.source "BookmarksFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ui2/fragment/BookmarksFragment2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/BookmarksFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 192
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$6;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 196
    new-instance p1, Landroid/widget/PopupMenu;

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$6;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$6;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    iget-object v1, v1, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->exportBookmarks:Landroid/widget/TextView;

    invoke-direct {p1, v0, v1}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 198
    invoke-virtual {p1}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$string;->email:I

    invoke-interface {v0, v1}, Landroid/view/Menu;->add(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 199
    new-instance v1, Lcom/foobnix/ui2/fragment/BookmarksFragment2$6$1;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2$6$1;-><init>(Lcom/foobnix/ui2/fragment/BookmarksFragment2$6;)V

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 208
    invoke-virtual {p1}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$string;->file:I

    invoke-interface {v0, v1}, Landroid/view/Menu;->add(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 209
    new-instance v1, Lcom/foobnix/ui2/fragment/BookmarksFragment2$6$2;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2$6$2;-><init>(Lcom/foobnix/ui2/fragment/BookmarksFragment2$6;)V

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 218
    invoke-virtual {p1}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v0

    const-string v1, "JSON"

    invoke-interface {v0, v1}, Landroid/view/Menu;->add(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v0

    .line 219
    new-instance v1, Lcom/foobnix/ui2/fragment/BookmarksFragment2$6$3;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2$6$3;-><init>(Lcom/foobnix/ui2/fragment/BookmarksFragment2$6;)V

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 228
    invoke-virtual {p1}, Landroid/widget/PopupMenu;->show()V

    return-void
.end method
