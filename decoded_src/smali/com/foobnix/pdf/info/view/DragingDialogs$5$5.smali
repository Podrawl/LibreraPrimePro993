.class Lcom/foobnix/pdf/info/view/DragingDialogs$5$5;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$5;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$5;

.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$root:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$5;Lcom/jmedeisis/draglinearlayout/DragLinearLayout;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 411
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$5;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$5;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$5;->val$root:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$5;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 10

    .line 414
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 416
    :goto_0
    iget-object v3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$5;->val$root:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-virtual {v3}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getChildCount()I

    move-result v3

    if-ge v1, v3, :cond_3

    .line 417
    iget-object v3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$5;->val$root:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-virtual {v3, v1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 418
    instance-of v4, v3, Landroid/widget/LinearLayout;

    if-eqz v4, :cond_2

    .line 419
    check-cast v3, Landroid/widget/LinearLayout;

    .line 420
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getOrientation()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_0

    goto/16 :goto_3

    .line 423
    :cond_0
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/EditText;

    .line 424
    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x2

    .line 425
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 426
    const-string v7, " "

    const-string v8, ""

    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 428
    const-string v7, "TTS-add"

    filled-new-array {v6, v3}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v7, v8}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 431
    :try_start_0
    const-string v7, "*"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    if-eqz v7, :cond_1

    .line 433
    :try_start_1
    invoke-virtual {v6, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 435
    new-instance v7, Lcom/foobnix/model/SimpleMeta;

    int-to-long v8, v1

    invoke-direct {v7, v6, v3, v8, v9}, Lcom/foobnix/model/SimpleMeta;-><init>(Ljava/lang/String;Ljava/lang/String;J)V

    invoke-interface {p1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    .line 437
    :catch_0
    :try_start_2
    const-string v7, "TTS-incorrect value"

    filled-new-array {v6, v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v7, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 439
    :try_start_3
    invoke-virtual {v4}, Landroid/widget/EditText;->requestFocus()Z

    .line 440
    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$5;->val$activity:Landroid/app/Activity;

    sget v3, Lcom/foobnix/pdf/info/R$string;->incorrect_value:I

    invoke-static {v2, v3, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v2

    .line 441
    invoke-virtual {v2}, Landroid/widget/Toast;->show()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_2

    :catch_1
    move-exception v2

    goto :goto_1

    .line 443
    :cond_1
    :try_start_4
    invoke-static {v6}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 444
    new-instance v4, Lcom/foobnix/model/SimpleMeta;

    int-to-long v7, v1

    invoke-direct {v4, v6, v3, v7, v8}, Lcom/foobnix/model/SimpleMeta;-><init>(Ljava/lang/String;Ljava/lang/String;J)V

    invoke-interface {p1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_3

    :catch_2
    move-exception v3

    move v5, v2

    move-object v2, v3

    .line 447
    :goto_1
    new-array v3, v0, [Ljava/lang/Object;

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :goto_2
    move v2, v5

    :cond_2
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_3
    if-nez v2, :cond_4

    .line 452
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$5;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/app/Activity;)V

    .line 453
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/foobnix/model/AppData;->saveAllTextReplaces(Ljava/util/List;)V

    .line 455
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$5;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$5;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$5;->realod()V

    :cond_4
    return-void
.end method
