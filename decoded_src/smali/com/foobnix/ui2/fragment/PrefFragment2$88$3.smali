.class Lcom/foobnix/ui2/fragment/PrefFragment2$88$3;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2$88;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$88;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2$88;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2540
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$88$3;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$88;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    .line 2543
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$88$3;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$88;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$88;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->hideNavigation(Landroid/app/Activity;)V

    return-void
.end method
