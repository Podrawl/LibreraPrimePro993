.class Lcom/foobnix/pdf/info/view/DragingDialogs$39$3$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$39$3;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$3;

.field final synthetic val$j:I


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39$3;I)V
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

    .line 4664
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$3$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$3;

    iput p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$3$1;->val$j:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 4666
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p1

    iget v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$3$1;->val$j:I

    iput v0, p1, Lcom/foobnix/pdf/info/model/BookCSS;->documentStyle:I

    .line 4667
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$3$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$3;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$39$3;->val$docStyle:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$3$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$3;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$3;->val$docStyles:Ljava/util/List;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->documentStyle:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4668
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$3$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$3;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$39$3;->val$docStyle:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    const/4 p1, 0x0

    return p1
.end method
