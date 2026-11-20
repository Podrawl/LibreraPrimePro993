.class Lcom/foobnix/pdf/info/view/DragingDialogs$12$5;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$12;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$12;

.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$timerStart:Landroid/widget/TextView;

.field final synthetic val$ttsPage:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 931
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$5;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$12;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$5;->val$timerStart:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$5;->val$ttsPage:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$5;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    .line 933
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object p1

    iget-wide v0, p1, Lcom/foobnix/sys/TempHolder;->timerFinishTime:J

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-nez p1, :cond_0

    .line 934
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object p1

    .line 935
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget v4, v4, Lcom/foobnix/model/AppState;->ttsTimer:I

    int-to-long v4, v4

    const-wide/32 v6, 0xea60

    mul-long/2addr v4, v6

    add-long/2addr v0, v4

    iput-wide v0, p1, Lcom/foobnix/sys/TempHolder;->timerFinishTime:J

    goto :goto_0

    .line 937
    :cond_0
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object p1

    iput-wide v2, p1, Lcom/foobnix/sys/TempHolder;->timerFinishTime:J

    .line 940
    :goto_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$5;->val$timerStart:Landroid/widget/TextView;

    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v0

    iget-wide v0, v0, Lcom/foobnix/sys/TempHolder;->timerFinishTime:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_1

    sget v0, Lcom/foobnix/pdf/info/R$string;->start:I

    goto :goto_1

    :cond_1
    sget v0, Lcom/foobnix/pdf/info/R$string;->cancel:I

    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 941
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$5;->val$ttsPage:Landroid/widget/TextView;

    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v0

    iget-wide v0, v0, Lcom/foobnix/sys/TempHolder;->timerFinishTime:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_2

    .line 942
    const-string v0, ""

    goto :goto_2

    .line 943
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$5;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$12;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$12;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v4, Lcom/foobnix/pdf/info/R$string;->reading_will_be_stopped:I

    invoke-virtual {v1, v4}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$5;->val$activity:Landroid/app/Activity;

    .line 944
    invoke-static {v1}, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v1

    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v4

    iget-wide v4, v4, Lcom/foobnix/sys/TempHolder;->timerFinishTime:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/text/DateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 941
    :goto_2
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 945
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$5;->val$ttsPage:Landroid/widget/TextView;

    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v0

    iget-wide v0, v0, Lcom/foobnix/sys/TempHolder;->timerFinishTime:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_3

    const/4 v0, 0x1

    goto :goto_3

    :cond_3
    const/4 v0, 0x0

    :goto_3
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->visibleIf(Z)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 947
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$5;->val$timerStart:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    return-void
.end method
