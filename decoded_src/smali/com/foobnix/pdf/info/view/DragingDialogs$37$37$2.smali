.class Lcom/foobnix/pdf/info/view/DragingDialogs$37$37$2;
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

    .line 4535
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$37$2;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$37;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 4537
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->isRTLByDefault:Z

    .line 4538
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iput-boolean v0, p1, Lcom/foobnix/model/AppSP;->isRTL:Z

    .line 4539
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$37$2;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$37;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$37$37;->val$rtlText:Landroid/widget/TextView;

    sget v0, Lcom/foobnix/pdf/info/R$string;->right_to_left:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 4540
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$37$2;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$37;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$37$37;->val$rtlText:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 4542
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget v0, Lcom/foobnix/model/AppState;->TAP_PREV_PAGE:I

    iput v0, p1, Lcom/foobnix/model/AppState;->tapZoneTop:I

    .line 4543
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget v0, Lcom/foobnix/model/AppState;->TAP_NEXT_PAGE:I

    iput v0, p1, Lcom/foobnix/model/AppState;->tapZoneBottom:I

    .line 4544
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget v0, Lcom/foobnix/model/AppState;->TAP_NEXT_PAGE:I

    iput v0, p1, Lcom/foobnix/model/AppState;->tapZoneLeft:I

    .line 4545
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget v0, Lcom/foobnix/model/AppState;->TAP_PREV_PAGE:I

    iput v0, p1, Lcom/foobnix/model/AppState;->tapZoneRight:I

    const/4 p1, 0x0

    return p1
.end method
