.class Lcom/foobnix/pdf/info/view/DragingDialogs$14$5;
.super Landroid/os/Handler;
.source "DragingDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$14;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

.field final synthetic val$adapter:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;

.field final synthetic val$count:I

.field final synthetic val$gridView:Landroid/widget/GridView;

.field final synthetic val$searchingMsg:Landroid/widget/TextView;

.field final synthetic val$searchingString:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$14;Landroid/os/Looper;Lcom/foobnix/pdf/info/view/MyProgressBar;Landroid/widget/GridView;Landroid/widget/TextView;Ljava/lang/String;ILcom/foobnix/android/utils/BaseItemLayoutAdapter;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 1449
    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$5;->val$MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$5;->val$gridView:Landroid/widget/GridView;

    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$5;->val$searchingMsg:Landroid/widget/TextView;

    iput-object p6, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$5;->val$searchingString:Ljava/lang/String;

    iput p7, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$5;->val$count:I

    iput-object p8, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$5;->val$adapter:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    .line 1451
    iget p1, p1, Landroid/os/Message;->what:I

    .line 1452
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Receive page"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1453
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$5;->val$MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/MyProgressBar;->setVisibility(I)V

    .line 1454
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$5;->val$gridView:Landroid/widget/GridView;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/GridView;->setVisibility(I)V

    const/4 v0, -0x1

    if-ge p1, v0, :cond_0

    .line 1457
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$5;->val$searchingMsg:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1458
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$5;->val$searchingMsg:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$5;->val$searchingString:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "/"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$5;->val$count:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_0
    if-ne p1, v0, :cond_2

    .line 1463
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$5;->val$adapter:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;

    invoke-virtual {v0}, Lcom/foobnix/android/utils/BaseItemLayoutAdapter;->getItems()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_1

    .line 1464
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$5;->val$searchingMsg:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1465
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$5;->val$searchingMsg:Landroid/widget/TextView;

    sget v1, Lcom/foobnix/pdf/info/R$string;->msg_no_text_found:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0

    .line 1467
    :cond_1
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$5;->val$searchingMsg:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_2
    :goto_0
    const v0, 0x7fffffff

    if-ne p1, v0, :cond_3

    .line 1472
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$5;->val$adapter:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;

    invoke-virtual {p1}, Lcom/foobnix/android/utils/BaseItemLayoutAdapter;->notifyDataSetChanged()V

    return-void

    :cond_3
    if-ltz p1, :cond_4

    .line 1477
    invoke-static {p1}, Lcom/foobnix/pdf/info/PageUrl;->realToFake(I)I

    move-result p1

    .line 1478
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$5;->val$searchingMsg:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1479
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$5;->val$adapter:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;

    invoke-virtual {v0}, Lcom/foobnix/android/utils/BaseItemLayoutAdapter;->getItems()Ljava/util/List;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1480
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$5;->val$adapter:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;

    invoke-virtual {p1}, Lcom/foobnix/android/utils/BaseItemLayoutAdapter;->notifyDataSetChanged()V

    :cond_4
    return-void
.end method
