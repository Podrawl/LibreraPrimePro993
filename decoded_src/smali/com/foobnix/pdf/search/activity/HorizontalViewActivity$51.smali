.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$51;
.super Ljava/lang/Object;
.source "HorizontalViewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 2580
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$51;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 2585
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$51;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->onBC:Lcom/foobnix/pdf/info/view/UnderlineImageView;

    invoke-static {v0}, Lcom/foobnix/pdf/search/activity/ViewBinder;->updateBrightness(Lcom/foobnix/pdf/info/view/UnderlineImageView;)V

    .line 2588
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$51;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->createAdapter()V

    .line 2590
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$51;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->loadUI()V

    .line 2591
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$51;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$51;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getCurentPage()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->onGoToPage(I)V

    return-void
.end method
