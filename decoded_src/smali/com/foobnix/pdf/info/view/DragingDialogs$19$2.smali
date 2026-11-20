.class Lcom/foobnix/pdf/info/view/DragingDialogs$19$2;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$19;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

.field final synthetic val$updateConfigRunnable:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19;Ljava/lang/Runnable;)V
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

    .line 1711
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$2;->val$updateConfigRunnable:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 1713
    new-instance v0, Landroid/widget/PopupMenu;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 1715
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v1, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_695_text_background:I

    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 1716
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->annotationTextColor:Ljava/lang/String;

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 1718
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_104_underline:I

    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 1719
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/model/AppState;->annotationTextColor:Ljava/lang/String;

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 1721
    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object v2, v2, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v3, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_105_strikethrough:I

    invoke-virtual {v2, v3}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 1722
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/model/AppState;->annotationTextColor:Ljava/lang/String;

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 1724
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v3

    sget v4, Lcom/foobnix/pdf/info/R$string;->highlight_of_text:I

    .line 1725
    invoke-interface {v3, v4}, Landroid/view/Menu;->add(I)Landroid/view/MenuItem;

    move-result-object v3

    .line 1726
    invoke-interface {v3, p1}, Landroid/view/MenuItem;->setIcon(Landroid/graphics/drawable/Drawable;)Landroid/view/MenuItem;

    move-result-object p1

    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$19$2$1;

    invoke-direct {v3, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$19$2$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19$2;)V

    .line 1727
    invoke-interface {p1, v3}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 1734
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p1

    sget v3, Lcom/foobnix/pdf/info/R$string;->underline_of_text:I

    .line 1735
    invoke-interface {p1, v3}, Landroid/view/Menu;->add(I)Landroid/view/MenuItem;

    move-result-object p1

    .line 1736
    invoke-interface {p1, v1}, Landroid/view/MenuItem;->setIcon(Landroid/graphics/drawable/Drawable;)Landroid/view/MenuItem;

    move-result-object p1

    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$19$2$2;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$19$2$2;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19$2;)V

    .line 1737
    invoke-interface {p1, v1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 1744
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$string;->strikethrough_of_text:I

    .line 1745
    invoke-interface {p1, v1}, Landroid/view/Menu;->add(I)Landroid/view/MenuItem;

    move-result-object p1

    .line 1746
    invoke-interface {p1, v2}, Landroid/view/MenuItem;->setIcon(Landroid/graphics/drawable/Drawable;)Landroid/view/MenuItem;

    move-result-object p1

    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$19$2$3;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$19$2$3;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19$2;)V

    .line 1747
    invoke-interface {p1, v1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 1754
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->show()V

    .line 1756
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object p1, p1, Lcom/foobnix/model/AppState;->annotationTextColor:Ljava/lang/String;

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    invoke-static {v0, p1}, Lcom/foobnix/pdf/info/wrapper/PopupHelper;->initIcons(Landroid/widget/PopupMenu;I)V

    return-void
.end method
