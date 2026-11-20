.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$47;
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

    .line 2166
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$47;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 1

    .line 2179
    :try_start_0
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$47;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->actionBar:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2180
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$47;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->bottomBar:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 2183
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$47;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->parentParent:Landroid/view/View;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->invalidateEink(Landroid/view/View;)V

    .line 2185
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$47;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-static {p1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->-$$Nest$mttsFixPosition(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 2187
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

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
