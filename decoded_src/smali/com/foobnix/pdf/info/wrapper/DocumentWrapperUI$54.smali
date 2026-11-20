.class Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$54;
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

    .line 2023
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$54;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 2027
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/foobnix/model/AppSP;->isCrop:Z

    .line 2028
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const/16 v1, 0x32

    iput v1, p1, Lcom/foobnix/model/AppState;->cutP:I

    .line 2029
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppSP;->isCut:Z

    xor-int/lit8 v1, v1, 0x1

    iput-boolean v1, p1, Lcom/foobnix/model/AppSP;->isCut:Z

    .line 2031
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$54;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object p1, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->crop:Lcom/foobnix/pdf/info/view/UnderlineImageView;

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppSP;->isCut:Z

    if-eqz v1, :cond_0

    const/16 v1, 0x8

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/UnderlineImageView;->setVisibility(I)V

    .line 2033
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$54;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object p1, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onCrop()V

    .line 2034
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$54;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object p1, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->updateRendering()V

    .line 2035
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$54;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object p1, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->alignDocument()V

    .line 2037
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$54;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->updateUI()V

    .line 2039
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$54;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object p1, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->progressDraw:Lcom/foobnix/pdf/info/view/ProgressDraw;

    iget-object v1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$54;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v1, v1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/ProgressDraw;->updatePageCount(I)V

    .line 2040
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$54;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object p1, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->titleBar:Landroid/view/View;

    new-instance v1, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;

    iget-object v2, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$54;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v2, v2, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->onSeek:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    iget-object v3, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$54;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v3, v3, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v3}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v3

    invoke-direct {v1, v2, v3, v0}, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;-><init>(Landroid/widget/SeekBar$OnSeekBarChangeListener;IZ)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 2041
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$54;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object p1, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->progressDraw:Lcom/foobnix/pdf/info/view/ProgressDraw;

    new-instance v1, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;

    iget-object v2, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$54;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v2, v2, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->onSeek:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    iget-object v3, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$54;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v3, v3, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v3}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v3

    invoke-direct {v1, v2, v3, v0}, Lcom/foobnix/pdf/info/view/HorizontallSeekTouchEventListener;-><init>(Landroid/widget/SeekBar$OnSeekBarChangeListener;IZ)V

    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/ProgressDraw;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method
