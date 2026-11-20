.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$6;
.super Ljava/lang/Object;
.source "HorizontalViewActivity.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 224
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$6;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 228
    invoke-static {}, Lcom/foobnix/android/utils/Vibro;->vibrate()V

    .line 229
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$6;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v1, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-static {v0, p1, v1}, Lcom/foobnix/pdf/search/view/CloseAppDialog;->showOnLongClickDialog(Landroid/app/Activity;Landroid/view/View;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    .line 230
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$6;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->hideAds()V

    const/4 p1, 0x1

    return p1
.end method
