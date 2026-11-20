.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$41;
.super Ljava/lang/Object;
.source "HorizontalViewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->showHelp()V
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

    .line 1874
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$41;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1878
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/foobnix/model/AppSP;->isFirstTimeHorizontal:Z

    .line 1879
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/foobnix/model/AppState;->isEditMode:Z

    .line 1880
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$41;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->hideShow()V

    .line 1881
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$41;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->lockModelImage:Landroid/widget/ImageView;

    invoke-static {v0}, Lcom/foobnix/android/utils/Views;->showHelpToast(Landroid/widget/ImageView;)V

    return-void
.end method
