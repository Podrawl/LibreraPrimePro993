.class Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$50;
.super Ljava/lang/Object;
.source "DocumentWrapperUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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
.method public static synthetic $r8$lambda$swdIGzne4kanKdXkh3eRM-d1vLs(Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$50;I)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$50;->lambda$onClick$0(I)Z

    move-result p0

    return p0
.end method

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

    .line 1866
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$50;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$onClick$0(I)Z
    .locals 2

    .line 1871
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput p1, v0, Lcom/foobnix/model/AppState;->fullScreenMode:I

    .line 1872
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$50;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object p1, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->fullscreen:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$50;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->a:Lcom/foobnix/ui2/AdsFragmentActivity;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->fullScreenMode:I

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getFullScreenIcon(Landroid/app/Activity;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1874
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$50;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object p1, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isTextFormat()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1875
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$50;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object p1, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->onRefresh:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 1876
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$50;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object p1, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->restartActivity()V

    .line 1878
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$50;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object p1, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->a:Lcom/foobnix/ui2/AdsFragmentActivity;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->fullScreenMode:I

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->chooseFullScreen(Landroid/app/Activity;I)V

    const/4 p1, 0x1

    return p1
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1870
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$50;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$50$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$50$$ExternalSyntheticLambda0;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$50;)V

    .line 1880
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->fullScreenMode:I

    .line 1870
    invoke-static {v0, p1, v1, v2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->showFullScreenPopup(Landroid/app/Activity;Landroid/view/View;Lcom/foobnix/android/utils/IntegerResponse;I)V

    return-void
.end method
