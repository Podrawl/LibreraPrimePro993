.class Lcom/foobnix/pdf/info/view/DragingDialogs$43$18$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$43$18;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$18;

.field final synthetic val$pack:Lcom/foobnix/pdf/info/model/BookCSS$FontPack;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43$18;Lcom/foobnix/pdf/info/model/BookCSS$FontPack;)V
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

    .line 5403
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$18$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$18;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$18$1;->val$pack:Lcom/foobnix/pdf/info/model/BookCSS$FontPack;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 5405
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$18$1;->val$pack:Lcom/foobnix/pdf/info/model/BookCSS$FontPack;

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/model/BookCSS;->resetAll(Lcom/foobnix/pdf/info/model/BookCSS$FontPack;)V

    .line 5406
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$18$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$18;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$18;->val$textFontName:Landroid/widget/TextView;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->displayFontName:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/TxtUtils;->underline(Landroid/widget/TextView;Ljava/lang/String;)Landroid/widget/TextView;

    const/4 p1, 0x0

    return p1
.end method
