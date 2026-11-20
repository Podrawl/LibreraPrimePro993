.class Lcom/foobnix/pdf/info/view/DragingDialogs$39;
.super Lcom/foobnix/pdf/info/view/DragingPopup;
.source "DragingDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogMoreBookSettings(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$anchor:Landroid/widget/FrameLayout;

.field final synthetic val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field final synthetic val$initHash:I

.field final synthetic val$onRefresh:Ljava/lang/Runnable;

.field final synthetic val$updateUIRefresh:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(ILandroid/widget/FrameLayout;IILcom/foobnix/pdf/info/wrapper/DocumentController;ILandroid/widget/FrameLayout;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 0

    .line 4604
    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput p6, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$initHash:I

    iput-object p7, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$anchor:Landroid/widget/FrameLayout;

    iput-object p8, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$onRefresh:Ljava/lang/Runnable;

    iput-object p9, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$updateUIRefresh:Ljava/lang/Runnable;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/foobnix/pdf/info/view/DragingPopup;-><init>(ILandroid/widget/FrameLayout;II)V

    return-void
.end method

.method static synthetic lambda$getContentView$0(Ljava/lang/String;Landroid/widget/TextView;Landroid/view/MenuItem;)Z
    .locals 0

    .line 4695
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p2

    iput-object p0, p2, Lcom/foobnix/pdf/info/model/BookCSS;->userStyleCss:Ljava/lang/String;

    .line 4696
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p0

    iget-object p0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->userStyleCss:Ljava/lang/String;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4697
    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$getContentView$1(Landroid/widget/TextView;Landroid/view/View;)V
    .locals 6

    .line 4688
    new-instance v0, Landroid/widget/PopupMenu;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 4689
    sget-object p1, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_DEVICE_PROFILE:Ljava/io/File;

    .line 4691
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p1, v2

    .line 4692
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    .line 4693
    const-string v4, ".css"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 4694
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v4

    invoke-interface {v4, v3}, Landroid/view/Menu;->add(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v4

    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$39$$ExternalSyntheticLambda2;

    invoke-direct {v5, v3, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;Landroid/widget/TextView;)V

    invoke-interface {v4, v5}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 4704
    :cond_1
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->show()V

    return-void
.end method

.method static synthetic lambda$getContentView$2(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 4796
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p0

    iput-boolean p1, p0, Lcom/foobnix/model/AppState;->isDefaultHyphenLanguage:Z

    if-eqz p1, :cond_0

    .line 4798
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p0

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iget-object p1, p1, Lcom/foobnix/model/AppSP;->hypenLang:Ljava/lang/String;

    iput-object p1, p0, Lcom/foobnix/model/AppState;->defaultHyphenLanguageCode:Ljava/lang/String;

    :cond_0
    return-void
.end method


# virtual methods
.method public beforeCreate()V
    .locals 2

    .line 4606
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v1, Lcom/foobnix/pdf/info/R$string;->preferences:I

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->titleAction:Ljava/lang/String;

    .line 4607
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$1;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;)V

    iput-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->titleRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method public getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
    .locals 19

    move-object/from16 v1, p0

    .line 4626
    sget v0, Lcom/foobnix/pdf/info/R$layout;->dialog_reading_pref:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v4, p1

    invoke-virtual {v4, v0, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 4628
    sget v2, Lcom/foobnix/pdf/info/R$id;->fontWeight:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lcom/foobnix/pdf/info/view/CustomSeek;

    .line 4629
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/pdf/info/model/BookCSS;->fontWeight:I

    div-int/lit8 v2, v2, 0x64

    const/4 v4, 0x1

    const/16 v6, 0x9

    invoke-virtual {v5, v4, v6, v2}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    .line 4630
    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$39$2;

    invoke-direct {v2, v1, v5}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$2;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;Lcom/foobnix/pdf/info/view/CustomSeek;)V

    invoke-virtual {v5, v2}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 4637
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, ""

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v6

    iget v6, v6, Lcom/foobnix/pdf/info/model/BookCSS;->fontWeight:I

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Lcom/foobnix/pdf/info/view/CustomSeek;->setValueText(Ljava/lang/String;)V

    const/4 v2, 0x3

    .line 4640
    new-array v6, v2, [Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v9, Lcom/foobnix/pdf/info/R$string;->document_styles:I

    .line 4641
    invoke-virtual {v8, v9}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " + "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v9, Lcom/foobnix/pdf/info/R$string;->user_styles:I

    .line 4642
    invoke-virtual {v8, v9}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v3

    iget-object v7, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v8, Lcom/foobnix/pdf/info/R$string;->document_styles:I

    .line 4644
    invoke-virtual {v7, v8}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v4

    iget-object v7, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v8, Lcom/foobnix/pdf/info/R$string;->user_styles:I

    .line 4645
    invoke-virtual {v7, v8}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x2

    aput-object v7, v6, v8

    .line 4640
    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    .line 4647
    sget v7, Lcom/foobnix/pdf/info/R$id;->documentStyle:I

    invoke-virtual {v0, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    .line 4649
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v9

    iget v9, v9, Lcom/foobnix/pdf/info/model/BookCSS;->documentStyle:I

    invoke-interface {v6, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/CharSequence;

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4650
    invoke-static {v7}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 4652
    sget v9, Lcom/foobnix/pdf/info/R$id;->documentStyleLayout:I

    invoke-virtual {v0, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    .line 4653
    iget-object v10, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v10}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v10

    invoke-virtual {v10}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/foobnix/pdf/info/ExtUtils;->isTextFomat(Ljava/lang/String;)Z

    move-result v10

    const/16 v11, 0x8

    if-eqz v10, :cond_0

    move v10, v3

    goto :goto_0

    :cond_0
    move v10, v11

    :goto_0
    invoke-virtual {v9, v10}, Landroid/view/View;->setVisibility(I)V

    .line 4657
    new-instance v9, Lcom/foobnix/pdf/info/view/DragingDialogs$39$3;

    invoke-direct {v9, v1, v6, v7}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$3;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;Ljava/util/List;Landroid/widget/TextView;)V

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4679
    sget v6, Lcom/foobnix/pdf/info/R$id;->userStyles:I

    invoke-virtual {v0, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    iget-object v7, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v7}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v7

    .line 4680
    invoke-virtual {v7}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    .line 4679
    invoke-static {v7}, Lcom/foobnix/pdf/info/ExtUtils;->isTextFomat(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    move v7, v3

    goto :goto_1

    :cond_1
    move v7, v11

    :goto_1
    invoke-virtual {v6, v7}, Landroid/view/View;->setVisibility(I)V

    .line 4683
    sget v6, Lcom/foobnix/pdf/info/R$id;->userStyleCss:I

    invoke-virtual {v0, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 4684
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v7

    iget-object v7, v7, Lcom/foobnix/pdf/info/model/BookCSS;->userStyleCss:Ljava/lang/String;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4685
    invoke-static {v6}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 4687
    new-instance v7, Lcom/foobnix/pdf/info/view/DragingDialogs$39$$ExternalSyntheticLambda0;

    invoke-direct {v7, v6}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$$ExternalSyntheticLambda0;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4710
    iget-object v6, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v6}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isTextFormat()Z

    move-result v6

    .line 4712
    sget v7, Lcom/foobnix/pdf/info/R$id;->isAutoHypens:I

    invoke-virtual {v0, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/CheckBox;

    if-eqz v6, :cond_2

    move v9, v3

    goto :goto_2

    :cond_2
    move v9, v11

    .line 4713
    :goto_2
    invoke-virtual {v7, v9}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 4715
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v9

    iget-boolean v9, v9, Lcom/foobnix/pdf/info/model/BookCSS;->isAutoHypens:Z

    invoke-virtual {v7, v9}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 4716
    new-instance v9, Lcom/foobnix/pdf/info/view/DragingDialogs$39$4;

    invoke-direct {v9, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$4;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;)V

    invoke-virtual {v7, v9}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4722
    sget v7, Lcom/foobnix/pdf/info/R$id;->hypenLangLabel:I

    invoke-virtual {v0, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    .line 4724
    sget v9, Lcom/foobnix/pdf/info/R$id;->hypenLang:I

    invoke-virtual {v0, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/TextView;

    if-eqz v6, :cond_3

    move v10, v3

    goto :goto_3

    :cond_3
    move v10, v11

    .line 4726
    :goto_3
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setVisibility(I)V

    if-eqz v6, :cond_4

    move v6, v3

    goto :goto_4

    :cond_4
    move v6, v11

    .line 4727
    :goto_4
    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 4732
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v6

    iget-object v6, v6, Lcom/foobnix/model/AppSP;->hypenLang:Ljava/lang/String;

    invoke-static {v6}, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->getLanuageByCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 4733
    invoke-static {v6}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 4734
    sget v6, Lcom/foobnix/pdf/info/R$string;->choose_:I

    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setText(I)V

    goto :goto_5

    .line 4736
    :cond_5
    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4739
    :goto_5
    invoke-static {v9}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 4741
    new-instance v6, Lcom/foobnix/pdf/info/view/DragingDialogs$39$5;

    invoke-direct {v6, v1, v9}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$5;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;Landroid/widget/TextView;)V

    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4792
    sget v6, Lcom/foobnix/pdf/info/R$id;->isDefaultHyphenLanguage:I

    invoke-virtual {v0, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/CheckBox;

    .line 4793
    iget-object v7, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v7}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isTextFormat()Z

    move-result v7

    if-eqz v7, :cond_6

    move v7, v3

    goto :goto_6

    :cond_6
    move v7, v11

    :goto_6
    invoke-virtual {v6, v7}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 4794
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v7

    iget-boolean v7, v7, Lcom/foobnix/model/AppState;->isDefaultHyphenLanguage:Z

    invoke-virtual {v6, v7}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 4795
    new-instance v7, Lcom/foobnix/pdf/info/view/DragingDialogs$39$$ExternalSyntheticLambda1;

    invoke-direct {v7}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v6, v7}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4804
    sget v6, Lcom/foobnix/pdf/info/R$id;->isAccurateFontSize:I

    invoke-virtual {v0, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/CheckBox;

    .line 4805
    invoke-virtual {v6, v11}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 4806
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v7

    iget-boolean v7, v7, Lcom/foobnix/model/AppState;->isAccurateFontSize:Z

    invoke-virtual {v6, v7}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 4807
    new-instance v7, Lcom/foobnix/pdf/info/view/DragingDialogs$39$6;

    invoke-direct {v7, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$6;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;)V

    invoke-virtual {v6, v7}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4813
    sget v6, Lcom/foobnix/pdf/info/R$id;->isShowFooterNotesInText:I

    invoke-virtual {v0, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/CheckBox;

    .line 4814
    iget-object v7, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v7}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isTextFormat()Z

    move-result v7

    if-eqz v7, :cond_7

    move v7, v3

    goto :goto_7

    :cond_7
    move v7, v11

    :goto_7
    invoke-virtual {v6, v7}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 4815
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v7

    iget-boolean v7, v7, Lcom/foobnix/model/AppState;->isShowFooterNotesInText:Z

    invoke-virtual {v6, v7}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 4816
    new-instance v7, Lcom/foobnix/pdf/info/view/DragingDialogs$39$7;

    invoke-direct {v7, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$7;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;)V

    invoke-virtual {v6, v7}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4822
    sget v6, Lcom/foobnix/pdf/info/R$id;->customCSS:I

    invoke-virtual {v0, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    .line 4824
    new-instance v7, Lcom/foobnix/pdf/info/view/DragingDialogs$39$8;

    invoke-direct {v7, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$8;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4845
    sget v6, Lcom/foobnix/pdf/info/R$id;->imageScale:I

    invoke-virtual {v0, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Lcom/foobnix/pdf/info/view/CustomSeek;

    .line 4846
    invoke-virtual {v6, v4}, Lcom/foobnix/pdf/info/view/CustomSeek;->setFloatResult(Z)V

    .line 4847
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v7

    iget v7, v7, Lcom/foobnix/pdf/info/model/BookCSS;->imageScale:F

    const/high16 v9, 0x41200000    # 10.0f

    mul-float/2addr v7, v9

    float-to-int v7, v7

    const-string/jumbo v9, "x"

    const/16 v10, 0x32

    invoke-virtual {v6, v4, v10, v7, v9}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(IIILjava/lang/String;)V

    .line 4848
    new-instance v7, Lcom/foobnix/pdf/info/view/DragingDialogs$39$9;

    invoke-direct {v7, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$9;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;)V

    invoke-virtual {v6, v7}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 4855
    sget v7, Lcom/foobnix/pdf/info/R$id;->enableImageScale:I

    invoke-virtual {v0, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/CheckBox;

    .line 4856
    iget-object v9, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v9}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isTextFormat()Z

    move-result v9

    if-eqz v9, :cond_8

    move v9, v3

    goto :goto_8

    :cond_8
    move v9, v11

    :goto_8
    invoke-virtual {v7, v9}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 4857
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v9

    iget-boolean v9, v9, Lcom/foobnix/model/AppState;->enableImageScale:Z

    invoke-virtual {v7, v9}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 4858
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v9

    iget-boolean v9, v9, Lcom/foobnix/model/AppState;->enableImageScale:Z

    invoke-virtual {v6, v9}, Lcom/foobnix/pdf/info/view/CustomSeek;->setEnabled(Z)V

    .line 4859
    new-instance v9, Lcom/foobnix/pdf/info/view/DragingDialogs$39$10;

    invoke-direct {v9, v1, v6}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$10;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;Lcom/foobnix/pdf/info/view/CustomSeek;)V

    invoke-virtual {v7, v9}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4866
    sget v6, Lcom/foobnix/pdf/info/R$id;->lineHeight:I

    invoke-virtual {v0, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Lcom/foobnix/pdf/info/view/CustomSeek;

    .line 4867
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v7

    iget v7, v7, Lcom/foobnix/pdf/info/model/BookCSS;->lineHeight12:I

    const/16 v9, 0xa

    const/16 v12, 0x1e

    invoke-virtual {v6, v9, v12, v7}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    .line 4868
    new-instance v7, Lcom/foobnix/pdf/info/view/DragingDialogs$39$11;

    invoke-direct {v7, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$11;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;)V

    invoke-virtual {v6, v7}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 4875
    sget v7, Lcom/foobnix/pdf/info/R$id;->paragraphHeight:I

    invoke-virtual {v0, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lcom/foobnix/pdf/info/view/CustomSeek;

    .line 4876
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v9

    iget v9, v9, Lcom/foobnix/pdf/info/model/BookCSS;->paragraphHeight:I

    const/16 v13, 0x14

    invoke-virtual {v7, v3, v13, v9}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    .line 4877
    new-instance v9, Lcom/foobnix/pdf/info/view/DragingDialogs$39$12;

    invoke-direct {v9, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$12;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;)V

    invoke-virtual {v7, v9}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 4884
    sget v9, Lcom/foobnix/pdf/info/R$id;->fontParagraph:I

    invoke-virtual {v0, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Lcom/foobnix/pdf/info/view/CustomSeek;

    .line 4885
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v13

    iget v13, v13, Lcom/foobnix/pdf/info/model/BookCSS;->textIndent:I

    invoke-virtual {v9, v3, v12, v13}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    .line 4886
    new-instance v13, Lcom/foobnix/pdf/info/view/DragingDialogs$39$13;

    invoke-direct {v13, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$13;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;)V

    invoke-virtual {v9, v13}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 4893
    sget v13, Lcom/foobnix/pdf/info/R$id;->emptyLine:I

    invoke-virtual {v0, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Lcom/foobnix/pdf/info/view/CustomSeek;

    .line 4894
    sget-object v14, Lorg/ebookdroid/BookType;->FB2:Lorg/ebookdroid/BookType;

    iget-object v15, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    .line 4896
    invoke-virtual {v15}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v15

    invoke-virtual {v15}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_9

    sget-object v14, Lorg/ebookdroid/BookType;->DOCX:Lorg/ebookdroid/BookType;

    iget-object v15, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    .line 4897
    invoke-virtual {v15}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v15

    invoke-virtual {v15}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_a

    :cond_9
    move v11, v3

    .line 4900
    :cond_a
    invoke-virtual {v13, v11}, Lcom/foobnix/pdf/info/view/CustomSeek;->setVisibility(I)V

    .line 4901
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v11

    iget v11, v11, Lcom/foobnix/pdf/info/model/BookCSS;->emptyLine:I

    invoke-virtual {v13, v3, v12, v11}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    .line 4902
    new-instance v11, Lcom/foobnix/pdf/info/view/DragingDialogs$39$14;

    invoke-direct {v11, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$14;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;)V

    invoke-virtual {v13, v11}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 4911
    sget v11, Lcom/foobnix/pdf/info/R$id;->marginTop:I

    invoke-virtual {v0, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Lcom/foobnix/pdf/info/view/CustomSeek;

    .line 4912
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->isLargeOrXLargeScreen()Z

    move-result v12

    if-eqz v12, :cond_b

    const/16 v10, 0x190

    .line 4913
    :cond_b
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v12

    iget v12, v12, Lcom/foobnix/pdf/info/model/BookCSS;->marginTop:I

    invoke-virtual {v11, v3, v10, v12}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    .line 4914
    new-instance v12, Lcom/foobnix/pdf/info/view/DragingDialogs$39$15;

    invoke-direct {v12, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$15;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;)V

    invoke-virtual {v11, v12}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 4921
    sget v12, Lcom/foobnix/pdf/info/R$id;->marginBottom:I

    invoke-virtual {v0, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Lcom/foobnix/pdf/info/view/CustomSeek;

    .line 4922
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v14

    iget v14, v14, Lcom/foobnix/pdf/info/model/BookCSS;->marginBottom:I

    invoke-virtual {v12, v3, v10, v14}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    .line 4923
    new-instance v14, Lcom/foobnix/pdf/info/view/DragingDialogs$39$16;

    invoke-direct {v14, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$16;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;)V

    invoke-virtual {v12, v14}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 4930
    sget v14, Lcom/foobnix/pdf/info/R$id;->marginLeft:I

    invoke-virtual {v0, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v14

    check-cast v14, Lcom/foobnix/pdf/info/view/CustomSeek;

    .line 4931
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v15

    iget v15, v15, Lcom/foobnix/pdf/info/model/BookCSS;->marginLeft:I

    invoke-virtual {v14, v3, v10, v15}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    .line 4932
    new-instance v15, Lcom/foobnix/pdf/info/view/DragingDialogs$39$17;

    invoke-direct {v15, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$17;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;)V

    invoke-virtual {v14, v15}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 4939
    sget v15, Lcom/foobnix/pdf/info/R$id;->marginRight:I

    invoke-virtual {v0, v15}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v15

    check-cast v15, Lcom/foobnix/pdf/info/view/CustomSeek;

    move/from16 p1, v2

    .line 4940
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/pdf/info/model/BookCSS;->marginRight:I

    invoke-virtual {v15, v3, v10, v2}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    .line 4941
    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$39$18;

    invoke-direct {v2, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$18;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;)V

    invoke-virtual {v15, v2}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 4949
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/pdf/info/model/BookCSS;->fontFolder:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v10, "fontFolder2-2"

    invoke-static {v10, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 4950
    sget v2, Lcom/foobnix/pdf/info/R$id;->fontsFolder:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 4951
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v10

    iget-object v10, v10, Lcom/foobnix/pdf/info/model/BookCSS;->fontFolder:Ljava/lang/String;

    invoke-static {v10}, Lcom/foobnix/android/utils/TxtUtils;->lastTwoPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v2, v10}, Lcom/foobnix/android/utils/TxtUtils;->underline(Landroid/widget/TextView;Ljava/lang/String;)Landroid/widget/TextView;

    .line 4952
    new-instance v10, Lcom/foobnix/pdf/info/view/DragingDialogs$39$19;

    invoke-direct {v10, v1, v2}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$19;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;Landroid/widget/TextView;)V

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4970
    sget v10, Lcom/foobnix/pdf/info/R$id;->downloadFonts:I

    invoke-virtual {v0, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    move/from16 v16, v3

    .line 4972
    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$39$20;

    invoke-direct {v3, v1, v10, v2}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$20;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;Landroid/view/View;Landroid/widget/TextView;)V

    invoke-virtual {v10, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move v3, v4

    .line 4980
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    .line 4981
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    move/from16 v16, v3

    iget-object v3, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    move/from16 v17, v8

    sget v8, Lcom/foobnix/pdf/info/R$string;->width:I

    invoke-virtual {v3, v8}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v10, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4982
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v8, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v10, Lcom/foobnix/pdf/info/R$string;->left:I

    invoke-virtual {v8, v10}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v4, v3, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4983
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v8, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v10, Lcom/foobnix/pdf/info/R$string;->right:I

    invoke-virtual {v8, v10}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v4, v3, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4984
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v8, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v10, Lcom/foobnix/pdf/info/R$string;->center:I

    invoke-virtual {v8, v10}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v4, v3, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4987
    sget v3, Lcom/foobnix/pdf/info/R$id;->textAlign:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 4988
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v8

    iget v8, v8, Lcom/foobnix/pdf/info/model/BookCSS;->textAlign:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v4, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-static {v8}, Lcom/foobnix/android/utils/TxtUtils;->underline(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v8

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4989
    new-instance v8, Lcom/foobnix/pdf/info/view/DragingDialogs$39$21;

    invoke-direct {v8, v1, v4, v3}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$21;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;Ljava/util/Map;Landroid/widget/TextView;)V

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5007
    sget v8, Lcom/foobnix/pdf/info/R$id;->linkColorDay:I

    invoke-virtual {v0, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Lcom/foobnix/pdf/info/view/CustomColorView;

    .line 5009
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v10

    iget-object v10, v10, Lcom/foobnix/pdf/info/model/BookCSS;->linkColorDays:Ljava/lang/String;

    invoke-static {v10}, Lcom/foobnix/android/utils/StringDB;->converToColor(Ljava/lang/String;)Ljava/util/List;

    move-result-object v10

    invoke-virtual {v8, v10}, Lcom/foobnix/pdf/info/view/CustomColorView;->withDefaultColors(Ljava/util/List;)V

    .line 5010
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v10

    iget-object v10, v10, Lcom/foobnix/pdf/info/model/BookCSS;->linkColorDay:Ljava/lang/String;

    invoke-static {v10}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v8, v10}, Lcom/foobnix/pdf/info/view/CustomColorView;->init(I)V

    .line 5011
    new-instance v10, Lcom/foobnix/pdf/info/view/DragingDialogs$39$22;

    invoke-direct {v10, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$22;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;)V

    invoke-virtual {v8, v10}, Lcom/foobnix/pdf/info/view/CustomColorView;->setOnColorChanged(Lcom/foobnix/StringResponse;)V

    .line 5017
    new-instance v10, Lcom/foobnix/pdf/info/view/DragingDialogs$39$23;

    invoke-direct {v10, v1, v8}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$23;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;Lcom/foobnix/pdf/info/view/CustomColorView;)V

    invoke-virtual {v8, v10}, Lcom/foobnix/pdf/info/view/CustomColorView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 5033
    invoke-virtual {v8}, Lcom/foobnix/pdf/info/view/CustomColorView;->getText1()Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {v10}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    const/16 v16, 0x96

    move-object/from16 p1, v2

    invoke-static/range {v16 .. v16}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v2

    iput v2, v10, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 5035
    sget v2, Lcom/foobnix/pdf/info/R$id;->linkColorNight:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/foobnix/pdf/info/view/CustomColorView;

    .line 5036
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v10

    iget-object v10, v10, Lcom/foobnix/pdf/info/model/BookCSS;->linkColorNigths:Ljava/lang/String;

    invoke-static {v10}, Lcom/foobnix/android/utils/StringDB;->converToColor(Ljava/lang/String;)Ljava/util/List;

    move-result-object v10

    invoke-virtual {v2, v10}, Lcom/foobnix/pdf/info/view/CustomColorView;->withDefaultColors(Ljava/util/List;)V

    .line 5037
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v10

    iget-object v10, v10, Lcom/foobnix/pdf/info/model/BookCSS;->linkColorNight:Ljava/lang/String;

    invoke-static {v10}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v2, v10}, Lcom/foobnix/pdf/info/view/CustomColorView;->init(I)V

    .line 5038
    new-instance v10, Lcom/foobnix/pdf/info/view/DragingDialogs$39$24;

    invoke-direct {v10, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$24;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;)V

    invoke-virtual {v2, v10}, Lcom/foobnix/pdf/info/view/CustomColorView;->setOnColorChanged(Lcom/foobnix/StringResponse;)V

    .line 5045
    new-instance v10, Lcom/foobnix/pdf/info/view/DragingDialogs$39$25;

    invoke-direct {v10, v1, v2}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$25;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;Lcom/foobnix/pdf/info/view/CustomColorView;)V

    invoke-virtual {v2, v10}, Lcom/foobnix/pdf/info/view/CustomColorView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 5061
    invoke-virtual {v2}, Lcom/foobnix/pdf/info/view/CustomColorView;->getText1()Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {v10}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    invoke-static/range {v16 .. v16}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v1

    iput v1, v10, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 5063
    sget v1, Lcom/foobnix/pdf/info/R$id;->onResetStyles:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v1

    move-object v10, v0

    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;

    move-object/from16 v16, v14

    move-object v14, v8

    move-object v8, v9

    move-object v9, v11

    move-object/from16 v11, v16

    move-object/from16 v18, v1

    move-object/from16 v16, v10

    move-object v10, v12

    move-object v12, v15

    move-object/from16 v1, p0

    move-object v15, v2

    move-object/from16 v2, p1

    invoke-direct/range {v0 .. v15}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/util/Map;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomColorView;Lcom/foobnix/pdf/info/view/CustomColorView;)V

    move-object v1, v0

    move-object/from16 v0, v18

    .line 5064
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v16
.end method
