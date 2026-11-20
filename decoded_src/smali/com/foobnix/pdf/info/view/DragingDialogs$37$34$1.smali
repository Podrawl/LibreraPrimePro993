.class Lcom/foobnix/pdf/info/view/DragingDialogs$37$34$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$37$34;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$34;

.field final synthetic val$number:I


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37$34;I)V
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

    .line 4409
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$34$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$34;

    iput p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$34$1;->val$number:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 4411
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$34$1;->val$number:I

    iput v0, p1, Lcom/foobnix/model/AppState;->allocatedMemorySize:I

    .line 4412
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$34$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$34;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$37$34;->val$allocatedMemorySize:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 4413
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->allocatedMemorySize:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "Mb"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4412
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4414
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$34$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$34;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$37$34;->val$allocatedMemorySize:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    const/4 p1, 0x0

    return p1
.end method
