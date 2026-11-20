.class Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;
.super Lcom/foobnix/pdf/CopyAsyncTask;
.source "HorizontalModeController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/HorizontalModeController;->doSearch(Ljava/lang/String;Lcom/foobnix/android/utils/ResultResponse;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

.field final synthetic val$firstPage:I

.field final synthetic val$lastPage:I

.field final synthetic val$result:Lcom/foobnix/android/utils/ResultResponse;

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/search/activity/HorizontalModeController;Ljava/lang/String;Lcom/foobnix/android/utils/ResultResponse;II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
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
            null
        }
    .end annotation

    .line 625
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    iput-object p2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;->val$text:Ljava/lang/String;

    iput-object p3, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;->val$result:Lcom/foobnix/android/utils/ResultResponse;

    iput p4, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;->val$firstPage:I

    iput p5, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;->val$lastPage:I

    invoke-direct {p0}, Lcom/foobnix/pdf/CopyAsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 25

    move-object/from16 v0, p0

    .line 629
    const-string v1, "-"

    const/4 v3, 0x0

    const/4 v4, 0x0

    :try_start_0
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v5

    .line 630
    invoke-virtual {v5}, Lcom/foobnix/pdf/search/activity/PageImageState;->cleanSelectedWords()V

    .line 631
    iget-object v5, v0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;->val$text:Ljava/lang/String;

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 632
    iget-object v6, v0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v6}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getBookPath()Ljava/lang/String;

    .line 640
    new-instance v6, Lorg/ebookdroid/core/PageSearcher;

    invoke-direct {v6}, Lorg/ebookdroid/core/PageSearcher;-><init>()V

    .line 641
    iget-object v7, v0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;->val$text:Ljava/lang/String;

    invoke-virtual {v6, v7}, Lorg/ebookdroid/core/PageSearcher;->setTextForSearch(Ljava/lang/String;)V

    .line 642
    new-instance v7, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3$1;

    invoke-direct {v7, v0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3$1;-><init>(Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;)V

    invoke-virtual {v6, v7}, Lorg/ebookdroid/core/PageSearcher;->setListener(Lorg/ebookdroid/core/PageSearcher$OnWordSearched;)V

    .line 660
    iget v7, v0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;->val$firstPage:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    const-string v8, ""

    move-object v13, v3

    move v10, v4

    move v12, v10

    move-object v11, v8

    const/4 v9, -0x1

    :goto_0
    :try_start_1
    iget v14, v0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;->val$lastPage:I

    if-ge v7, v14, :cond_12

    .line 661
    sget-boolean v14, Lcom/foobnix/sys/TempHolder;->isSeaching:Z

    if-nez v14, :cond_0

    .line 662
    iget-object v1, v0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;->val$result:Lcom/foobnix/android/utils/ResultResponse;

    const v5, 0x7fffffff

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v1, v5}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    return-object v3

    .line 666
    :cond_0
    iget-object v14, v0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-static {v14}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->-$$Nest$fgetisClosed(Lcom/foobnix/pdf/search/activity/HorizontalModeController;)Z

    move-result v14

    if-eqz v14, :cond_1

    .line 667
    sput-boolean v4, Lcom/foobnix/sys/TempHolder;->isSeaching:Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    return-object v3

    :cond_1
    const/4 v14, 0x1

    if-le v7, v14, :cond_2

    .line 671
    :try_start_2
    iget-object v15, v0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;->val$result:Lcom/foobnix/android/utils/ResultResponse;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    mul-int/lit8 v16, v7, -0x1

    const/16 p1, -0x1

    :try_start_3
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v15, v2}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    goto :goto_1

    :catch_0
    const/16 p1, -0x1

    goto/16 :goto_b

    :cond_2
    const/16 p1, -0x1

    .line 674
    :goto_1
    iget-object v2, v0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v2, v7}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getPageText(I)[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    move-result-object v2

    .line 675
    iget-object v15, v0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v15, v7}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->recyclePage(I)V

    if-nez v2, :cond_4

    move-object/from16 v16, v3

    move/from16 v17, v4

    :cond_3
    move-object/from16 v23, v1

    goto/16 :goto_a

    .line 680
    :cond_4
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    move-object/from16 v16, v3

    .line 681
    :try_start_4
    array-length v3, v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    move/from16 v17, v4

    :goto_2
    if-ge v4, v3, :cond_3

    :try_start_5
    aget-object v14, v2, v4

    .line 682
    invoke-interface {v15}, Ljava/util/List;->clear()V

    move-object/from16 v18, v2

    .line 684
    array-length v2, v14

    move/from16 v19, v3

    move/from16 v20, v4

    move/from16 v3, v17

    move v4, v3

    :goto_3
    if-ge v3, v2, :cond_11

    move/from16 v21, v2

    aget-object v2, v14, v3

    move/from16 v22, v3

    .line 685
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->selectingByLetters:Z

    if-eqz v3, :cond_8

    .line 686
    invoke-virtual {v5, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v3

    move/from16 v23, v4

    .line 687
    iget-object v4, v2, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    move/from16 v24, v10

    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 688
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    add-int/lit8 v4, v23, 0x1

    .line 690
    invoke-interface {v15, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 693
    :cond_5
    invoke-interface {v15}, Ljava/util/List;->clear()V

    move/from16 v4, v17

    .line 696
    :goto_4
    iget-object v3, v0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;->val$text:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-ne v4, v3, :cond_10

    if-eq v9, v7, :cond_6

    .line 699
    iget-object v3, v0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;->val$result:Lcom/foobnix/android/utils/ResultResponse;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    move v9, v7

    .line 702
    :cond_6
    invoke-interface {v15}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    .line 703
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v10

    .line 704
    invoke-virtual {v10, v7, v4}, Lcom/foobnix/pdf/search/activity/PageImageState;->addWord(ILorg/ebookdroid/droids/mupdf/codec/TextWord;)V

    goto :goto_5

    :cond_7
    move/from16 v4, v17

    goto/16 :goto_8

    :cond_8
    move/from16 v23, v4

    move/from16 v24, v10

    .line 708
    iget-object v3, v2, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 709
    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 710
    const-string v3, "Contains 1"

    iget-object v4, v2, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-eq v9, v7, :cond_9

    .line 712
    iget-object v3, v0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;->val$result:Lcom/foobnix/android/utils/ResultResponse;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    move v9, v7

    .line 715
    :cond_9
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v3

    .line 716
    invoke-virtual {v3, v7, v2}, Lcom/foobnix/pdf/search/activity/PageImageState;->addWord(ILorg/ebookdroid/droids/mupdf/codec/TextWord;)V

    goto/16 :goto_7

    .line 717
    :cond_a
    iget-object v3, v2, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x3

    if-lt v3, v4, :cond_b

    iget-object v3, v2, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 721
    iget-object v3, v2, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-virtual {v3, v1, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    move-object v13, v2

    move-object v11, v3

    move v12, v7

    move/from16 v4, v23

    const/4 v10, 0x1

    goto/16 :goto_9

    :cond_b
    if-eqz v24, :cond_e

    .line 722
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v2, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;->val$text:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 723
    const-string v3, "Contains 2"

    iget-object v4, v2, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    iget-object v10, v0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;->val$text:Ljava/lang/String;

    filled-new-array {v11, v4, v10}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 724
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v3

    .line 725
    invoke-virtual {v3, v12, v13}, Lcom/foobnix/pdf/search/activity/PageImageState;->addWord(ILorg/ebookdroid/droids/mupdf/codec/TextWord;)V

    .line 726
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v3

    .line 727
    invoke-virtual {v3, v7, v2}, Lcom/foobnix/pdf/search/activity/PageImageState;->addWord(ILorg/ebookdroid/droids/mupdf/codec/TextWord;)V

    if-eq v9, v12, :cond_c

    .line 732
    iget-object v3, v0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;->val$result:Lcom/foobnix/android/utils/ResultResponse;

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    move v9, v12

    :cond_c
    if-eq v9, v7, :cond_d

    .line 736
    iget-object v3, v0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;->val$result:Lcom/foobnix/android/utils/ResultResponse;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    move v9, v7

    :cond_d
    move-object v11, v8

    goto :goto_6

    :cond_e
    if-eqz v24, :cond_f

    .line 740
    iget-object v3, v2, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_f

    :goto_6
    move-object/from16 v13, v16

    move/from16 v10, v17

    move/from16 v4, v23

    goto :goto_9

    :cond_f
    :goto_7
    move/from16 v4, v23

    :cond_10
    :goto_8
    move/from16 v10, v24

    .line 744
    :goto_9
    new-instance v3, Lorg/ebookdroid/core/PageSearcher$WordData;

    move-object/from16 v23, v1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {v3, v2, v1}, Lorg/ebookdroid/core/PageSearcher$WordData;-><init>(Lorg/ebookdroid/droids/mupdf/codec/TextWord;Ljava/lang/Object;)V

    invoke-virtual {v6, v3}, Lorg/ebookdroid/core/PageSearcher;->addWord(Lorg/ebookdroid/core/PageSearcher$WordData;)V

    add-int/lit8 v3, v22, 0x1

    move/from16 v2, v21

    move-object/from16 v1, v23

    goto/16 :goto_3

    :cond_11
    move-object/from16 v23, v1

    move/from16 v24, v10

    add-int/lit8 v4, v20, 0x1

    move-object/from16 v2, v18

    move/from16 v3, v19

    const/4 v14, 0x1

    goto/16 :goto_2

    :goto_a
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v3, v16

    move/from16 v4, v17

    move-object/from16 v1, v23

    goto/16 :goto_0

    :catch_1
    :goto_b
    move-object/from16 v16, v3

    :catch_2
    move/from16 v17, v4

    goto :goto_c

    :cond_12
    move-object/from16 v16, v3

    move/from16 v17, v4

    const/16 p1, -0x1

    .line 749
    iget-object v1, v0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;->val$result:Lcom/foobnix/android/utils/ResultResponse;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_4

    goto :goto_d

    :catch_3
    move-object/from16 v16, v3

    move/from16 v17, v4

    const/16 p1, -0x1

    .line 751
    :catch_4
    :goto_c
    iget-object v1, v0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;->val$result:Lcom/foobnix/android/utils/ResultResponse;

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    .line 753
    :goto_d
    sput-boolean v17, Lcom/foobnix/sys/TempHolder;->isSeaching:Z

    return-object v16
.end method

.method protected onPostExecute(Ljava/lang/Object;)V
    .locals 1

    .line 758
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/foobnix/pdf/search/activity/msg/InvalidateMessage;

    invoke-direct {v0}, Lcom/foobnix/pdf/search/activity/msg/InvalidateMessage;-><init>()V

    .line 759
    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method
