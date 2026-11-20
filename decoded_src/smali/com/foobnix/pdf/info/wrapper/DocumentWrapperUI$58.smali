.class Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$58;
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

    .line 2157
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$58;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 2161
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$58;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->a:Lcom/foobnix/ui2/AdsFragmentActivity;

    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$58;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object p1, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v1

    new-instance v2, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$58$1;

    invoke-direct {v2, p0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$58$1;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$58;)V

    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$58;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object p1, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    .line 2171
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPage()I

    move-result p1

    add-int/lit8 v3, p1, -0x1

    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$58;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v4, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    new-instance v5, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$58$2;

    invoke-direct {v5, p0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$58$2;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$58;)V

    .line 2161
    invoke-static/range {v0 .. v5}, Lcom/foobnix/pdf/info/widget/ShareDialog;->show(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;ILcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V

    .line 2179
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$58;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object p1, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->a:Lcom/foobnix/ui2/AdsFragmentActivity;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->hideNavigation(Landroid/app/Activity;)V

    .line 2180
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$58;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->hideAds()V

    return-void
.end method
