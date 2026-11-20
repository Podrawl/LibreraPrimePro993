.class Lcom/foobnix/pdf/info/view/DragingDialogs$43$28;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$43;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

.field final synthetic val$onNigthColorImage:Landroid/widget/ImageView;

.field final synthetic val$textNigthColor:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;Landroid/widget/TextView;Landroid/widget/ImageView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 5564
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$28;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$28;->val$textNigthColor:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$28;->val$onNigthColorImage:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 9

    .line 5566
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppState;->isUseBGImageNight:Z

    xor-int/lit8 v7, p1, 0x1

    .line 5567
    new-instance v0, Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$28;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Landroidx/fragment/app/FragmentActivity;

    .line 5569
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget v3, p1, Lcom/foobnix/model/AppState;->colorNigthText:I

    .line 5570
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget v4, p1, Lcom/foobnix/model/AppState;->colorNigthBg:I

    .line 5571
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget v5, p1, Lcom/foobnix/model/AppState;->colorNigthForeground:I

    new-instance v8, Lcom/foobnix/pdf/info/view/DragingDialogs$43$28$1;

    invoke-direct {v8, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$28$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43$28;)V

    const/4 v2, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v0 .. v8}, Lcom/foobnix/pdf/info/widget/ColorsDialog;-><init>(Landroidx/fragment/app/FragmentActivity;ZIIIZZLcom/foobnix/pdf/info/widget/ColorsDialog$ColorsDialogResult;)V

    return-void
.end method
