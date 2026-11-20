.class Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;
.super Ljava/lang/Object;
.source "DocumentWrapperUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->showOutline(Ljava/util/List;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

.field final synthetic val$list:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2048
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iput-object p2, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;->val$list:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 2052
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->a:Lcom/foobnix/ui2/AdsFragmentActivity;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    iget-object v2, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v2, v2, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->a:Lcom/foobnix/ui2/AdsFragmentActivity;

    sget v3, Lcom/foobnix/pdf/info/R$string;->book_is_open:I

    invoke-virtual {v2, v3}, Lcom/foobnix/ui2/AdsFragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v2, v2, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->a:Lcom/foobnix/ui2/AdsFragmentActivity;

    sget v4, Lcom/foobnix/pdf/info/R$string;->m_current_page:I

    invoke-virtual {v2, v4}, Lcom/foobnix/ui2/AdsFragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x1

    aput-object v2, v1, v4

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v5, v5, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v5}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPageFirst1()I

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x2

    aput-object v2, v1, v5

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/Apps;->accessibilityText(Landroid/content/Context;[Ljava/lang/String;)V

    .line 2054
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->progressDraw:Lcom/foobnix/pdf/info/view/ProgressDraw;

    iget-object v1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;->val$list:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/ProgressDraw;->updateDivs(Ljava/util/List;)V

    .line 2055
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->progressDraw:Lcom/foobnix/pdf/info/view/ProgressDraw;

    iget-object v1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v1, v1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v1

    sub-int/2addr v1, v4

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/ProgressDraw;->updatePageCount(I)V

    .line 2056
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->titleBar:Landroid/view/View;

    new-instance v1, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;

    iget-object v2, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v2, v2, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->onSeek:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    iget-object v4, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v4, v4, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v4}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v4

    invoke-direct {v1, v2, v4, v3}, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;-><init>(Landroid/widget/SeekBar$OnSeekBarChangeListener;IZ)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 2057
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->progressDraw:Lcom/foobnix/pdf/info/view/ProgressDraw;

    new-instance v1, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;

    iget-object v2, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v2, v2, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->onSeek:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    iget-object v4, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v4, v4, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v4}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v4

    invoke-direct {v1, v2, v4, v3}, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;-><init>(Landroid/widget/SeekBar$OnSeekBarChangeListener;IZ)V

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/ProgressDraw;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 2065
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isTextFormat()Z

    .line 2069
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->currentSeek:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2070
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->maxSeek:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2071
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->seekBar:Landroid/widget/SeekBar;

    invoke-virtual {v0, v3}, Landroid/widget/SeekBar;->setVisibility(I)V

    .line 2073
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->onCloseBook:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 2074
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->pagesCountIndicator:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2076
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->showHelp()V

    .line 2078
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->hideShowEditIcon()V

    .line 2080
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->updateSpeedLabel()V

    .line 2082
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->a:Lcom/foobnix/ui2/AdsFragmentActivity;

    iget-object v1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v1, v1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/view/DialogsPlaylist;->dispalyPlaylist(Landroid/app/Activity;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    .line 2083
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->parentParent:Landroid/view/View;

    iget-object v1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v1, v1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/view/HypenPanelHelper;->init(Landroid/view/View;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    .line 2085
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$55;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->showPagesHelper()V

    return-void
.end method
