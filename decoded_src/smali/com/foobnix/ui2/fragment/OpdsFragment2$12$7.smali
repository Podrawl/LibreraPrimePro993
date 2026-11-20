.class Lcom/foobnix/ui2/fragment/OpdsFragment2$12$7;
.super Ljava/lang/Object;
.source "OpdsFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/OpdsFragment2$12;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$12;

.field final synthetic val$downlodsPath:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/OpdsFragment2$12;Landroid/widget/TextView;)V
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

    .line 478
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$7;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$12;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$7;->val$downlodsPath:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 482
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$7;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$12;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/OpdsFragment2$12;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->downlodsPath:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->chooseFolder(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;)Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;

    move-result-object p1

    new-instance v0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$7$1;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$7$1;-><init>(Lcom/foobnix/ui2/fragment/OpdsFragment2$12$7;)V

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->setOnSelectListener(Lcom/foobnix/android/utils/ResultResponse2;)V

    return-void
.end method
