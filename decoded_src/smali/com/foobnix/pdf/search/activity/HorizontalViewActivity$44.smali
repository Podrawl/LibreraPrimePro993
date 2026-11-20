.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$44;
.super Ljava/lang/Object;
.source "HorizontalViewActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 1968
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$44;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1972
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$44;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->anchor:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$44;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    new-instance v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$44$1;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$44$1;-><init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$44;)V

    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogShowBookmarks(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V

    return-void
.end method
