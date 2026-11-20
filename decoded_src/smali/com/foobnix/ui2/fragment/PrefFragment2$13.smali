.class Lcom/foobnix/ui2/fragment/PrefFragment2$13;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

.field final synthetic val$columsCount:Landroid/widget/TextView;

.field final synthetic val$coverBigSize:Lcom/foobnix/pdf/info/view/CustomSeek;

.field final synthetic val$coverSmallSize:Lcom/foobnix/pdf/info/view/CustomSeek;

.field final synthetic val$max:I


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2;Landroid/widget/TextView;Lcom/foobnix/pdf/info/view/CustomSeek;ILcom/foobnix/pdf/info/view/CustomSeek;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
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
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 547
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$13;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$13;->val$columsCount:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$13;->val$coverSmallSize:Lcom/foobnix/pdf/info/view/CustomSeek;

    iput p4, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$13;->val$max:I

    iput-object p5, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$13;->val$coverBigSize:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 550
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$13;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 554
    :cond_0
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$13;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$13;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$string;->restore_defaults_full:I

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/foobnix/ui2/fragment/PrefFragment2$13$1;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/PrefFragment2$13$1;-><init>(Lcom/foobnix/ui2/fragment/PrefFragment2$13;)V

    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showOkDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method
