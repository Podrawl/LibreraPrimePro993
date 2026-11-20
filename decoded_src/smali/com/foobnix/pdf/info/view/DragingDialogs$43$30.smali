.class Lcom/foobnix/pdf/info/view/DragingDialogs$43$30;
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

.field final synthetic val$colorsLine:Ljava/lang/Runnable;

.field final synthetic val$onDayColorImage:Landroid/widget/ImageView;

.field final synthetic val$onNigthColorImage:Landroid/widget/ImageView;

.field final synthetic val$textDayColor:Landroid/widget/TextView;

.field final synthetic val$textNigthColor:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/ImageView;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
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

    .line 5741
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$30;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$30;->val$textDayColor:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$30;->val$textNigthColor:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$30;->val$onDayColorImage:Landroid/widget/ImageView;

    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$30;->val$onNigthColorImage:Landroid/widget/ImageView;

    iput-object p6, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$30;->val$colorsLine:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 5744
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$30;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$30;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v1, Lcom/foobnix/pdf/info/R$string;->restore_defaults_full:I

    .line 5745
    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$30$1;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$30$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43$30;)V

    .line 5744
    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showOkDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method
