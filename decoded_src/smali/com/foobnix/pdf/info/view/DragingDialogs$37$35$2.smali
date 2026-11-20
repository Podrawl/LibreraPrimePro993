.class Lcom/foobnix/pdf/info/view/DragingDialogs$37$35$2;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$37$35;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$35;

.field final synthetic val$j:I


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37$35;I)V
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

    .line 4451
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$35$2;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$35;

    iput p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$35$2;->val$j:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 4453
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$35$2;->val$j:I

    iput v0, p1, Lcom/foobnix/model/AppState;->remindRestTime:I

    .line 4454
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$35$2;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$35;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$37$35;->val$remindRestTime:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4455
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->remindRestTime:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$35$2;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$35;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$37$35;->val$minutesString:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4454
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4456
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$35$2;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$35;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$37$35;->val$remindRestTime:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    const/4 p1, 0x0

    return p1
.end method
