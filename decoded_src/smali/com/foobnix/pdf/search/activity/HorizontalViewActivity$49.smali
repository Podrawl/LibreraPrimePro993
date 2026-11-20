.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$49;
.super Ljava/lang/Object;
.source "HorizontalViewActivity.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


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

    .line 2497
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$49;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    .line 2510
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$49;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->viewPager:Lcom/foobnix/pdf/search/view/VerticalViewPager;

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lcom/foobnix/pdf/search/view/VerticalViewPager;->setCurrentItem(IZ)V

    .line 2511
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$49;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iput v0, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->flippingTimer:I

    .line 2513
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppState;->isEditMode:Z

    if-eqz p1, :cond_0

    if-nez p3, :cond_0

    .line 2514
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->isEditMode:Z

    .line 2515
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$49;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->hideShow()V

    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method
