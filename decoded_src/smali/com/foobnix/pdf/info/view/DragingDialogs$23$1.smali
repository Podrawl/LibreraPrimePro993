.class Lcom/foobnix/pdf/info/view/DragingDialogs$23$1;
.super Lcom/foobnix/android/utils/BaseItemAdapter;
.source "DragingDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$23;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/foobnix/android/utils/BaseItemAdapter<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$23;

.field final synthetic val$inflater:Landroid/view/LayoutInflater;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$23;Ljava/util/List;Landroid/view/LayoutInflater;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 2532
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$23$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$23;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$23$1;->val$inflater:Landroid/view/LayoutInflater;

    invoke-direct {p0, p2}, Lcom/foobnix/android/utils/BaseItemAdapter;-><init>(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic getView(ILandroid/view/View;Landroid/view/ViewGroup;Ljava/lang/Object;)Landroid/view/View;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 2532
    check-cast p4, Ljava/lang/String;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/foobnix/pdf/info/view/DragingDialogs$23$1;->getView(ILandroid/view/View;Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;Ljava/lang/String;)Landroid/view/View;
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    const/4 v4, 0x0

    if-nez v1, :cond_0

    .line 2536
    iget-object v1, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$23$1;->val$inflater:Landroid/view/LayoutInflater;

    sget v5, Lcom/foobnix/pdf/info/R$layout;->item_color_cut:I

    invoke-virtual {v1, v5, v2, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    goto/16 :goto_0

    :cond_0
    const v5, 0x1090009

    const/16 v7, 0x8

    const/4 v8, 0x7

    const/4 v9, 0x6

    const/4 v10, 0x5

    const/4 v11, 0x4

    const/4 v12, 0x3

    const/4 v13, 0x2

    const/16 v14, 0xa

    const/4 v15, 0x1

    if-ne v1, v15, :cond_1

    .line 2538
    iget-object v1, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$23$1;->val$inflater:Landroid/view/LayoutInflater;

    const/16 p2, 0x9

    sget v6, Lcom/foobnix/pdf/info/R$layout;->item_color_spinner:I

    invoke-virtual {v1, v6, v2, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 2539
    sget v2, Lcom/foobnix/pdf/info/R$id;->spinner1:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Spinner;

    const/16 v6, 0xc

    .line 2540
    new-array v6, v6, [Ljava/lang/Float;

    const/high16 v16, 0x3f000000    # 0.5f

    invoke-static/range {v16 .. v16}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v16

    aput-object v16, v6, v4

    const/high16 v16, 0x3f400000    # 0.75f

    .line 2541
    invoke-static/range {v16 .. v16}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v16

    aput-object v16, v6, v15

    const/high16 v15, 0x3f800000    # 1.0f

    .line 2542
    invoke-static {v15}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v15

    aput-object v15, v6, v13

    const/high16 v13, 0x40000000    # 2.0f

    .line 2543
    invoke-static {v13}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v13

    aput-object v13, v6, v12

    const/high16 v12, 0x40400000    # 3.0f

    .line 2544
    invoke-static {v12}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v12

    aput-object v12, v6, v11

    const/high16 v11, 0x40800000    # 4.0f

    .line 2545
    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    aput-object v11, v6, v10

    const/high16 v10, 0x40a00000    # 5.0f

    .line 2546
    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    aput-object v10, v6, v9

    const/high16 v9, 0x40c00000    # 6.0f

    .line 2547
    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    aput-object v9, v6, v8

    const/high16 v8, 0x40e00000    # 7.0f

    .line 2548
    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    aput-object v8, v6, v7

    const/high16 v7, 0x41000000    # 8.0f

    .line 2549
    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    aput-object v7, v6, p2

    const/high16 v7, 0x41100000    # 9.0f

    .line 2550
    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    aput-object v7, v6, v14

    const/high16 v7, 0x41200000    # 10.0f

    .line 2551
    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    const/16 v8, 0xb

    aput-object v7, v6, v8

    .line 2540
    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    .line 2552
    new-instance v7, Lcom/foobnix/pdf/info/view/DragingDialogs$23$1$1;

    iget-object v8, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$23$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$23;

    iget-object v8, v8, Lcom/foobnix/pdf/info/view/DragingDialogs$23;->val$anchor:Landroid/widget/FrameLayout;

    invoke-virtual {v8}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v0, v8, v5, v6}, Lcom/foobnix/pdf/info/view/DragingDialogs$23$1$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$23$1;Landroid/content/Context;ILjava/util/List;)V

    invoke-virtual {v2, v7}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 2559
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$23$1$2;

    invoke-direct {v5, v0, v2, v6}, Lcom/foobnix/pdf/info/view/DragingDialogs$23$1$2;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$23$1;Landroid/widget/Spinner;Ljava/util/List;)V

    invoke-virtual {v2, v5}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 2579
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget v5, v5, Lcom/foobnix/model/AppState;->editLineWidth:F

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-interface {v6, v5}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/Spinner;->setSelection(I)V

    goto/16 :goto_0

    :cond_1
    const/16 p2, 0x9

    const/16 v6, 0x849

    if-ne v1, v6, :cond_2

    .line 2581
    iget-object v1, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$23$1;->val$inflater:Landroid/view/LayoutInflater;

    sget v6, Lcom/foobnix/pdf/info/R$layout;->item_color_spinner:I

    invoke-virtual {v1, v6, v2, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 2582
    sget v2, Lcom/foobnix/pdf/info/R$id;->spinner1:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Spinner;

    .line 2583
    new-array v6, v14, [Ljava/lang/Integer;

    const/16 v16, 0x64

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    aput-object v16, v6, v4

    const/16 v16, 0x5a

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    aput-object v16, v6, v15

    const/16 v15, 0x50

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    aput-object v15, v6, v13

    const/16 v13, 0x46

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v6, v12

    const/16 v12, 0x3c

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    aput-object v12, v6, v11

    const/16 v11, 0x32

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v6, v10

    const/16 v10, 0x28

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v6, v9

    const/16 v9, 0x1e

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v6, v8

    const/16 v8, 0x14

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v6, v7

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, p2

    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    .line 2584
    new-instance v7, Lcom/foobnix/pdf/info/view/DragingDialogs$23$1$3;

    iget-object v8, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$23$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$23;

    iget-object v8, v8, Lcom/foobnix/pdf/info/view/DragingDialogs$23;->val$anchor:Landroid/widget/FrameLayout;

    invoke-virtual {v8}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v0, v8, v5, v6}, Lcom/foobnix/pdf/info/view/DragingDialogs$23$1$3;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$23$1;Landroid/content/Context;ILjava/util/List;)V

    invoke-virtual {v2, v7}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 2591
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$23$1$4;

    invoke-direct {v5, v0, v2, v6}, Lcom/foobnix/pdf/info/view/DragingDialogs$23$1$4;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$23$1;Landroid/widget/Spinner;Ljava/util/List;)V

    invoke-virtual {v2, v5}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 2607
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget v5, v5, Lcom/foobnix/model/AppState;->editAlphaColor:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v6, v5}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/Spinner;->setSelection(I)V

    goto :goto_0

    .line 2609
    :cond_2
    iget-object v1, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$23$1;->val$inflater:Landroid/view/LayoutInflater;

    sget v5, Lcom/foobnix/pdf/info/R$layout;->item_color:I

    invoke-virtual {v1, v5, v2, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 2610
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->editAlphaColor:I

    invoke-static {v2, v3}, Lcom/foobnix/pdf/info/IMG;->alphaColor(ILjava/lang/String;)I

    move-result v2

    .line 2611
    sget v5, Lcom/foobnix/pdf/info/R$id;->itColor:I

    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 2613
    :goto_0
    invoke-virtual {v1, v3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 2614
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/model/AppState;->annotationDrawColor:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 2615
    sget v2, Lcom/foobnix/pdf/info/R$drawable;->bg_border_1_lines:I

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundResource(I)V

    return-object v1

    .line 2617
    :cond_3
    invoke-virtual {v1, v4}, Landroid/view/View;->setBackgroundColor(I)V

    return-object v1
.end method
