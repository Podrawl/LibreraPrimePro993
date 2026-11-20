.class Lcom/foobnix/pdf/info/view/DragingDialogs$37$28$2;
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

.field final synthetic val$number:I


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37$28;I)V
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

    .line 4242
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$28$2;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$28;

    iput p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$28$2;->val$number:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 4244
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$28$2;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$28;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$37$28;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$37;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    .line 4245
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    .line 4246
    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 4248
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$28$2;->val$number:I

    iput v0, p1, Lcom/foobnix/model/AppState;->inactivityTime:I

    .line 4249
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$28$2;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$28;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$37$28;->val$inactivityTime:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->inactivityTime:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4250
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$28$2;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$28;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$37$28;->val$inactivityTime:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 4254
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppState;->inactivityTime:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v0, "FLAG_KEEP_SCREEN_ON"

    const-string v1, "add"

    filled-new-array {v0, v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 4251
    const-string v0, "FLAG clearFlags"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    const/4 p1, 0x0

    return p1
.end method
