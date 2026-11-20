.class Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Lcom/foobnix/pdf/info/widget/ColorsDialog$ColorsDialogResult;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 5865
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1$1;->this$2:Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChooseColor(III)V
    .locals 1

    .line 5870
    iget-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1$1;->this$2:Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;

    iget-object p3, p3, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;->val$t1Img:Landroid/widget/TextView;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 5871
    iget-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1$1;->this$2:Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;

    iget-object p3, p3, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;->val$t1Img:Landroid/widget/TextView;

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 5873
    iget-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1$1;->this$2:Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;

    iget-object p3, p3, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;->val$t2BG:Landroid/widget/TextView;

    invoke-static {p2}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->colorToString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->underline(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5875
    iget-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1$1;->this$2:Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;

    iget-object p3, p3, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;->val$t3Text:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->colorToString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->underline(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5878
    iget-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1$1;->this$2:Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;

    iget-object p3, p3, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;->val$t2BG:Landroid/widget/TextView;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 5879
    iget-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1$1;->this$2:Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;

    iget-object p3, p3, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;->val$t3Text:Landroid/widget/TextView;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 5881
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1$1;->this$2:Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;->val$name:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, ","

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-static {p2}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->colorToString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 5882
    invoke-static {p1}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->colorToString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1$1;->this$2:Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;

    iget-object p2, p2, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;->val$split:[Ljava/lang/String;

    const/4 p3, 0x3

    aget-object p2, p2, p3

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 5884
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1$1;->this$2:Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;

    iget-object p2, p2, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;->val$child:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    return-void
.end method
