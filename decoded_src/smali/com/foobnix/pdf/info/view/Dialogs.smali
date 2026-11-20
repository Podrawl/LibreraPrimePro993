.class public Lcom/foobnix/pdf/info/view/Dialogs;
.super Ljava/lang/Object;
.source "Dialogs.java"


# static fields
.field static create:Landroid/app/AlertDialog;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addTagsDialog(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 4

    .line 1053
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1054
    sget v1, Lcom/foobnix/pdf/info/R$string;->tag:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 1056
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1057
    const-string v2, "#"

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1059
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 1061
    sget v2, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance v3, Lcom/foobnix/pdf/info/view/Dialogs$39;

    invoke-direct {v3, v1}, Lcom/foobnix/pdf/info/view/Dialogs$39;-><init>(Landroid/widget/EditText;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1069
    sget v2, Lcom/foobnix/pdf/info/R$string;->add:I

    new-instance v3, Lcom/foobnix/pdf/info/view/Dialogs$40;

    invoke-direct {v3, v1}, Lcom/foobnix/pdf/info/view/Dialogs$40;-><init>(Landroid/widget/EditText;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1077
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 1078
    new-instance v2, Lcom/foobnix/pdf/info/view/Dialogs$41;

    invoke-direct {v2}, Lcom/foobnix/pdf/info/view/Dialogs$41;-><init>()V

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 1084
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    const/4 v2, -0x1

    .line 1086
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v2

    new-instance v3, Lcom/foobnix/pdf/info/view/Dialogs$42;

    invoke-direct {v3, v1, p0, p1, v0}, Lcom/foobnix/pdf/info/view/Dialogs$42;-><init>(Landroid/widget/EditText;Landroid/content/Context;Ljava/lang/Runnable;Landroid/app/AlertDialog;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public static customValueDialog(Landroid/content/Context;ILcom/foobnix/android/utils/IntegerResponse;)V
    .locals 3

    .line 571
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 572
    sget v1, Lcom/foobnix/pdf/info/R$string;->custom_value:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 574
    new-instance v1, Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/CustomSeek;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x1

    const/16 v2, 0x64

    .line 575
    invoke-virtual {v1, p0, v2, p1}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    .line 576
    new-instance p0, Lcom/foobnix/pdf/info/view/Dialogs$11;

    invoke-direct {p0}, Lcom/foobnix/pdf/info/view/Dialogs$11;-><init>()V

    invoke-virtual {v1, p0}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 583
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "%"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/foobnix/pdf/info/view/CustomSeek;->setValueText(Ljava/lang/String;)V

    .line 585
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 587
    sget p0, Lcom/foobnix/pdf/info/R$string;->apply:I

    new-instance p1, Lcom/foobnix/pdf/info/view/Dialogs$12;

    invoke-direct {p1, p2, v1}, Lcom/foobnix/pdf/info/view/Dialogs$12;-><init>(Lcom/foobnix/android/utils/IntegerResponse;Lcom/foobnix/pdf/info/view/CustomSeek;)V

    invoke-virtual {v0, p0, p1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 594
    sget p0, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance p1, Lcom/foobnix/pdf/info/view/Dialogs$13;

    invoke-direct {p1}, Lcom/foobnix/pdf/info/view/Dialogs$13;-><init>()V

    invoke-virtual {v0, p0, p1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 602
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private getAllTags(Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1261
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 1263
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->bookTags:Ljava/lang/String;

    invoke-static {v1}, Lcom/foobnix/android/utils/StringDB;->asList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Collection;->addAll(Ljava/util/Collection;)Z

    .line 1265
    invoke-static {p1}, Lcom/foobnix/android/utils/StringDB;->asList(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Collection;->addAll(Ljava/util/Collection;)Z

    .line 1266
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object p1

    sget-object v1, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->TAGS:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    invoke-virtual {p1, v1}, Lcom/foobnix/ui2/AppDB;->getAll(Lcom/foobnix/ui2/AppDB$SEARCH_IN;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Collection;->addAll(Ljava/util/Collection;)Z

    .line 1268
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 1269
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1270
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1271
    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 1274
    :cond_1
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1275
    invoke-static {p1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    return-object p1
.end method

.method public static getBCView(Landroid/app/Activity;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;
    .locals 9

    .line 937
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x5

    .line 938
    invoke-static {v1}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v2

    invoke-static {v1}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v3

    invoke-static {v1}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v4

    invoke-static {v1}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v1, 0x1

    .line 939
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 941
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 943
    new-instance v8, Lcom/foobnix/pdf/info/view/Dialogs$33;

    invoke-direct {v8, v1, p1}, Lcom/foobnix/pdf/info/view/Dialogs$33;-><init>(Landroid/os/Handler;Ljava/lang/Runnable;)V

    .line 952
    new-instance v5, Landroid/widget/CheckBox;

    invoke-direct {v5, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 953
    sget p1, Lcom/foobnix/pdf/info/R$string;->enable_contrast_and_brightness:I

    invoke-virtual {v5, p1}, Landroid/widget/CheckBox;->setText(I)V

    .line 954
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppState;->isEnableBCOptional1:Z

    invoke-virtual {v5, p1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 955
    new-instance p1, Lcom/foobnix/pdf/info/view/Dialogs$34;

    invoke-direct {p1, v8}, Lcom/foobnix/pdf/info/view/Dialogs$34;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v5, p1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 964
    new-instance v7, Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-direct {v7, p0}, Lcom/foobnix/pdf/info/view/CustomSeek;-><init>(Landroid/content/Context;)V

    .line 965
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/4 v3, 0x0

    invoke-direct {p1, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, p1}, Lcom/foobnix/pdf/info/view/CustomSeek;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 966
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppState;->contrastImage:I

    const/4 v4, 0x0

    const/16 v6, 0xc8

    invoke-virtual {v7, v4, v6, p1}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    .line 967
    new-instance p1, Lcom/foobnix/pdf/info/view/Dialogs$35;

    invoke-direct {p1, v5, v8}, Lcom/foobnix/pdf/info/view/Dialogs$35;-><init>(Landroid/widget/CheckBox;Ljava/lang/Runnable;)V

    invoke-virtual {v7, p1}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 978
    new-instance v6, Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-direct {v6, p0}, Lcom/foobnix/pdf/info/view/CustomSeek;-><init>(Landroid/content/Context;)V

    .line 979
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, p1}, Lcom/foobnix/pdf/info/view/CustomSeek;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 980
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppState;->brigtnessImage:I

    const/16 v1, -0x64

    const/16 v2, 0x64

    invoke-virtual {v6, v1, v2, p1}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    .line 981
    new-instance p1, Lcom/foobnix/pdf/info/view/Dialogs$36;

    invoke-direct {p1, v5, v8}, Lcom/foobnix/pdf/info/view/Dialogs$36;-><init>(Landroid/widget/CheckBox;Ljava/lang/Runnable;)V

    invoke-virtual {v6, p1}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 992
    new-instance p1, Landroid/widget/CheckBox;

    invoke-direct {p1, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 993
    sget v1, Lcom/foobnix/pdf/info/R$string;->make_text_bold:I

    invoke-virtual {p1, v1}, Landroid/widget/CheckBox;->setText(I)V

    .line 994
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->bolderTextOnImage:Z

    invoke-virtual {p1, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 995
    new-instance v1, Lcom/foobnix/pdf/info/view/Dialogs$37;

    invoke-direct {v1, v5, v8}, Lcom/foobnix/pdf/info/view/Dialogs$37;-><init>(Landroid/widget/CheckBox;Ljava/lang/Runnable;)V

    invoke-virtual {p1, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1007
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1008
    sget v2, Lcom/foobnix/pdf/info/R$string;->contrast:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 1010
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1011
    sget v3, Lcom/foobnix/pdf/info/R$string;->brightness:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(I)V

    .line 1013
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1014
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1015
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1016
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1017
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1018
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1020
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1021
    sget v1, Lcom/foobnix/pdf/info/R$style;->textLinkStyle:I

    invoke-virtual {p1, p0, v1}, Landroid/widget/TextView;->setTextAppearance(Landroid/content/Context;I)V

    .line 1022
    sget v1, Lcom/foobnix/pdf/info/R$string;->restore_defaults_short:I

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(I)V

    .line 1023
    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 1024
    new-instance v3, Lcom/foobnix/pdf/info/view/Dialogs$38;

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Lcom/foobnix/pdf/info/view/Dialogs$38;-><init>(Landroid/app/Activity;Landroid/widget/CheckBox;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Ljava/lang/Runnable;)V

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1048
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method static synthetic lambda$replaceTTSDialog$0(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 1

    .line 107
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iput-object p1, v0, Lcom/foobnix/pdf/info/model/BookCSS;->dictPath:Ljava/lang/String;

    const/16 p1, 0x8

    .line 108
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method static synthetic lambda$replaceTTSDialog$1(Ljava/lang/String;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 1

    .line 106
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p2

    iget-object p2, p2, Lcom/foobnix/pdf/info/model/BookCSS;->dictPath:Ljava/lang/String;

    new-instance v0, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda9;

    invoke-direct {v0, p1}, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda9;-><init>(Landroid/widget/TextView;)V

    invoke-static {p2, p0, v0}, Lcom/foobnix/android/utils/StringDB;->delete(Ljava/lang/String;Ljava/lang/String;Lcom/foobnix/android/utils/StringResult;)V

    return-void
.end method

.method static synthetic lambda$replaceTTSDialog$10(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 1

    .line 407
    move-object p2, p0

    check-cast p2, Landroidx/fragment/app/FragmentActivity;

    const-string v0, ".txt"

    invoke-static {p2, v0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->chooseFile(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;)Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;

    move-result-object p2

    new-instance v0, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p1}, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda5;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    invoke-virtual {p2, v0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->setOnSelectListener(Lcom/foobnix/android/utils/ResultResponse2;)V

    return-void
.end method

.method static synthetic lambda$replaceTTSDialog$11(Lcom/foobnix/pdf/info/view/RunnableBoolean;Landroid/view/View;)V
    .locals 1

    .line 475
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object p1, p1, Lcom/foobnix/model/AppState;->lineTTSReplacements3:Ljava/lang/String;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "lineTTSReplacements3"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 476
    invoke-interface {p0}, Lcom/foobnix/pdf/info/view/RunnableBoolean;->run()Z

    move-result p0

    if-nez p0, :cond_0

    .line 477
    sget-object p0, Lcom/foobnix/pdf/info/view/Dialogs;->create:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    :cond_0
    return-void
.end method

.method static synthetic lambda$replaceTTSDialog$12(Landroid/app/Activity;Landroid/view/View;)V
    .locals 1

    .line 483
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const-string/jumbo v0, "{\'*[()\"\u00ab\u00bb*\u201d\u201c/\\\\[\\\\]]\':\' \' , \'*[?!:;\u2013|\u2014|\u2015]\':\'. \' , \'it\u2019s\':\'it is\' , \'#bla\':\'bla disabled\' , \'*(L|l)ibre.\':\'$1ibr\u00e9ra\'}"

    iput-object v0, p1, Lcom/foobnix/model/AppState;->lineTTSReplacements3:Ljava/lang/String;

    .line 485
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p1

    const-string v0, ""

    iput-object v0, p1, Lcom/foobnix/pdf/info/model/BookCSS;->dictPath:Ljava/lang/String;

    .line 487
    sget-object p1, Lcom/foobnix/pdf/info/view/Dialogs;->create:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 488
    invoke-static {p0}, Lcom/foobnix/pdf/info/view/Dialogs;->replaceTTSDialog(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic lambda$replaceTTSDialog$2(Landroid/app/Activity;Ljava/lang/String;Landroid/app/Dialog;)Z
    .locals 8

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 302
    :try_start_0
    new-instance v2, Lorg/librera/LinkedJSONObject;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/model/AppState;->lineTTSReplacements3:Ljava/lang/String;

    invoke-direct {v2, v3}, Lorg/librera/LinkedJSONObject;-><init>(Ljava/lang/String;)V

    .line 305
    invoke-virtual {v2}, Lorg/librera/LinkedJSONObject;->keys()Ljava/util/Iterator;

    move-result-object v3

    .line 306
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 307
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 308
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 309
    invoke-virtual {v2, v5}, Lorg/librera/LinkedJSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 310
    const-string v7, "\"%s\" \"%s\"\n"

    filled-new-array {v5, v6}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v7, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 312
    :cond_0
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/foobnix/android/utils/IO;->writeString(Ljava/io/File;Ljava/lang/String;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 315
    sget v2, Lcom/foobnix/pdf/info/R$string;->msg_unexpected_error:I

    invoke-static {p0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    .line 316
    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {p1, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 318
    :goto_1
    sget p1, Lcom/foobnix/pdf/info/R$string;->success:I

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 319
    invoke-static {}, Lcom/foobnix/android/utils/Vibro;->vibrate()V

    .line 320
    invoke-virtual {p2}, Landroid/app/Dialog;->dismiss()V

    return v0
.end method

.method static synthetic lambda$replaceTTSDialog$3(Lcom/foobnix/pdf/info/view/RunnableBoolean;Landroid/app/Activity;Landroid/view/View;)V
    .locals 0

    .line 295
    invoke-interface {p0}, Lcom/foobnix/pdf/info/view/RunnableBoolean;->run()Z

    .line 298
    move-object p0, p1

    check-cast p0, Landroidx/fragment/app/FragmentActivity;

    const-string p2, "TTS-RegEx.txt"

    invoke-static {p0, p2}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->createFile(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;)Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;

    move-result-object p0

    new-instance p2, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda10;

    invoke-direct {p2, p1}, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda10;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p0, p2}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->setOnSelectListener(Lcom/foobnix/android/utils/ResultResponse2;)V

    return-void
.end method

.method static synthetic lambda$replaceTTSDialog$4(Landroid/app/Activity;Ljava/lang/String;Landroid/app/Dialog;)Z
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 337
    :try_start_0
    new-instance v2, Lorg/librera/LinkedJSONObject;

    invoke-direct {v2}, Lorg/librera/LinkedJSONObject;-><init>()V

    .line 339
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    new-instance p1, Lcom/foobnix/pdf/info/view/Dialogs$4;

    invoke-direct {p1, v2}, Lcom/foobnix/pdf/info/view/Dialogs$4;-><init>(Lorg/librera/LinkedJSONObject;)V

    invoke-static {v3, p1}, Lcom/foobnix/android/utils/TxtUtils;->processDict(Ljava/io/InputStream;Lcom/foobnix/android/utils/TxtUtils$ReplaceRule;)V

    .line 359
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    invoke-virtual {v2}, Lorg/librera/LinkedJSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p1, Lcom/foobnix/model/AppState;->lineTTSReplacements3:Ljava/lang/String;

    .line 360
    sget p1, Lcom/foobnix/pdf/info/R$string;->success:I

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 362
    invoke-static {}, Lcom/foobnix/android/utils/Vibro;->vibrate()V

    .line 363
    invoke-virtual {p2}, Landroid/app/Dialog;->dismiss()V

    .line 365
    sget-object p1, Lcom/foobnix/pdf/info/view/Dialogs;->create:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 367
    invoke-static {p0}, Lcom/foobnix/pdf/info/view/Dialogs;->replaceTTSDialog(Landroid/app/Activity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 371
    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {p1, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 372
    sget p1, Lcom/foobnix/pdf/info/R$string;->msg_unexpected_error:I

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 373
    invoke-static {}, Lcom/foobnix/android/utils/Vibro;->vibrate()V

    .line 374
    invoke-virtual {p2}, Landroid/app/Dialog;->dismiss()V

    :goto_0
    return v1
.end method

.method static synthetic lambda$replaceTTSDialog$5(Landroid/app/Activity;Landroid/view/View;)V
    .locals 1

    .line 334
    move-object p1, p0

    check-cast p1, Landroidx/fragment/app/FragmentActivity;

    const-string v0, "TTS-RegEx.txt"

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->chooseFile(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;)Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;

    move-result-object p1

    new-instance v0, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->setOnSelectListener(Lcom/foobnix/android/utils/ResultResponse2;)V

    return-void
.end method

.method static synthetic lambda$replaceTTSDialog$6(Ljava/lang/String;)V
    .locals 1

    .line 410
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iput-object p0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->dictPath:Ljava/lang/String;

    return-void
.end method

.method static synthetic lambda$replaceTTSDialog$7(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 1

    .line 418
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iput-object p1, v0, Lcom/foobnix/pdf/info/model/BookCSS;->dictPath:Ljava/lang/String;

    const/16 p1, 0x8

    .line 419
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method static synthetic lambda$replaceTTSDialog$8(Ljava/lang/String;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 1

    .line 417
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p2

    iget-object p2, p2, Lcom/foobnix/pdf/info/model/BookCSS;->dictPath:Ljava/lang/String;

    new-instance v0, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda6;

    invoke-direct {v0, p1}, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda6;-><init>(Landroid/widget/TextView;)V

    invoke-static {p2, p0, v0}, Lcom/foobnix/android/utils/StringDB;->delete(Ljava/lang/String;Ljava/lang/String;Lcom/foobnix/android/utils/StringResult;)V

    return-void
.end method

.method static synthetic lambda$replaceTTSDialog$9(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/app/Dialog;)Z
    .locals 4

    .line 408
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->dictPath:Ljava/lang/String;

    invoke-static {v0, p2}, Lcom/foobnix/android/utils/StringDB;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 409
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->dictPath:Ljava/lang/String;

    new-instance v1, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {v0, p2, v1}, Lcom/foobnix/android/utils/StringDB;->add(Ljava/lang/String;Ljava/lang/String;Lcom/foobnix/android/utils/StringResult;)V

    .line 413
    invoke-static {p0, p2}, Lcom/foobnix/android/utils/UI;->text(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p0

    .line 414
    invoke-virtual {p0}, Landroid/widget/TextView;->setSingleLine()V

    .line 415
    sget v0, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v1, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v2, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v3, Lcom/foobnix/android/utils/Dips;->DP_2:I

    invoke-virtual {p0, v0, v1, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 416
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->START:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 417
    new-instance v0, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda3;

    invoke-direct {v0, p2, p0}, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda3;-><init>(Ljava/lang/String;Landroid/widget/TextView;)V

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 421
    invoke-virtual {p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 423
    invoke-static {}, Lcom/foobnix/android/utils/Vibro;->vibrate()V

    .line 425
    :cond_0
    invoke-virtual {p3}, Landroid/app/Dialog;->dismiss()V

    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$showSyncLOGDialog$13(Landroid/widget/TextView;)V
    .locals 1

    .line 509
    sget-object v0, Lcom/foobnix/drive/GFile;->debugOut:Ljava/lang/String;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$showSyncLOGDialog$14(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 2

    .line 508
    :catch_0
    :goto_0
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 509
    new-instance v0, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda4;

    invoke-direct {v0, p2}, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda4;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const-wide/16 v0, 0x3e8

    .line 511
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_0
    return-void
.end method

.method static synthetic lambda$showSyncLOGDialog$15(Landroid/view/View;)V
    .locals 0

    .line 528
    const-string p0, ""

    sput-object p0, Lcom/foobnix/drive/GFile;->debugOut:Ljava/lang/String;

    return-void
.end method

.method static synthetic lambda$showTagsDialog$16(Landroid/app/Activity;Ljava/util/List;Lcom/foobnix/android/utils/BaseItemLayoutAdapter;Landroid/view/View;)V
    .locals 0

    .line 1181
    new-instance p3, Lcom/foobnix/pdf/info/view/Dialogs$44;

    invoke-direct {p3, p1, p2}, Lcom/foobnix/pdf/info/view/Dialogs$44;-><init>(Ljava/util/List;Lcom/foobnix/android/utils/BaseItemLayoutAdapter;)V

    invoke-static {p0, p3}, Lcom/foobnix/pdf/info/view/Dialogs;->addTagsDialog(Landroid/content/Context;Ljava/lang/Runnable;)V

    return-void
.end method

.method public static loadingBook(Landroid/content/Context;Ljava/lang/Runnable;)Landroid/app/AlertDialog;
    .locals 8

    const/4 v0, 0x0

    .line 699
    :try_start_0
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/sys/TempHolder;->loadingCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 700
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 701
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v3

    sget v4, Lcom/foobnix/pdf/info/R$layout;->dialog_loading_book:I

    invoke-virtual {v3, v4, v0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v3

    .line 702
    sget v4, Lcom/foobnix/pdf/info/R$id;->text1:I

    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 704
    sget v5, Lcom/foobnix/pdf/info/R$id;->MyProgressBarLoading:I

    invoke-virtual {v3, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Lcom/foobnix/pdf/info/view/MyProgressBar;

    .line 705
    invoke-virtual {v5, v2}, Lcom/foobnix/pdf/info/view/MyProgressBar;->setSaveEnabled(Z)V

    .line 706
    invoke-virtual {v5, v2}, Lcom/foobnix/pdf/info/view/MyProgressBar;->setSaveFromParentEnabled(Z)V

    .line 708
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getTextOrIconColor()I

    move-result v6

    .line 710
    sget v7, Lcom/foobnix/pdf/info/R$id;->onCancel:I

    invoke-virtual {v3, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/ImageView;

    .line 712
    invoke-static {v7, v6}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageNoAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 713
    invoke-virtual {v5}, Lcom/foobnix/pdf/info/view/MyProgressBar;->getIndeterminateDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-static {v5, v6}, Lcom/foobnix/pdf/info/TintUtil;->setDrawableTint(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    .line 714
    invoke-static {v4, v6}, Lcom/foobnix/pdf/info/TintUtil;->setTintText(Landroid/widget/TextView;I)V

    .line 716
    sget v4, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 718
    new-instance v4, Lcom/foobnix/pdf/info/view/Dialogs$18;

    invoke-direct {v4, p1}, Lcom/foobnix/pdf/info/view/Dialogs$18;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v7, v4}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 729
    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 730
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 732
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    .line 733
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/view/Window;->clearFlags(I)V

    .line 735
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isExperimental:Z

    if-eqz v1, :cond_0

    .line 736
    invoke-static {p0}, Lcom/foobnix/android/utils/WebViewUtils;->init(Landroid/content/Context;)V

    .line 738
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 739
    new-instance v3, Lcom/foobnix/pdf/info/view/Dialogs$19;

    invoke-direct {v3, v1, v2, p0}, Lcom/foobnix/pdf/info/view/Dialogs$19;-><init>(JLandroid/content/Context;)V

    invoke-virtual {p1, v3}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    return-object v0
.end method

.method public static replaceTTSDialog(Landroid/app/Activity;)V
    .locals 16

    move-object/from16 v1, p0

    .line 92
    new-instance v2, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-direct {v2, v1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 93
    invoke-virtual {v2, v3}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->setOrientation(I)V

    const/4 v4, 0x0

    .line 96
    new-array v0, v4, [Landroid/view/View;

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/UI;->verticalLayout(Landroid/app/Activity;[Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 98
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->dictPath:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 99
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->dictPath:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/android/utils/StringDB;->asList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 100
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 101
    invoke-static {v1, v6}, Lcom/foobnix/android/utils/UI;->text(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v7

    .line 102
    invoke-virtual {v7}, Landroid/widget/TextView;->setSingleLine()V

    .line 103
    sget-object v8, Landroid/text/TextUtils$TruncateAt;->START:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 104
    sget v8, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v9, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v10, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v11, Lcom/foobnix/android/utils/Dips;->DP_2:I

    invoke-virtual {v7, v8, v9, v10, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 106
    new-instance v8, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda11;

    invoke-direct {v8, v6, v7}, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda11;-><init>(Ljava/lang/String;Landroid/widget/TextView;)V

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 110
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 113
    :cond_0
    invoke-virtual {v2, v5}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->addView(Landroid/view/View;)V

    .line 117
    :try_start_0
    new-instance v0, Lorg/librera/LinkedJSONObject;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v6

    iget-object v6, v6, Lcom/foobnix/model/AppState;->lineTTSReplacements3:Ljava/lang/String;

    invoke-direct {v0, v6}, Lorg/librera/LinkedJSONObject;-><init>(Ljava/lang/String;)V

    .line 118
    const-string v6, "TTS-load"

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v7

    iget-object v7, v7, Lcom/foobnix/model/AppState;->lineTTSReplacements3:Ljava/lang/String;

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 122
    invoke-virtual {v0}, Lorg/librera/LinkedJSONObject;->keys()Ljava/util/Iterator;

    move-result-object v6

    .line 124
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    .line 126
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 127
    invoke-virtual {v0, v7}, Lorg/librera/LinkedJSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 129
    const-string v9, "TTS-load-key"

    filled-new-array {v7, v8}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 131
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 132
    sget v10, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v11, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v12, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v13, Lcom/foobnix/android/utils/Dips;->DP_2:I

    invoke-virtual {v2, v10, v11, v12, v13}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->setPadding(IIII)V

    const/high16 v10, 0x40000000    # 2.0f

    .line 133
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setWeightSum(F)V

    .line 134
    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v10, 0x10

    .line 135
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 137
    new-instance v10, Landroid/widget/EditText;

    invoke-direct {v10, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/high16 v11, 0x41600000    # 14.0f

    .line 138
    invoke-virtual {v10, v11}, Landroid/widget/EditText;->setTextSize(F)V

    .line 139
    sget v12, Lcom/foobnix/android/utils/Dips;->DP_150:I

    invoke-virtual {v10, v12}, Landroid/widget/EditText;->setWidth(I)V

    .line 140
    invoke-virtual {v10, v7}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 141
    invoke-virtual {v10}, Landroid/widget/EditText;->setSingleLine()V

    .line 144
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 145
    const-string v12, ">"

    invoke-virtual {v7, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 146
    sget v12, Lcom/foobnix/android/utils/Dips;->DP_10:I

    sget v13, Lcom/foobnix/android/utils/Dips;->DP_10:I

    invoke-virtual {v2, v12, v4, v13, v4}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->setPadding(IIII)V

    .line 149
    new-instance v12, Landroid/widget/EditText;

    invoke-direct {v12, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 150
    invoke-virtual {v12, v11}, Landroid/widget/EditText;->setTextSize(F)V

    .line 151
    sget v11, Lcom/foobnix/android/utils/Dips;->DP_120:I

    invoke-virtual {v12, v11}, Landroid/widget/EditText;->setWidth(I)V

    .line 152
    invoke-virtual {v12, v8}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 153
    invoke-virtual {v12}, Landroid/widget/EditText;->setSingleLine()V

    .line 154
    const-string v8, "_"

    invoke-virtual {v12, v8}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 157
    new-instance v8, Landroid/widget/ImageView;

    invoke-direct {v8, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 158
    sget v11, Lcom/foobnix/android/utils/Dips;->DP_4:I

    sget v13, Lcom/foobnix/android/utils/Dips;->DP_4:I

    sget v14, Lcom/foobnix/android/utils/Dips;->DP_4:I

    sget v15, Lcom/foobnix/android/utils/Dips;->DP_4:I

    invoke-virtual {v8, v11, v13, v14, v15}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 159
    sget v11, Lcom/foobnix/android/utils/Dips;->DP_20:I

    invoke-virtual {v8, v11}, Landroid/widget/ImageView;->setMaxWidth(I)V

    .line 160
    sget v11, Lcom/foobnix/android/utils/Dips;->DP_20:I

    invoke-virtual {v8, v11}, Landroid/widget/ImageView;->setMaxHeight(I)V

    .line 162
    sget v11, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_599_menu_close:I

    invoke-virtual {v8, v11}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 163
    invoke-static {v8}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;)Landroid/widget/ImageView;

    .line 165
    new-instance v11, Lcom/foobnix/pdf/info/view/Dialogs$1;

    invoke-direct {v11, v2, v9}, Lcom/foobnix/pdf/info/view/Dialogs$1;-><init>(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;Landroid/widget/LinearLayout;)V

    invoke-virtual {v8, v11}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 173
    new-instance v11, Landroid/widget/ImageView;

    invoke-direct {v11, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 174
    sget v13, Lcom/foobnix/android/utils/Dips;->DP_4:I

    sget v14, Lcom/foobnix/android/utils/Dips;->DP_4:I

    sget v15, Lcom/foobnix/android/utils/Dips;->DP_4:I

    sget v3, Lcom/foobnix/android/utils/Dips;->DP_4:I

    invoke-virtual {v11, v13, v14, v15, v3}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 175
    sget v3, Lcom/foobnix/android/utils/Dips;->DP_20:I

    invoke-virtual {v11, v3}, Landroid/widget/ImageView;->setMaxWidth(I)V

    .line 176
    sget v3, Lcom/foobnix/android/utils/Dips;->DP_20:I

    invoke-virtual {v11, v3}, Landroid/widget/ImageView;->setMaxHeight(I)V

    .line 178
    sget v3, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_600_menu:I

    invoke-virtual {v11, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 179
    invoke-static {v11}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;)Landroid/widget/ImageView;

    .line 182
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, -0x2

    invoke-direct {v3, v14, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v3}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 183
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, 0x0

    invoke-direct {v3, v14, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v14, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v12, v3}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 185
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v14, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v3}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 186
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v14, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v3}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 188
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 189
    invoke-virtual {v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 190
    invoke-virtual {v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 191
    invoke-virtual {v9, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 192
    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 194
    invoke-virtual {v2, v9}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->addView(Landroid/view/View;)V

    .line 195
    invoke-virtual {v2, v9, v11}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->setViewDraggable(Landroid/view/View;Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v3, 0x1

    goto/16 :goto_1

    :catch_0
    move-exception v0

    .line 199
    new-array v3, v4, [Ljava/lang/Object;

    invoke-static {v0, v3}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 202
    :cond_1
    new-instance v0, Landroid/widget/TextView;

    sget v3, Lcom/foobnix/pdf/info/R$style;->textLink:I

    const/4 v6, 0x0

    invoke-direct {v0, v1, v6, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 203
    sget v3, Lcom/foobnix/pdf/info/R$string;->add_rule:I

    invoke-virtual {v1, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 204
    sget v3, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v7, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v8, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v9, Lcom/foobnix/android/utils/Dips;->DP_2:I

    invoke-virtual {v0, v3, v7, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 206
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 207
    new-instance v3, Lcom/foobnix/pdf/info/view/Dialogs$2;

    invoke-direct {v3, v1, v2}, Lcom/foobnix/pdf/info/view/Dialogs$2;-><init>(Landroid/app/Activity;Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 238
    new-instance v3, Lcom/foobnix/pdf/info/view/Dialogs$3;

    invoke-direct {v3, v2, v1}, Lcom/foobnix/pdf/info/view/Dialogs$3;-><init>(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;Landroid/app/Activity;)V

    .line 290
    new-instance v7, Landroid/widget/TextView;

    sget v8, Lcom/foobnix/pdf/info/R$style;->textLink:I

    invoke-direct {v7, v1, v6, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 291
    sget v8, Lcom/foobnix/pdf/info/R$string;->export_:I

    invoke-virtual {v1, v8}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 292
    sget v8, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v9, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v10, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v11, Lcom/foobnix/android/utils/Dips;->DP_2:I

    invoke-virtual {v7, v8, v9, v10, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 293
    invoke-static {v7}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 294
    new-instance v8, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda12;

    invoke-direct {v8, v3, v1}, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda12;-><init>(Lcom/foobnix/pdf/info/view/RunnableBoolean;Landroid/app/Activity;)V

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 328
    new-instance v8, Landroid/widget/TextView;

    sget v9, Lcom/foobnix/pdf/info/R$style;->textLink:I

    invoke-direct {v8, v1, v6, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 329
    sget v9, Lcom/foobnix/pdf/info/R$string;->import_:I

    invoke-virtual {v1, v9}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 330
    sget v9, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v10, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v11, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v12, Lcom/foobnix/android/utils/Dips;->DP_2:I

    invoke-virtual {v8, v9, v10, v11, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 331
    invoke-static {v8}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 332
    new-instance v9, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda13;

    invoke-direct {v9, v1}, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda13;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 381
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 382
    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 384
    invoke-virtual {v0}, Landroid/widget/TextView;->setSingleLine()V

    .line 385
    invoke-virtual {v7}, Landroid/widget/TextView;->setSingleLine()V

    .line 386
    invoke-virtual {v8}, Landroid/widget/TextView;->setSingleLine()V

    .line 388
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 389
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 390
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 393
    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 394
    const-string v0, " ("

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/Views;->newText(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 395
    invoke-virtual {v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 396
    const-string v0, " | "

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/Views;->newText(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 397
    invoke-virtual {v9, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 398
    const-string v0, " )"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/Views;->newText(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 400
    invoke-static {v1, v9}, Lcom/foobnix/android/utils/Views;->newFrameLayout(Landroid/content/Context;Landroid/view/View;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->addView(Landroid/view/View;)V

    .line 402
    new-instance v0, Landroid/widget/TextView;

    sget v4, Lcom/foobnix/pdf/info/R$style;->textLink:I

    invoke-direct {v0, v1, v6, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 403
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget v7, Lcom/foobnix/pdf/info/R$string;->add_dictionary:I

    invoke-virtual {v1, v7}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " (.txt RegEx @Voice)"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 404
    sget v4, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v7, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v8, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v9, Lcom/foobnix/android/utils/Dips;->DP_2:I

    invoke-virtual {v0, v4, v7, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 405
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 406
    new-instance v4, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda14;

    invoke-direct {v4, v1, v5}, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda14;-><init>(Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 431
    invoke-virtual {v0}, Landroid/widget/TextView;->setSingleLine()V

    .line 432
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 433
    invoke-virtual {v2, v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->addView(Landroid/view/View;)V

    .line 435
    new-instance v0, Landroid/widget/TextView;

    sget v4, Lcom/foobnix/pdf/info/R$style;->textLink:I

    invoke-direct {v0, v1, v6, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 436
    sget v4, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v5, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v6, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v7, Lcom/foobnix/android/utils/Dips;->DP_2:I

    invoke-virtual {v0, v4, v5, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 438
    invoke-virtual {v0}, Landroid/widget/TextView;->setSingleLine()V

    .line 439
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 441
    sget v4, Lcom/foobnix/pdf/info/R$string;->restore_defaults_short:I

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(I)V

    .line 442
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 443
    invoke-virtual {v2, v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->addView(Landroid/view/View;)V

    .line 446
    new-instance v4, Landroid/widget/ScrollView;

    invoke-direct {v4, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    .line 447
    invoke-virtual {v4, v5}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 448
    invoke-virtual {v4, v5}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 449
    invoke-virtual {v4, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 452
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 453
    sget v6, Lcom/foobnix/pdf/info/R$string;->replacements:I

    invoke-virtual {v2, v6}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 454
    invoke-virtual {v2, v5}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 455
    invoke-virtual {v2, v4}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 456
    sget v4, Lcom/foobnix/pdf/info/R$string;->close:I

    new-instance v5, Lcom/foobnix/pdf/info/view/Dialogs$5;

    invoke-direct {v5}, Lcom/foobnix/pdf/info/view/Dialogs$5;-><init>()V

    invoke-virtual {v2, v4, v5}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 463
    sget v4, Lcom/foobnix/pdf/info/R$string;->apply:I

    new-instance v5, Lcom/foobnix/pdf/info/view/Dialogs$6;

    invoke-direct {v5}, Lcom/foobnix/pdf/info/view/Dialogs$6;-><init>()V

    invoke-virtual {v2, v4, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 470
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v2

    sput-object v2, Lcom/foobnix/pdf/info/view/Dialogs;->create:Landroid/app/AlertDialog;

    .line 471
    invoke-virtual {v2}, Landroid/app/AlertDialog;->show()V

    .line 473
    sget-object v2, Lcom/foobnix/pdf/info/view/Dialogs;->create:Landroid/app/AlertDialog;

    const/4 v4, -0x1

    invoke-virtual {v2, v4}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v2

    new-instance v4, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda15;

    invoke-direct {v4, v3}, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda15;-><init>(Lcom/foobnix/pdf/info/view/RunnableBoolean;)V

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 482
    new-instance v2, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda16;

    invoke-direct {v2, v1}, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda16;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 492
    sget-object v0, Lcom/foobnix/pdf/info/view/Dialogs;->create:Landroid/app/AlertDialog;

    new-instance v2, Lcom/foobnix/pdf/info/view/Dialogs$7;

    invoke-direct {v2, v1}, Lcom/foobnix/pdf/info/view/Dialogs$7;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    return-void
.end method

.method public static showContrastDialogByUrl(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 2

    .line 916
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 917
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 918
    sget v1, Lcom/foobnix/pdf/info/R$string;->contrast_and_brightness:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 920
    invoke-static {p0, p1}, Lcom/foobnix/pdf/info/view/Dialogs;->getBCView(Landroid/app/Activity;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object p0

    .line 921
    invoke-virtual {v0, p0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 923
    sget p0, Lcom/foobnix/pdf/info/R$string;->ok:I

    new-instance v1, Lcom/foobnix/pdf/info/view/Dialogs$32;

    invoke-direct {v1, p1}, Lcom/foobnix/pdf/info/view/Dialogs$32;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 933
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public static showDeltaPage(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;ILjava/lang/Runnable;)V
    .locals 3

    .line 857
    invoke-static {}, Lcom/foobnix/android/utils/Vibro;->vibrate()V

    .line 858
    sget v0, Lcom/foobnix/pdf/info/R$string;->set_the_current_page_number:I

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 860
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 861
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 863
    new-instance v0, Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x2

    .line 864
    invoke-virtual {v0, p0}, Landroid/widget/EditText;->setInputType(I)V

    const/16 p0, 0x64

    .line 865
    invoke-static {p0}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/EditText;->setMaxWidth(I)V

    .line 866
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 868
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const/4 p0, 0x0

    .line 869
    invoke-virtual {v1, p0}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 870
    sget p0, Lcom/foobnix/pdf/info/R$string;->ok:I

    new-instance p2, Lcom/foobnix/pdf/info/view/Dialogs$28;

    invoke-direct {p2, v0, p1, p3}, Lcom/foobnix/pdf/info/view/Dialogs$28;-><init>(Landroid/widget/EditText;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V

    invoke-virtual {v1, p0, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 882
    sget p0, Lcom/foobnix/pdf/info/R$string;->restore_defaults_short:I

    new-instance p2, Lcom/foobnix/pdf/info/view/Dialogs$29;

    invoke-direct {p2, p1, p3}, Lcom/foobnix/pdf/info/view/Dialogs$29;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V

    invoke-virtual {v1, p0, p2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 898
    sget p0, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance p2, Lcom/foobnix/pdf/info/view/Dialogs$30;

    invoke-direct {p2}, Lcom/foobnix/pdf/info/view/Dialogs$30;-><init>()V

    invoke-virtual {v1, p0, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 904
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 905
    new-instance p2, Lcom/foobnix/pdf/info/view/Dialogs$31;

    invoke-direct {p2, p1}, Lcom/foobnix/pdf/info/view/Dialogs$31;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    invoke-virtual {p0, p2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 912
    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public static showEditDialog(Landroid/content/Context;ZLjava/lang/String;Ljava/lang/String;Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Z",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 760
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 761
    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 762
    new-instance p2, Landroid/widget/EditText;

    invoke-direct {p2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 763
    invoke-virtual {p2}, Landroid/widget/EditText;->setSingleLine()V

    .line 764
    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 765
    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 766
    sget p3, Lcom/foobnix/pdf/info/R$string;->apply:I

    new-instance v1, Lcom/foobnix/pdf/info/view/Dialogs$20;

    invoke-direct {v1, p4, p2}, Lcom/foobnix/pdf/info/view/Dialogs$20;-><init>(Lcom/foobnix/android/utils/ResultResponse;Landroid/widget/EditText;)V

    invoke-virtual {v0, p3, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    if-nez p1, :cond_0

    .line 773
    sget p1, Lcom/foobnix/pdf/info/R$string;->add:I

    new-instance p3, Lcom/foobnix/pdf/info/view/Dialogs$21;

    invoke-direct {p3, p4, p2}, Lcom/foobnix/pdf/info/view/Dialogs$21;-><init>(Lcom/foobnix/android/utils/ResultResponse;Landroid/widget/EditText;)V

    invoke-virtual {v0, p1, p3}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 780
    :cond_0
    sget p1, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance p3, Lcom/foobnix/pdf/info/view/Dialogs$22;

    invoke-direct {p3}, Lcom/foobnix/pdf/info/view/Dialogs$22;-><init>()V

    invoke-virtual {v0, p1, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 787
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    .line 789
    new-instance p3, Lcom/foobnix/pdf/info/view/Dialogs$23;

    invoke-direct {p3, p2}, Lcom/foobnix/pdf/info/view/Dialogs$23;-><init>(Landroid/widget/EditText;)V

    invoke-virtual {p1, p3}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    const/4 p3, -0x3

    .line 797
    invoke-virtual {p1, p3}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    new-instance p3, Lcom/foobnix/pdf/info/view/Dialogs$24;

    invoke-direct {p3, p0, p2}, Lcom/foobnix/pdf/info/view/Dialogs$24;-><init>(Landroid/content/Context;Landroid/widget/EditText;)V

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public static showEditDialog2(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 818
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 819
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 820
    new-instance p1, Landroid/widget/EditText;

    invoke-direct {p1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 821
    invoke-virtual {p1}, Landroid/widget/EditText;->setSingleLine()V

    if-eqz p2, :cond_1

    .line 824
    const-string v1, "/"

    invoke-virtual {p2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 825
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 827
    :cond_0
    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 828
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setSelection(I)V

    .line 830
    :cond_1
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 831
    sget p2, Lcom/foobnix/pdf/info/R$string;->ok:I

    new-instance v1, Lcom/foobnix/pdf/info/view/Dialogs$25;

    invoke-direct {v1, p3, p1}, Lcom/foobnix/pdf/info/view/Dialogs$25;-><init>(Lcom/foobnix/android/utils/ResultResponse;Landroid/widget/EditText;)V

    invoke-virtual {v0, p2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 839
    sget p2, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance p3, Lcom/foobnix/pdf/info/view/Dialogs$26;

    invoke-direct {p3}, Lcom/foobnix/pdf/info/view/Dialogs$26;-><init>()V

    invoke-virtual {v0, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 844
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p2

    .line 845
    new-instance p3, Lcom/foobnix/pdf/info/view/Dialogs$27;

    invoke-direct {p3, p1, p0}, Lcom/foobnix/pdf/info/view/Dialogs$27;-><init>(Landroid/widget/EditText;Landroid/app/Activity;)V

    invoke-virtual {p2, p3}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 852
    invoke-virtual {p2}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public static showLinksColorDialog(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 12

    .line 606
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 607
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 608
    sget v1, Lcom/foobnix/pdf/info/R$string;->link_color:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 610
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    .line 611
    sget v2, Lcom/foobnix/pdf/info/R$layout;->dialog_links_color:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    .line 613
    sget v3, Lcom/foobnix/pdf/info/R$id;->isUiTextColor:I

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/CheckBox;

    .line 614
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->isUiTextColor:Z

    invoke-virtual {v3, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 615
    new-instance v5, Lcom/foobnix/pdf/info/view/Dialogs$14;

    invoke-direct {v5, p1}, Lcom/foobnix/pdf/info/view/Dialogs$14;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v3, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 626
    sget v5, Lcom/foobnix/pdf/info/R$id;->colorsLine1:I

    invoke-virtual {v2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout;

    .line 627
    invoke-virtual {v5}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 629
    sget-object v6, Lcom/foobnix/model/AppState;->STYLE_COLORS:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/16 v8, 0x1e

    if-eqz v7, :cond_0

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 630
    sget v9, Lcom/foobnix/pdf/info/R$layout;->item_color:I

    move-object v10, v2

    check-cast v10, Landroid/view/ViewGroup;

    invoke-virtual {v1, v9, v10, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v9

    .line 631
    invoke-virtual {v9, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 632
    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    .line 633
    sget v10, Lcom/foobnix/pdf/info/R$id;->itColor:I

    invoke-virtual {v9, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    .line 634
    invoke-virtual {v10, v7}, Landroid/view/View;->setBackgroundColor(I)V

    .line 636
    new-instance v10, Landroid/view/ViewGroup$LayoutParams;

    invoke-static {v8}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v11

    invoke-static {v8}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v8

    invoke-direct {v10, v11, v8}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 638
    new-instance v8, Lcom/foobnix/pdf/info/view/Dialogs$15;

    invoke-direct {v8, v3, v7, p1}, Lcom/foobnix/pdf/info/view/Dialogs$15;-><init>(Landroid/widget/CheckBox;ILjava/lang/Runnable;)V

    invoke-virtual {v9, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    .line 652
    :cond_0
    sget v6, Lcom/foobnix/pdf/info/R$layout;->item_color:I

    move-object v7, v2

    check-cast v7, Landroid/view/ViewGroup;

    invoke-virtual {v1, v6, v7, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 653
    invoke-virtual {v1, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 654
    sget v4, Lcom/foobnix/pdf/info/R$id;->itColor:I

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    .line 655
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    sget v7, Lcom/foobnix/pdf/info/R$color;->tint_gray:I

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 656
    sget v6, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_371_plus:I

    invoke-virtual {v4, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 657
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v6

    iget v6, v6, Lcom/foobnix/model/AppState;->uiTextColorUser:I

    invoke-virtual {v4, v6}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 658
    new-instance v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-static {v8}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v7

    invoke-static {v8}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v8

    invoke-direct {v6, v7, v8}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 660
    new-instance v5, Lcom/foobnix/pdf/info/view/Dialogs$16;

    invoke-direct {v5, p0, v3, v4, p1}, Lcom/foobnix/pdf/info/view/Dialogs$16;-><init>(Landroid/app/Activity;Landroid/widget/CheckBox;Landroid/widget/ImageView;Ljava/lang/Runnable;)V

    invoke-virtual {v1, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 683
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 685
    sget p0, Lcom/foobnix/pdf/info/R$string;->close:I

    new-instance p1, Lcom/foobnix/pdf/info/view/Dialogs$17;

    invoke-direct {p1}, Lcom/foobnix/pdf/info/view/Dialogs$17;-><init>()V

    invoke-virtual {v0, p0, p1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 692
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p0

    .line 693
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Landroid/view/Window;->clearFlags(I)V

    return-void
.end method

.method public static showSyncLOGDialog(Landroid/app/Activity;)V
    .locals 6

    .line 503
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 505
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 507
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda0;

    invoke-direct {v4, v1, p0, v0}, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda0;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/Activity;Landroid/widget/TextView;)V

    const-string v5, "@T showSyncLOGDialog"

    invoke-direct {v3, v4, v5}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 516
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 519
    sget-object v3, Lcom/foobnix/drive/GFile;->debugOut:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41400000    # 12.0f

    .line 521
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 522
    sget-object v3, Lcom/foobnix/drive/GFile;->debugOut:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v3, 0x3e8

    .line 523
    invoke-static {v3}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 524
    invoke-static {v3}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 526
    sget v3, Lcom/foobnix/pdf/info/R$string;->clear_log:I

    invoke-virtual {p0, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/foobnix/android/utils/UI;->uText(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v4, 0x41800000    # 16.0f

    .line 527
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 528
    new-instance v4, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda8;

    invoke-direct {v4}, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda8;-><init>()V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 530
    new-instance v4, Lcom/foobnix/pdf/info/view/Dialogs$8;

    invoke-direct {v4, v1}, Lcom/foobnix/pdf/info/view/Dialogs$8;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;)V

    const/4 v1, 0x2

    new-array v1, v1, [Landroid/view/View;

    const/4 v5, 0x0

    aput-object v3, v1, v5

    aput-object v0, v1, v2

    invoke-static {p0, v4, v1}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showViewDialog(Landroid/app/Activity;Ljava/lang/Runnable;[Landroid/view/View;)Landroid/app/AlertDialog;

    return-void
.end method

.method public static showTagsDialog(Landroid/app/Activity;Ljava/io/File;ZLjava/lang/Runnable;)V
    .locals 14

    move-object/from16 v9, p3

    .line 1117
    new-instance v10, Landroid/app/AlertDialog$Builder;

    invoke-direct {v10, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1119
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v2, Lcom/foobnix/pdf/info/R$layout;->dialog_tags:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v11

    .line 1121
    sget v0, Lcom/foobnix/pdf/info/R$id;->listView1:I

    invoke-virtual {v11, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Landroid/widget/ListView;

    .line 1122
    sget v0, Lcom/foobnix/pdf/info/R$id;->addTag:I

    invoke-virtual {v11, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Landroid/widget/TextView;

    .line 1123
    sget v0, Lcom/foobnix/pdf/info/R$string;->create_tag:I

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Lcom/foobnix/android/utils/TxtUtils;->underline(Landroid/widget/TextView;Ljava/lang/String;)Landroid/widget/TextView;

    .line 1125
    invoke-static {}, Lcom/foobnix/model/Tags2;->getAllTags()Ljava/util/List;

    move-result-object v3

    .line 1126
    invoke-static {p1}, Lcom/foobnix/model/Tags2;->getAllTagsByFile(Ljava/io/File;)Ljava/util/List;

    move-result-object v6

    .line 1128
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 1130
    new-instance v0, Lcom/foobnix/pdf/info/view/Dialogs$43;

    sget v2, Lcom/foobnix/pdf/info/R$layout;->tag_item:I

    move-object v7, p0

    move-object v8, v3

    move-object v1, p0

    move-object v4, p1

    invoke-direct/range {v0 .. v8}, Lcom/foobnix/pdf/info/view/Dialogs$43;-><init>(Landroid/content/Context;ILjava/util/List;Ljava/io/File;Ljava/util/Set;Ljava/util/List;Landroid/app/Activity;Ljava/util/List;)V

    .line 1181
    new-instance v2, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, v3, v0}, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda7;-><init>(Landroid/app/Activity;Ljava/util/List;Lcom/foobnix/android/utils/BaseItemLayoutAdapter;)V

    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1192
    invoke-virtual {v12, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 1194
    invoke-virtual {v10, v11}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 1196
    sget v0, Lcom/foobnix/pdf/info/R$string;->close:I

    new-instance v2, Lcom/foobnix/pdf/info/view/Dialogs$45;

    invoke-direct {v2}, Lcom/foobnix/pdf/info/view/Dialogs$45;-><init>()V

    invoke-virtual {v10, v0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    if-eqz p1, :cond_0

    .line 1206
    sget v0, Lcom/foobnix/pdf/info/R$string;->apply:I

    new-instance v2, Lcom/foobnix/pdf/info/view/Dialogs$46;

    invoke-direct {v2, v5, v3, p1, v9}, Lcom/foobnix/pdf/info/view/Dialogs$46;-><init>(Ljava/util/Set;Ljava/util/List;Ljava/io/File;Ljava/lang/Runnable;)V

    invoke-virtual {v10, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    :cond_0
    if-eqz p2, :cond_1

    .line 1226
    sget v0, Lcom/foobnix/pdf/info/R$string;->read_a_book:I

    new-instance v2, Lcom/foobnix/pdf/info/view/Dialogs$47;

    invoke-direct {v2, v5, v3, p1, p0}, Lcom/foobnix/pdf/info/view/Dialogs$47;-><init>(Ljava/util/Set;Ljava/util/List;Ljava/io/File;Landroid/app/Activity;)V

    invoke-virtual {v10, v0, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1242
    :cond_1
    invoke-virtual {v10}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 1243
    new-instance v2, Lcom/foobnix/pdf/info/view/Dialogs$48;

    invoke-direct {v2, v9, p0}, Lcom/foobnix/pdf/info/view/Dialogs$48;-><init>(Ljava/lang/Runnable;Landroid/app/Activity;)V

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 1256
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public static showTextDialog(Landroid/content/Context;Ljava/lang/String;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    .line 1283
    :cond_0
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1284
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    .line 1285
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 1286
    sget p1, Lcom/foobnix/android/utils/Dips;->DP_8:I

    sget v1, Lcom/foobnix/android/utils/Dips;->DP_8:I

    sget v2, Lcom/foobnix/android/utils/Dips;->DP_8:I

    sget v3, Lcom/foobnix/android/utils/Dips;->DP_8:I

    invoke-virtual {v0, p1, v1, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1288
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1289
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 1291
    sget p0, Lcom/foobnix/pdf/info/R$string;->close:I

    new-instance v0, Lcom/foobnix/pdf/info/view/Dialogs$49;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/view/Dialogs$49;-><init>()V

    invoke-virtual {p1, p0, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1297
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public static testWebView(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 2

    .line 540
    sget-object v0, Lcom/foobnix/pdf/info/WebViewHepler;->webView:Landroid/webkit/WebView;

    if-nez v0, :cond_0

    .line 541
    invoke-static {p0}, Lcom/foobnix/pdf/info/WebViewHepler;->init(Landroid/content/Context;)V

    .line 544
    :cond_0
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 546
    new-instance v1, Lcom/foobnix/pdf/info/view/Dialogs$9;

    invoke-direct {v1, v0}, Lcom/foobnix/pdf/info/view/Dialogs$9;-><init>(Landroid/widget/ImageView;)V

    invoke-static {p1, v1}, Lcom/foobnix/pdf/info/WebViewHepler;->getBitmap(Ljava/lang/String;Lcom/foobnix/android/utils/ResultResponse;)V

    .line 555
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 556
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 558
    sget p0, Lcom/foobnix/pdf/info/R$string;->close:I

    new-instance v0, Lcom/foobnix/pdf/info/view/Dialogs$10;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/view/Dialogs$10;-><init>()V

    invoke-virtual {p1, p0, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 565
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
