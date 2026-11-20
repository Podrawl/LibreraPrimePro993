.class Lcom/foobnix/ui2/fragment/BookmarksFragment2$8;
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

    .line 242
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 246
    new-instance p1, Landroid/widget/PopupMenu;

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->importBookmarks:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    iget-object v1, v1, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->importBookmarks:Landroid/widget/TextView;

    invoke-direct {p1, v0, v1}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 248
    invoke-virtual {p1}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v0

    const-string v1, "JSON"

    invoke-interface {v0, v1}, Landroid/view/Menu;->add(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v0

    .line 249
    new-instance v1, Lcom/foobnix/ui2/fragment/BookmarksFragment2$8$1;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2$8$1;-><init>(Lcom/foobnix/ui2/fragment/BookmarksFragment2$8;)V

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 265
    invoke-virtual {p1}, Landroid/widget/PopupMenu;->show()V

    return-void
.end method
