.class Lcom/foobnix/pdf/info/view/DragingDialogs$37$28$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$37$28;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$28;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37$28;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 4222
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$28$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$28;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 4224
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const/4 v0, -0x1

    iput v0, p1, Lcom/foobnix/model/AppState;->inactivityTime:I

    .line 4225
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$28$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$28;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$37$28;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$37;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    .line 4226
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    .line 4227
    invoke-virtual {p1, v0}, Landroid/view/Window;->clearFlags(I)V

    .line 4228
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$28$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$28;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$37$28;->val$inactivityTime:Landroid/widget/TextView;

    sget v0, Lcom/foobnix/pdf/info/R$string;->system:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 4229
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$28$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$28;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$37$28;->val$inactivityTime:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 4233
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppState;->inactivityTime:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v0, "FLAG_KEEP_SCREEN_ON"

    const-string v1, "clear"

    filled-new-array {v0, v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 4230
    const-string v0, "FLAG clearFlags"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    const/4 p1, 0x0

    return p1
.end method
