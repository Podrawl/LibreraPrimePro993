.class Lcom/foobnix/pdf/info/view/DragingDialogs$5;
.super Lcom/foobnix/pdf/info/view/DragingPopup;
.source "DragingDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogTextReplaces(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;


# direct methods
.method constructor <init>(ILandroid/widget/FrameLayout;IILcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 0

    .line 262
    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$5;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/foobnix/pdf/info/view/DragingPopup;-><init>(ILandroid/widget/FrameLayout;II)V

    return-void
.end method


# virtual methods
.method public getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
    .locals 16

    move-object/from16 v1, p0

    .line 264
    iget-object v0, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$5;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v2

    .line 266
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/model/AppData;->getAllTextReplaces()Ljava/util/List;

    move-result-object v5

    .line 268
    new-instance v3, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-direct {v3, v2}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x1

    .line 269
    invoke-virtual {v3, v7}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->setOrientation(I)V

    .line 271
    new-instance v6, Landroid/widget/CheckBox;

    invoke-direct {v6, v2}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 272
    sget v0, Lcom/foobnix/pdf/info/R$string;->enable:I

    invoke-virtual {v6, v0}, Landroid/widget/CheckBox;->setText(I)V

    .line 273
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isEnableTextReplacement:Z

    invoke-virtual {v6, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 274
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$1;

    invoke-direct {v0, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$5$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$5;)V

    invoke-virtual {v6, v0}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 280
    invoke-virtual {v3, v6}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->addView(Landroid/view/View;)V

    .line 282
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v8, 0x0

    if-eqz v4, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/foobnix/model/SimpleMeta;

    .line 284
    invoke-virtual {v4}, Lcom/foobnix/model/SimpleMeta;->getName()Ljava/lang/String;

    move-result-object v9

    .line 285
    invoke-virtual {v4}, Lcom/foobnix/model/SimpleMeta;->getPath()Ljava/lang/String;

    move-result-object v4

    .line 287
    const-string v10, "TTS-load-key"

    filled-new-array {v9, v4}, [Ljava/lang/Object;

    move-result-object v11

    invoke-static {v10, v11}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 289
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 290
    sget v11, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v12, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v13, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v14, Lcom/foobnix/android/utils/Dips;->DP_2:I

    invoke-virtual {v3, v11, v12, v13, v14}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->setPadding(IIII)V

    const/high16 v11, 0x40000000    # 2.0f

    .line 291
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setWeightSum(F)V

    .line 292
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v11, 0x10

    .line 293
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 295
    new-instance v11, Landroid/widget/EditText;

    invoke-direct {v11, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/high16 v12, 0x41600000    # 14.0f

    .line 296
    invoke-virtual {v11, v12}, Landroid/widget/EditText;->setTextSize(F)V

    .line 297
    sget v13, Lcom/foobnix/android/utils/Dips;->DP_120:I

    invoke-virtual {v11, v13}, Landroid/widget/EditText;->setWidth(I)V

    .line 298
    invoke-virtual {v11, v9}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 299
    invoke-virtual {v11}, Landroid/widget/EditText;->setSingleLine()V

    .line 301
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 302
    const-string v13, ">"

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 303
    sget v13, Lcom/foobnix/android/utils/Dips;->DP_10:I

    sget v14, Lcom/foobnix/android/utils/Dips;->DP_10:I

    invoke-virtual {v3, v13, v8, v14, v8}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->setPadding(IIII)V

    .line 305
    new-instance v8, Landroid/widget/EditText;

    invoke-direct {v8, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 306
    invoke-virtual {v8, v12}, Landroid/widget/EditText;->setTextSize(F)V

    .line 307
    sget v12, Lcom/foobnix/android/utils/Dips;->DP_120:I

    invoke-virtual {v8, v12}, Landroid/widget/EditText;->setWidth(I)V

    .line 308
    invoke-virtual {v8, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 309
    invoke-virtual {v8}, Landroid/widget/EditText;->setSingleLine()V

    .line 310
    const-string v4, "_"

    invoke-virtual {v8, v4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 312
    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 313
    sget v12, Lcom/foobnix/android/utils/Dips;->DP_4:I

    sget v13, Lcom/foobnix/android/utils/Dips;->DP_4:I

    sget v14, Lcom/foobnix/android/utils/Dips;->DP_4:I

    sget v15, Lcom/foobnix/android/utils/Dips;->DP_4:I

    invoke-virtual {v4, v12, v13, v14, v15}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 314
    sget v12, Lcom/foobnix/android/utils/Dips;->DP_20:I

    invoke-virtual {v4, v12}, Landroid/widget/ImageView;->setMaxWidth(I)V

    .line 315
    sget v12, Lcom/foobnix/android/utils/Dips;->DP_20:I

    invoke-virtual {v4, v12}, Landroid/widget/ImageView;->setMaxHeight(I)V

    .line 317
    sget v12, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_599_menu_close:I

    invoke-virtual {v4, v12}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 318
    invoke-static {v4}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;)Landroid/widget/ImageView;

    .line 320
    new-instance v12, Lcom/foobnix/pdf/info/view/DragingDialogs$5$2;

    invoke-direct {v12, v1, v3, v10}, Lcom/foobnix/pdf/info/view/DragingDialogs$5$2;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$5;Lcom/jmedeisis/draglinearlayout/DragLinearLayout;Landroid/widget/LinearLayout;)V

    invoke-virtual {v4, v12}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 326
    new-instance v12, Landroid/widget/ImageView;

    invoke-direct {v12, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 327
    sget v13, Lcom/foobnix/android/utils/Dips;->DP_4:I

    sget v14, Lcom/foobnix/android/utils/Dips;->DP_4:I

    sget v15, Lcom/foobnix/android/utils/Dips;->DP_4:I

    sget v7, Lcom/foobnix/android/utils/Dips;->DP_4:I

    invoke-virtual {v12, v13, v14, v15, v7}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 328
    sget v7, Lcom/foobnix/android/utils/Dips;->DP_20:I

    invoke-virtual {v12, v7}, Landroid/widget/ImageView;->setMaxWidth(I)V

    .line 329
    sget v7, Lcom/foobnix/android/utils/Dips;->DP_20:I

    invoke-virtual {v12, v7}, Landroid/widget/ImageView;->setMaxHeight(I)V

    .line 331
    sget v7, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_600_menu:I

    invoke-virtual {v12, v7}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 332
    invoke-static {v12}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;)Landroid/widget/ImageView;

    .line 334
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v7, v13, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v7}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 337
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, 0x0

    invoke-direct {v7, v13, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 340
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v13, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v7}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 343
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v13, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v7}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 346
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v13, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v12, v7}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 350
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 351
    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 352
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 353
    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 354
    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 356
    invoke-virtual {v3, v10}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->addView(Landroid/view/View;)V

    .line 357
    invoke-virtual {v3, v10, v12}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->setViewDraggable(Landroid/view/View;Landroid/view/View;)V

    const/4 v7, 0x1

    goto/16 :goto_0

    .line 360
    :cond_0
    new-instance v4, Landroid/widget/TextView;

    const/4 v0, 0x0

    sget v7, Lcom/foobnix/pdf/info/R$style;->textLink:I

    invoke-direct {v4, v2, v0, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 361
    sget v0, Lcom/foobnix/pdf/info/R$string;->add:I

    invoke-virtual {v2, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 362
    sget v0, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v7, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v9, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v10, Lcom/foobnix/android/utils/Dips;->DP_2:I

    invoke-virtual {v4, v0, v7, v9, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 364
    invoke-static {v4}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 365
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 366
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$3;

    invoke-direct/range {v0 .. v6}, Lcom/foobnix/pdf/info/view/DragingDialogs$5$3;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$5;Landroid/app/Activity;Lcom/jmedeisis/draglinearlayout/DragLinearLayout;Landroid/widget/TextView;Ljava/util/List;Landroid/widget/CheckBox;)V

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 402
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$5$4;

    invoke-direct {v0, v1, v4}, Lcom/foobnix/pdf/info/view/DragingDialogs$5$4;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$5;Landroid/widget/TextView;)V

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 409
    new-instance v0, Landroid/widget/Button;

    iget-object v5, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$5;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v5}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v5

    invoke-direct {v0, v5}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 410
    sget v5, Lcom/foobnix/pdf/info/R$string;->save:I

    invoke-virtual {v0, v5}, Landroid/widget/Button;->setText(I)V

    .line 411
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$5$5;

    invoke-direct {v5, v1, v3, v2}, Lcom/foobnix/pdf/info/view/DragingDialogs$5$5;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$5;Lcom/jmedeisis/draglinearlayout/DragLinearLayout;Landroid/app/Activity;)V

    invoke-virtual {v0, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 460
    invoke-virtual {v3, v4}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->addView(Landroid/view/View;)V

    .line 461
    invoke-virtual {v3, v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->addView(Landroid/view/View;)V

    .line 463
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, v2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 464
    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 465
    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 466
    invoke-virtual {v0, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    return-object v0
.end method
