.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27$1;
.super Ljava/lang/Object;
.source "HorizontalViewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 845
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27$1;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 849
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27$1;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getCurrentBook()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 850
    sget v0, Lcom/foobnix/sys/TempHolder;->listHash:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/foobnix/sys/TempHolder;->listHash:I

    .line 851
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27$1;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getCurrentBook()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/foobnix/ui2/AppDB;->deleteBy(Ljava/lang/String;)V

    .line 852
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27$1;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    :cond_0
    return-void
.end method
