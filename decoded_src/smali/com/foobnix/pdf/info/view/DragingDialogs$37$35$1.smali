.class Lcom/foobnix/pdf/info/view/DragingDialogs$37$35$1;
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


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37$35;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 4438
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$35$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$35;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 4440
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const/4 v0, -0x1

    iput v0, p1, Lcom/foobnix/model/AppState;->remindRestTime:I

    .line 4441
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$35$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$35;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$37$35;->val$remindRestTime:Landroid/widget/TextView;

    sget v0, Lcom/foobnix/pdf/info/R$string;->never:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 4442
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$35$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$35;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$37$35;->val$remindRestTime:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    const/4 p1, 0x0

    return p1
.end method
