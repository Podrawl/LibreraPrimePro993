.class Lcom/foobnix/pdf/info/view/DragingDialogs$12;
.super Lcom/foobnix/pdf/info/view/DragingPopup;
.source "DragingDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogTextToSpeech(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/String;)V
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

    .line 782
    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/foobnix/pdf/info/view/DragingPopup;-><init>(ILandroid/widget/FrameLayout;II)V

    return-void
.end method

.method static synthetic lambda$getContentView$0(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 982
    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    return-void
.end method

.method static synthetic lambda$getContentView$1(Landroid/view/View;Landroid/view/View;)V
    .locals 0

    .line 983
    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    return-void
.end method


# virtual methods
.method public getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
    .locals 21

    move-object/from16 v1, p0

    .line 785
    iget-object v0, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$12;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v9

    .line 786
    sget v0, Lcom/foobnix/pdf/info/R$layout;->dialog_tts:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v4, p1

    invoke-virtual {v4, v0, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v10

    .line 788
    sget v0, Lcom/foobnix/pdf/info/R$id;->textBGwarning:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const/16 v2, 0x8

    .line 790
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 791
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1c

    if-lt v4, v5, :cond_0

    .line 792
    iget-object v4, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$12;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v4}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v4

    const-string v5, "activity"

    invoke-virtual {v4, v5}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/ActivityManager;

    .line 794
    invoke-virtual {v4}, Landroid/app/ActivityManager;->isBackgroundRestricted()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 796
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 797
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 798
    new-instance v4, Lcom/foobnix/pdf/info/view/DragingDialogs$12$1;

    invoke-direct {v4, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;)V

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 820
    :cond_0
    sget v0, Lcom/foobnix/pdf/info/R$id;->ttsPage:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 822
    sget v4, Lcom/foobnix/pdf/info/R$id;->ttsEngine:I

    invoke-virtual {v10, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Landroid/widget/TextView;

    .line 824
    sget v4, Lcom/foobnix/pdf/info/R$id;->timerTime:I

    invoke-virtual {v10, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    move-object v11, v4

    check-cast v11, Landroid/widget/TextView;

    .line 826
    sget v4, Lcom/foobnix/pdf/info/R$id;->timerStart:I

    invoke-virtual {v10, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    move-object v12, v4

    check-cast v12, Landroid/widget/TextView;

    .line 827
    sget v4, Lcom/foobnix/pdf/info/R$id;->ttsPlayMusicFile:I

    invoke-virtual {v10, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    move-object v13, v4

    check-cast v13, Landroid/widget/TextView;

    .line 828
    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "\u25b6 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v13, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 830
    sget v4, Lcom/foobnix/pdf/info/R$id;->onHelp:I

    invoke-virtual {v10, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$12$2;

    invoke-direct {v5, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$2;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 852
    sget v4, Lcom/foobnix/pdf/info/R$id;->ttsActive:I

    invoke-virtual {v10, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    move-object v14, v4

    check-cast v14, Lcom/foobnix/tts/TTSControlsView;

    .line 853
    invoke-virtual {v14, v3}, Lcom/foobnix/tts/TTSControlsView;->setBackgroundColor(I)V

    .line 854
    iget-object v4, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$12;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v14, v4}, Lcom/foobnix/tts/TTSControlsView;->setDC(Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    .line 857
    sget v4, Lcom/foobnix/pdf/info/R$id;->ttsSkeakToFile:I

    invoke-virtual {v10, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    move-object v15, v4

    check-cast v15, Landroid/widget/TextView;

    .line 859
    sget v4, Lcom/foobnix/pdf/info/R$id;->ttsLang:I

    invoke-virtual {v10, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    move-object v7, v4

    check-cast v7, Landroid/widget/TextView;

    .line 862
    sget v4, Lcom/foobnix/pdf/info/R$id;->ttsPauseDuration:I

    invoke-virtual {v10, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 863
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget v5, v5, Lcom/foobnix/model/AppState;->ttsPauseDuration:I

    const-string v8, ""

    const/16 v3, 0x3e8

    if-le v5, v3, :cond_1

    .line 864
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->ttsPauseDuration:I

    div-int/2addr v2, v3

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " sec"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 866
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget v5, v5, Lcom/foobnix/model/AppState;->ttsPauseDuration:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " ms"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 868
    :goto_0
    invoke-static {v4}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 870
    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$12$3;

    invoke-direct {v2, v1, v4}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$3;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;Landroid/widget/TextView;)V

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v2, 0x1

    .line 906
    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->visibleIf(Z)I

    move-result v4

    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 908
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 909
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget v5, v5, Lcom/foobnix/model/AppState;->ttsTimer:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move/from16 v17, v2

    iget-object v2, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$12;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v3, Lcom/foobnix/pdf/info/R$string;->minutes:I

    invoke-virtual {v2, v3}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 908
    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 910
    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$12$4;

    invoke-direct {v2, v1, v11}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$4;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;Landroid/widget/TextView;)V

    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 931
    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$12$5;

    invoke-direct {v2, v1, v12, v0, v9}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$5;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/app/Activity;)V

    invoke-virtual {v12, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 951
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v2

    iget-wide v2, v2, Lcom/foobnix/sys/TempHolder;->timerFinishTime:J

    const-wide/16 v19, 0x0

    cmp-long v2, v2, v19

    if-nez v2, :cond_2

    goto :goto_1

    .line 953
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$12;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v4, Lcom/foobnix/pdf/info/R$string;->reading_will_be_stopped:I

    invoke-virtual {v3, v4}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v9}, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v3

    .line 954
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v4

    iget-wide v4, v4, Lcom/foobnix/sys/TempHolder;->timerFinishTime:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/text/DateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 951
    :goto_1
    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 955
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v2

    iget-wide v2, v2, Lcom/foobnix/sys/TempHolder;->timerFinishTime:J

    cmp-long v2, v2, v19

    if-nez v2, :cond_3

    sget v2, Lcom/foobnix/pdf/info/R$string;->start:I

    goto :goto_2

    :cond_3
    sget v2, Lcom/foobnix/pdf/info/R$string;->cancel:I

    :goto_2
    invoke-virtual {v12, v2}, Landroid/widget/TextView;->setText(I)V

    .line 956
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v2

    iget-wide v2, v2, Lcom/foobnix/sys/TempHolder;->timerFinishTime:J

    cmp-long v2, v2, v19

    if-lez v2, :cond_4

    move/from16 v2, v17

    goto :goto_3

    :cond_4
    const/4 v2, 0x0

    :goto_3
    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->visibleIf(Z)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    const/16 v2, 0x8

    .line 958
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 959
    invoke-virtual {v12, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 961
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v0

    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$12$6;

    invoke-direct {v2, v1, v6, v7}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$6;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {v0, v2}, Lcom/foobnix/tts/TTSEngine;->getTTS(Landroid/speech/tts/TextToSpeech$OnInitListener;)Landroid/speech/tts/TextToSpeech;

    .line 969
    iget-object v0, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$12;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$12$7;

    invoke-direct {v2, v1, v6, v7}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$7;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;Landroid/widget/TextView;Landroid/widget/TextView;)V

    const/16 v3, 0x3e8

    invoke-virtual {v0, v3, v2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->runTimer(ILjava/lang/Runnable;)V

    .line 977
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/tts/TTSEngine;->getCurrentEngineName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 978
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/tts/TTSEngine;->getCurrentLang()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 979
    invoke-static {v7}, Lcom/foobnix/android/utils/TxtUtils;->bold(Landroid/widget/TextView;)V

    .line 981
    sget v0, Lcom/foobnix/pdf/info/R$id;->ttsSettings:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 982
    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$12$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$$ExternalSyntheticLambda0;-><init>(Landroid/view/View;)V

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 983
    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$12$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$$ExternalSyntheticLambda1;-><init>(Landroid/view/View;)V

    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 985
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$12$8;

    invoke-direct {v2, v1, v9}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$8;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;Landroid/app/Activity;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 996
    sget v0, Lcom/foobnix/pdf/info/R$id;->seekBarSpeed:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/foobnix/pdf/info/view/CustomSeek;

    .line 997
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->ttsSpeed:F

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v0, v2

    float-to-int v0, v0

    const/16 v4, 0x258

    const/4 v5, 0x0

    invoke-virtual {v3, v5, v4, v0}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    const/16 v0, 0xa

    .line 998
    invoke-virtual {v3, v0}, Lcom/foobnix/pdf/info/view/CustomSeek;->setStep(I)V

    .line 999
    new-instance v4, Lcom/foobnix/pdf/info/view/DragingDialogs$12$9;

    invoke-direct {v4, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$9;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;)V

    invoke-virtual {v3, v4}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 1008
    new-instance v4, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-virtual {v3}, Lcom/foobnix/pdf/info/view/CustomSeek;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5, v3}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    const/16 v5, 0xc

    .line 1009
    new-array v5, v5, [Ljava/lang/Float;

    const/high16 v8, 0x3e800000    # 0.25f

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    const/16 v16, 0x0

    aput-object v8, v5, v16

    const/high16 v8, 0x3f000000    # 0.5f

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    aput-object v8, v5, v17

    const/high16 v8, 0x3f400000    # 0.75f

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    const/16 v17, 0x2

    aput-object v8, v5, v17

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    move/from16 v17, v0

    const/4 v0, 0x3

    aput-object v8, v5, v0

    const/high16 v8, 0x3fa00000    # 1.25f

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    const/16 v18, 0x4

    aput-object v8, v5, v18

    const/high16 v8, 0x3fc00000    # 1.5f

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    const/16 v18, 0x5

    aput-object v8, v5, v18

    const/high16 v8, 0x3fe00000    # 1.75f

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    const/16 v18, 0x6

    aput-object v8, v5, v18

    const/high16 v8, 0x40000000    # 2.0f

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    const/16 v18, 0x7

    aput-object v8, v5, v18

    const/high16 v8, 0x40400000    # 3.0f

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    const/16 v18, 0x8

    aput-object v8, v5, v18

    const/high16 v8, 0x40800000    # 4.0f

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    const/16 v18, 0x9

    aput-object v8, v5, v18

    const/high16 v8, 0x40a00000    # 5.0f

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    aput-object v8, v5, v17

    const/high16 v8, 0x40c00000    # 6.0f

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    const/16 v17, 0xb

    aput-object v8, v5, v17

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    .line 1010
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Float;

    invoke-virtual {v8}, Ljava/lang/Float;->floatValue()F

    move-result v8

    move/from16 p1, v2

    .line 1011
    invoke-virtual {v4}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v2

    .line 1012
    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v17

    filled-new-array/range {v17 .. v17}, [Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v17, v5

    const-string v5, "%s x"

    invoke-static {v5, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v0

    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$12$10;

    invoke-direct {v2, v1, v3, v8}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$10;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;Lcom/foobnix/pdf/info/view/CustomSeek;F)V

    .line 1013
    invoke-virtual {v0, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move/from16 v2, p1

    move-object/from16 v5, v17

    const/4 v0, 0x3

    goto :goto_4

    :cond_5
    move/from16 p1, v2

    .line 1022
    invoke-virtual {v3, v4}, Lcom/foobnix/pdf/info/view/CustomSeek;->addMyPopupMenu(Lcom/foobnix/pdf/info/view/MyPopupMenu;)V

    .line 1023
    invoke-virtual {v3}, Lcom/foobnix/pdf/info/view/CustomSeek;->getTitleText()Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->setLinkTextColor(Landroid/widget/TextView;)V

    .line 1025
    sget v0, Lcom/foobnix/pdf/info/R$id;->seekBarPitch:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/foobnix/pdf/info/view/CustomSeek;

    .line 1026
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->ttsPitch:F

    mul-float v0, v0, p1

    float-to-int v0, v0

    const/16 v4, 0xc8

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v4, v0}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    .line 1027
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$11;

    invoke-direct {v0, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$11;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;)V

    invoke-virtual {v2, v0}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 1035
    const-string v0, "audio"

    invoke-virtual {v9, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/media/AudioManager;

    .line 1037
    sget v0, Lcom/foobnix/pdf/info/R$id;->seekVolume:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/foobnix/pdf/info/view/CustomSeek;

    const/4 v0, 0x3

    .line 1039
    invoke-virtual {v5, v0}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v8

    .line 1040
    invoke-virtual {v5, v0}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v0

    move-object/from16 p1, v2

    const/4 v2, 0x0

    .line 1038
    invoke-virtual {v4, v2, v8, v0}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    .line 1041
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$12;

    invoke-direct {v0, v1, v5}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$12;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;Landroid/media/AudioManager;)V

    invoke-virtual {v4, v0}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 1048
    sget v0, Lcom/foobnix/pdf/info/R$id;->ttsSentecesDivs:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/widget/EditText;

    .line 1050
    sget v0, Lcom/foobnix/pdf/info/R$id;->restore_defaults:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v0

    move-object v2, v0

    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;

    move-object/from16 v16, v11

    move-object v11, v2

    move-object/from16 v2, p1

    invoke-direct/range {v0 .. v8}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Landroid/media/AudioManager;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/EditText;)V

    .line 1051
    invoke-virtual {v11, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1084
    sget v0, Lcom/foobnix/pdf/info/R$id;->stopReadingOnCall:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 1085
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->stopReadingOnCall:Z

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 1086
    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$12$14;

    invoke-direct {v2, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$14;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;)V

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1093
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->ttsSentecesDivs:Ljava/lang/String;

    invoke-virtual {v8, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1094
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$15;

    invoke-direct {v0, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$15;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;)V

    invoke-virtual {v8, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 1100
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->ttsReadBySentences:Z

    invoke-virtual {v8, v0}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 1102
    sget v0, Lcom/foobnix/pdf/info/R$id;->ttsReadBySentences:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 1103
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->ttsReadBySentences:Z

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 1104
    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$12$16;

    invoke-direct {v2, v1, v8}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$16;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;Landroid/widget/EditText;)V

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1112
    sget v0, Lcom/foobnix/pdf/info/R$id;->isEnalbeTTSReplacements:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 1113
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isEnalbeTTSReplacements:Z

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 1114
    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$12$17;

    invoke-direct {v2, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$17;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;)V

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1121
    sget v0, Lcom/foobnix/pdf/info/R$id;->replaces:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$12$18;

    invoke-direct {v2, v1, v9}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$18;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;Landroid/app/Activity;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1127
    sget v0, Lcom/foobnix/pdf/info/R$id;->allowOtherMusic:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 1128
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->allowOtherMusic:Z

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 1129
    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$12$19;

    invoke-direct {v2, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$19;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;)V

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1135
    sget v0, Lcom/foobnix/pdf/info/R$id;->showDebug:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$12$20;

    invoke-direct {v2, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$20;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1141
    sget v0, Lcom/foobnix/pdf/info/R$id;->isFastBookmarkByTTS:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 1142
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isFastBookmarkByTTS:Z

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 1143
    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$12$21;

    invoke-direct {v2, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$21;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;)V

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1149
    sget v0, Lcom/foobnix/pdf/info/R$id;->ttsTunnOnLastWord:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 1150
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->ttsTunnOnLastWord:Z

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 1151
    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$12$22;

    invoke-direct {v2, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$22;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;)V

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1159
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$23;

    invoke-direct {v0, v1, v14}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$23;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;Lcom/foobnix/tts/TTSControlsView;)V

    invoke-virtual {v13, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1202
    invoke-static {v13}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 1204
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;

    invoke-direct {v0, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;)V

    invoke-virtual {v15, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1364
    invoke-static {v12}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 1365
    invoke-static/range {v16 .. v16}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 1366
    invoke-static {v15}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    return-object v10
.end method
