.class Lcom/foobnix/ui2/fragment/PrefFragment2$19$1;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2$19;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$19;

.field final synthetic val$j:I


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2$19;I)V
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

    .line 725
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$19$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$19;

    iput p2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$19$1;->val$j:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 730
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget-object v0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->orientationIds:Ljava/util/List;

    iget v1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$19$1;->val$j:I

    .line 731
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p1, Lcom/foobnix/model/AppState;->orientation:I

    .line 733
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$19$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$19;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$19;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-static {p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->-$$Nest$fgetscreenOrientation(Lcom/foobnix/ui2/fragment/PrefFragment2;)Landroid/widget/TextView;

    move-result-object p1

    sget-object v0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->orientationTexts:Ljava/util/List;

    iget v1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$19$1;->val$j:I

    .line 734
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 733
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 736
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$19$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$19;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$19;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-static {p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->-$$Nest$fgetscreenOrientation(Lcom/foobnix/ui2/fragment/PrefFragment2;)Landroid/widget/TextView;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 738
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$19$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$19;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$19;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    .line 739
    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    .line 738
    invoke-static {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->doRotation(Landroid/app/Activity;)V

    const/4 p1, 0x0

    return p1
.end method
