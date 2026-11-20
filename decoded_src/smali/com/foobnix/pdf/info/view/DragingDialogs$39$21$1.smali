.class Lcom/foobnix/pdf/info/view/DragingDialogs$39$21$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$39$21;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$21;

.field final synthetic val$key:I


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39$21;I)V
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

    .line 4994
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$21$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$21;

    iput p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$21$1;->val$key:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 4996
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p1

    iget v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$21$1;->val$key:I

    iput v0, p1, Lcom/foobnix/pdf/info/model/BookCSS;->textAlign:I

    .line 4997
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$21$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$21;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$39$21;->val$textAlign:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$21$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$21;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$21;->val$alignConst:Ljava/util/Map;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->textAlign:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->underline(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    return p1
.end method
