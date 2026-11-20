.class Lcom/foobnix/pdf/info/view/DragingDialogs$43$18;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$43;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

.field final synthetic val$textFontName:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;Landroid/widget/TextView;)V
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

    .line 5395
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$18;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$18;->val$textFontName:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 5397
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/model/BookCSS;->getAllFontsPacks()Ljava/util/List;

    move-result-object v0

    .line 5398
    new-instance v1, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$18;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object v2, v2, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2, p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 5399
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;

    .line 5400
    iget-object v2, v0, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;->normalFont:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "pack.normalFont"

    invoke-static {v3, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 5401
    invoke-virtual {v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v2

    iget-object v3, v0, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;->dispalyName:Ljava/lang/String;

    iget-object v4, v0, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;->normalFont:Ljava/lang/String;

    .line 5402
    invoke-virtual {v2, v3, v4}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(Ljava/lang/String;Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v2

    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$43$18$1;

    invoke-direct {v3, p0, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$18$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43$18;Lcom/foobnix/pdf/info/model/BookCSS$FontPack;)V

    .line 5403
    invoke-virtual {v2, v3}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    goto :goto_0

    .line 5411
    :cond_0
    invoke-virtual {v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->show()V

    return-void
.end method
