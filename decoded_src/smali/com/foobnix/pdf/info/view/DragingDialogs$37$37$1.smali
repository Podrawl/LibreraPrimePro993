.class Lcom/foobnix/pdf/info/view/DragingDialogs$37$37$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$37$37;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$37;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37$37;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 4518
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$37$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$37;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 4520
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->isRTLByDefault:Z

    .line 4521
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iput-boolean v0, p1, Lcom/foobnix/model/AppSP;->isRTL:Z

    .line 4522
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$37$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$37;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$37$37;->val$rtlText:Landroid/widget/TextView;

    sget v1, Lcom/foobnix/pdf/info/R$string;->left_to_rigth:I

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(I)V

    .line 4523
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$37$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$37;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$37$37;->val$rtlText:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 4525
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget v1, Lcom/foobnix/model/AppState;->TAP_PREV_PAGE:I

    iput v1, p1, Lcom/foobnix/model/AppState;->tapZoneTop:I

    .line 4526
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget v1, Lcom/foobnix/model/AppState;->TAP_NEXT_PAGE:I

    iput v1, p1, Lcom/foobnix/model/AppState;->tapZoneBottom:I

    .line 4527
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget v1, Lcom/foobnix/model/AppState;->TAP_PREV_PAGE:I

    iput v1, p1, Lcom/foobnix/model/AppState;->tapZoneLeft:I

    .line 4528
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget v1, Lcom/foobnix/model/AppState;->TAP_NEXT_PAGE:I

    iput v1, p1, Lcom/foobnix/model/AppState;->tapZoneRight:I

    return v0
.end method
