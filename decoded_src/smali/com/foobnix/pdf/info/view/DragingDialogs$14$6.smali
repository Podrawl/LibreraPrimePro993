.class Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$14;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$14;

.field final synthetic val$MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

.field final synthetic val$adapter:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;

.field final synthetic val$gridView:Landroid/widget/GridView;

.field final synthetic val$hMessage:Landroid/os/Handler;

.field final synthetic val$searchEdit:Landroid/widget/EditText;

.field final synthetic val$searchingMsg:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$14;Landroid/widget/EditText;Landroid/widget/TextView;Lcom/foobnix/pdf/info/view/MyProgressBar;Landroid/widget/GridView;Lcom/foobnix/android/utils/BaseItemLayoutAdapter;Landroid/os/Handler;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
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
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1485
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$14;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;->val$searchEdit:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;->val$searchingMsg:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;->val$MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;->val$gridView:Landroid/widget/GridView;

    iput-object p6, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;->val$adapter:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;

    iput-object p7, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;->val$hMessage:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 9

    .line 1487
    sget-boolean p1, Lcom/foobnix/sys/TempHolder;->isSeaching:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 1488
    sput-boolean v0, Lcom/foobnix/sys/TempHolder;->isSeaching:Z

    return-void

    .line 1491
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;->val$searchEdit:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1492
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1493
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$14;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$14;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$string;->please_enter_more_characters_to_search:I

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 1495
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 1498
    :cond_1
    const-string v1, "["

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const-string v3, ":"

    const-string v4, "]"

    if-eqz v2, :cond_2

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 1499
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "[1:"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$14;

    iget-object v2, v2, Lcom/foobnix/pdf/info/view/DragingDialogs$14;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1500
    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;->val$searchEdit:Landroid/widget/EditText;

    invoke-virtual {v2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1503
    :cond_3
    const-string v2, "(.*?)\\[(\\d+):(\\d+)\\]"

    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v2

    .line 1504
    invoke-virtual {v2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 1506
    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$14;

    iget-object v2, v2, Lcom/foobnix/pdf/info/view/DragingDialogs$14;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    .line 1508
    :try_start_0
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_8

    const/4 v2, 0x1

    .line 1509
    invoke-virtual {p1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x2

    .line 1510
    invoke-virtual {p1, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    const/4 v7, 0x3

    .line 1511
    invoke-virtual {p1, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-gt v6, p1, :cond_4

    if-ge v6, v2, :cond_5

    :cond_4
    move v6, v2

    :cond_5
    if-lt p1, v6, :cond_6

    .line 1526
    iget-object v7, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$14;

    iget-object v7, v7, Lcom/foobnix/pdf/info/view/DragingDialogs$14;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v7}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v7

    if-le p1, v7, :cond_7

    .line 1527
    :cond_6
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$14;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$14;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result p1

    .line 1530
    :cond_7
    iget-object v7, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;->val$searchEdit:Landroid/widget/EditText;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1532
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v5, v1, v3}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, "Searching"

    invoke-static {v3, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1534
    sput-object v5, Lcom/foobnix/pdf/info/view/DragingDialogs;->lastSearchText:Ljava/lang/String;

    .line 1535
    sput-boolean v2, Lcom/foobnix/sys/TempHolder;->isSeaching:Z

    .line 1537
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;->val$searchingMsg:Landroid/widget/TextView;

    sget v3, Lcom/foobnix/pdf/info/R$string;->searching_please_wait_:I

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(I)V

    .line 1538
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;->val$searchingMsg:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1540
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;->val$MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

    invoke-virtual {v1, v0}, Lcom/foobnix/pdf/info/view/MyProgressBar;->setVisibility(I)V

    .line 1541
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;->val$gridView:Landroid/widget/GridView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setVisibility(I)V

    .line 1542
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;->val$adapter:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;

    invoke-virtual {v0}, Lcom/foobnix/android/utils/BaseItemLayoutAdapter;->getItems()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1543
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;->val$adapter:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;

    invoke-virtual {v0}, Lcom/foobnix/android/utils/BaseItemLayoutAdapter;->notifyDataSetChanged()V

    .line 1545
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;->val$searchEdit:Landroid/widget/EditText;

    invoke-static {v0}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/view/View;)V

    .line 1546
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;->val$hMessage:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 1547
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$14;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$14;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6$1;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;)V

    sub-int/2addr v6, v2

    invoke-virtual {v0, v5, v1, v6, p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->doSearch(Ljava/lang/String;Lcom/foobnix/android/utils/ResultResponse;II)V

    return-void

    .line 1513
    :cond_8
    :try_start_1
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$14;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$14;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$string;->msg_unexpected_error:I

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 1515
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    .line 1519
    :catch_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$14;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$14;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$string;->msg_unexpected_error:I

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 1520
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
