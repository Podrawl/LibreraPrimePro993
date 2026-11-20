.class Lcom/foobnix/pdf/info/view/DragingDialogs$21$7;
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

    .line 2438
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$7;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$21;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$7;->val$number:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    .line 2440
    const-string p1, "%"

    const-string v0, ""

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 2442
    :try_start_0
    iget-object v3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$7;->val$number:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 2443
    const-string v4, "["

    invoke-virtual {v3, v4, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "]"

    invoke-virtual {v3, v4, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 2445
    invoke-virtual {v3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v5, ","

    const-string v6, "."

    if-nez v4, :cond_1

    :try_start_1
    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    .line 2455
    :cond_0
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_1

    .line 2446
    :cond_1
    :goto_0
    invoke-virtual {v3, p1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 2447
    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1

    const/high16 v0, 0x42c80000    # 100.0f

    cmpl-float v0, p1, v0

    if-lez v0, :cond_2

    .line 2449
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$7;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$21;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    sget v3, Lcom/foobnix/pdf/info/R$string;->incorrect_value:I

    invoke-static {v0, v3, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    .line 2450
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2452
    :cond_2
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$7;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$21;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p1

    float-to-int p1, v0

    div-int/lit8 p1, p1, 0x64
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    add-int/2addr p1, v2

    goto :goto_1

    :catch_0
    move-exception p1

    .line 2458
    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 2459
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$7;->val$number:Landroid/widget/EditText;

    const-string v0, "1"

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    move p1, v2

    .line 2462
    :goto_1
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/sys/TempHolder;->pageDelta:I

    if-eqz v0, :cond_3

    .line 2463
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/sys/TempHolder;->pageDelta:I

    sub-int/2addr p1, v0

    :cond_3
    if-ltz p1, :cond_4

    .line 2466
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$7;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$21;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v0

    if-gt p1, v0, :cond_4

    .line 2467
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$7;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$21;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onGoToPage(I)V

    .line 2468
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$7;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$21;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->grid:Landroid/widget/GridView;

    sub-int/2addr p1, v2

    invoke-virtual {v0, p1}, Landroid/widget/GridView;->setSelection(I)V

    .line 2469
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$7;->val$number:Landroid/widget/EditText;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/view/View;)V

    :cond_4
    return-void
.end method
