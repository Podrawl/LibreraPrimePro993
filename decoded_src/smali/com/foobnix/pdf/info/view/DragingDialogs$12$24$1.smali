.class Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;

.field final synthetic val$ttsSpeakPath:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;Landroid/widget/TextView;)V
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

    .line 1235
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$1;->val$ttsSpeakPath:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1238
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$12;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$12;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    check-cast p1, Landroidx/fragment/app/FragmentActivity;

    .line 1239
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->ttsSpeakPath:Ljava/lang/String;

    .line 1238
    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->chooseFolder(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;)Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;

    move-result-object p1

    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$1$1;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$1$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$1;)V

    .line 1240
    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->setOnSelectListener(Lcom/foobnix/android/utils/ResultResponse2;)V

    return-void
.end method
