.class Lcom/foobnix/pdf/info/view/DragingDialogs$37$26$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$37$26;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$26;

.field final synthetic val$quality:F


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37$26;F)V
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

    .line 4157
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$26$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$26;

    iput p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$26$1;->val$quality:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 3

    .line 4159
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$26$1;->val$quality:F

    iput v0, p1, Lcom/foobnix/model/AppState;->pageQuality:F

    .line 4160
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$26$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$26;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$37$26;->val$pageQuality:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->pageQuality:F

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4161
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$26$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$26;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$37$26;->val$pageQuality:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    const/4 p1, 0x0

    return p1
.end method
