.class Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$14;
.super Ljava/lang/Object;
.source "DocumentWrapperUI.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 243
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$14;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 247
    invoke-static {}, Lcom/foobnix/android/utils/Vibro;->vibrate()V

    .line 248
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$14;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->a:Lcom/foobnix/ui2/AdsFragmentActivity;

    iget-object v1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$14;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->getController()Lcom/foobnix/pdf/info/wrapper/DocumentController;

    move-result-object v1

    invoke-static {v0, p1, v1}, Lcom/foobnix/pdf/search/view/CloseAppDialog;->showOnLongClickDialog(Landroid/app/Activity;Landroid/view/View;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    .line 249
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$14;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->hideAds()V

    const/4 p1, 0x1

    return p1
.end method
