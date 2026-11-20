.class Lcom/foobnix/pdf/info/view/DragingDialogs$21$5;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$21;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$21;

.field final synthetic val$number:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$21;Landroid/widget/EditText;)V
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

    .line 2406
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$5;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$21;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$5;->val$number:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 2409
    :try_start_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$5;->val$number:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2410
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 2411
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$5;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$21;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentOutline()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    .line 2412
    invoke-virtual {v1}, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->getTitleAsString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Page "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 2413
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$5;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$21;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget v0, v1, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->targetPage:I

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onGoToPage(I)V

    .line 2414
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$5;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$21;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->grid:Landroid/widget/GridView;

    iget v0, v1, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->targetPage:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v0}, Landroid/widget/GridView;->setSelection(I)V

    .line 2415
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$5;->val$number:Landroid/widget/EditText;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-void

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 2420
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method
