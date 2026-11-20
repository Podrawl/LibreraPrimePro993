.class Lcom/foobnix/pdf/info/view/DragingDialogs$39$19;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$39;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$39;

.field final synthetic val$fontsFolder:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;Landroid/widget/TextView;)V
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

    .line 4952
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$19;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$39;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$19;->val$fontsFolder:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 4954
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$19;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$39;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    check-cast p1, Landroidx/fragment/app/FragmentActivity;

    .line 4955
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->fontFolder:Ljava/lang/String;

    .line 4954
    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->chooseFolder(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;)Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;

    move-result-object p1

    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$19$1;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$19$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39$19;)V

    .line 4956
    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->setOnSelectListener(Lcom/foobnix/android/utils/ResultResponse2;)V

    return-void
.end method
