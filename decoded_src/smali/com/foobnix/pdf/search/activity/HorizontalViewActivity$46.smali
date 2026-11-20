.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$46;
.super Ljava/lang/Object;
.source "HorizontalViewActivity.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->hideShow(Z)V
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

    .line 2132
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$46;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 1

    const/4 p1, 0x0

    .line 2145
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$46;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->actionBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2146
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$46;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->bottomBar:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 2150
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$46;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->parentParent:Landroid/view/View;

    invoke-static {v0}, Lcom/foobnix/android/utils/Keyboards;->invalidateEink(Landroid/view/View;)V

    .line 2152
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$46;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-static {v0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->-$$Nest$mttsFixPosition(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 2154
    new-array p1, p1, [Ljava/lang/Object;

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method
