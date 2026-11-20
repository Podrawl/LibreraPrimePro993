.class public Lcom/foobnix/pdf/info/view/CustomSeek;
.super Landroid/widget/FrameLayout;
.source "CustomSeek.java"


# instance fields
.field current:I

.field distance:I

.field integerResponse:Lcom/foobnix/android/utils/IntegerResponse;

.field isFloatResult:Z

.field max:I

.field min:I

.field private minus:Landroid/view/View;

.field private plus:Landroid/view/View;

.field private seek:Landroid/widget/SeekBar;

.field private step:I

.field private sufix:Ljava/lang/String;

.field private textCurerntValue:Landroid/widget/TextView;

.field private titleText:Landroid/widget/TextView;

.field valueResponse:I


# direct methods
.method static bridge synthetic -$$Nest$fgetseek(Lcom/foobnix/pdf/info/view/CustomSeek;)Landroid/widget/SeekBar;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->seek:Landroid/widget/SeekBar;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetstep(Lcom/foobnix/pdf/info/view/CustomSeek;)I
    .locals 0

    iget p0, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->step:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgettextCurerntValue(Lcom/foobnix/pdf/info/view/CustomSeek;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->textCurerntValue:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettitleText(Lcom/foobnix/pdf/info/view/CustomSeek;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->titleText:Landroid/widget/TextView;

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    .line 25
    iput p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->step:I

    const/4 p1, 0x0

    .line 169
    iput p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->distance:I

    .line 170
    iput p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->min:I

    .line 171
    iput p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->max:I

    .line 172
    iput p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->current:I

    .line 273
    iput-boolean p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->isFloatResult:Z

    .line 29
    const-string p1, ""

    invoke-virtual {p0, p1, p1}, Lcom/foobnix/pdf/info/view/CustomSeek;->initWith(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 132
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x1

    .line 25
    iput v0, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->step:I

    const/4 v0, 0x0

    .line 169
    iput v0, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->distance:I

    .line 170
    iput v0, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->min:I

    .line 171
    iput v0, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->max:I

    .line 172
    iput v0, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->current:I

    .line 273
    iput-boolean v0, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->isFloatResult:Z

    .line 134
    sget-object v0, Lcom/foobnix/pdf/info/R$styleable;->CustomSeek:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 136
    sget p2, Lcom/foobnix/pdf/info/R$styleable;->CustomSeek_text:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 138
    sget v0, Lcom/foobnix/pdf/info/R$styleable;->CustomSeek_textColor:I

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 140
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 142
    invoke-virtual {p0, p2, v0}, Lcom/foobnix/pdf/info/view/CustomSeek;->initWith(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static fixSeekBak(Landroid/widget/SeekBar;)V
    .locals 1

    .line 90
    :try_start_0
    new-instance v0, Lcom/foobnix/pdf/info/view/CustomSeek$4;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/view/CustomSeek$4;-><init>()V

    invoke-virtual {p0, v0}, Landroid/widget/SeekBar;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const/4 v0, 0x0

    .line 126
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public addMyPopupMenu(Lcom/foobnix/pdf/info/view/MyPopupMenu;)V
    .locals 3

    .line 261
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->titleText:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/view/CustomSeek;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$style;->textLink:I

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextAppearance(Landroid/content/Context;I)V

    .line 263
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->titleText:Landroid/widget/TextView;

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 264
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->titleText:Landroid/widget/TextView;

    new-instance v1, Lcom/foobnix/pdf/info/view/CustomSeek$6;

    invoke-direct {v1, p0, p1}, Lcom/foobnix/pdf/info/view/CustomSeek$6;-><init>(Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/MyPopupMenu;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public getCurrentValue()I
    .locals 1

    .line 244
    iget v0, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->valueResponse:I

    return v0
.end method

.method public getTitleText()Landroid/widget/TextView;
    .locals 1

    .line 155
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->titleText:Landroid/widget/TextView;

    return-object v0
.end method

.method public init(III)V
    .locals 1

    .line 190
    const-string v0, ""

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(IIILjava/lang/String;)V

    return-void
.end method

.method public init(IIILjava/lang/String;)V
    .locals 2

    .line 194
    iput-object p4, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->sufix:Ljava/lang/String;

    .line 195
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->seek:Landroid/widget/SeekBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 196
    iput p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->min:I

    .line 197
    iput p2, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->max:I

    .line 198
    iput p3, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->current:I

    .line 199
    iput p3, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->valueResponse:I

    sub-int/2addr p2, p1

    .line 200
    iput p2, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->distance:I

    .line 201
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->seek:Landroid/widget/SeekBar;

    invoke-static {p2, p3}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/SeekBar;->setMax(I)V

    .line 202
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->seek:Landroid/widget/SeekBar;

    sub-int/2addr p3, p1

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 203
    iget-boolean p2, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->isFloatResult:Z

    const-string p3, ""

    if-eqz p2, :cond_0

    .line 204
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->textCurerntValue:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p3, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->valueResponse:I

    int-to-float p3, p3

    const/high16 v1, 0x41200000    # 10.0f

    div-float/2addr p3, v1

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 206
    :cond_0
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->textCurerntValue:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p3, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->valueResponse:I

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 209
    :goto_0
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->seek:Landroid/widget/SeekBar;

    new-instance p3, Lcom/foobnix/pdf/info/view/CustomSeek$5;

    invoke-direct {p3, p0, p1, p4}, Lcom/foobnix/pdf/info/view/CustomSeek$5;-><init>(Lcom/foobnix/pdf/info/view/CustomSeek;ILjava/lang/String;)V

    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return-void
.end method

.method public initWith(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 34
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/view/CustomSeek;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$layout;->custom_seek:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 35
    sget v1, Lcom/foobnix/pdf/info/R$id;->name:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->titleText:Landroid/widget/TextView;

    .line 36
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 37
    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 38
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->titleText:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 41
    :cond_0
    sget p1, Lcom/foobnix/pdf/info/R$id;->value:I

    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->textCurerntValue:Landroid/widget/TextView;

    .line 43
    invoke-static {p2}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 44
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->titleText:Landroid/widget/TextView;

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 45
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->textCurerntValue:Landroid/widget/TextView;

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 47
    :cond_1
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->titleText:Landroid/widget/TextView;

    new-instance p2, Lcom/foobnix/pdf/info/view/CustomSeek$1;

    invoke-direct {p2, p0}, Lcom/foobnix/pdf/info/view/CustomSeek$1;-><init>(Lcom/foobnix/pdf/info/view/CustomSeek;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 54
    sget p1, Lcom/foobnix/pdf/info/R$id;->seek:I

    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/SeekBar;

    iput-object p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->seek:Landroid/widget/SeekBar;

    .line 56
    sget p1, Lcom/foobnix/pdf/info/R$id;->plus:I

    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->plus:Landroid/view/View;

    .line 57
    sget p1, Lcom/foobnix/pdf/info/R$id;->minus:I

    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->minus:Landroid/view/View;

    .line 59
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->plus:Landroid/view/View;

    new-instance p2, Lcom/foobnix/pdf/info/view/CustomSeek$2;

    invoke-direct {p2, p0}, Lcom/foobnix/pdf/info/view/CustomSeek$2;-><init>(Lcom/foobnix/pdf/info/view/CustomSeek;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 72
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->minus:Landroid/view/View;

    new-instance p2, Lcom/foobnix/pdf/info/view/CustomSeek$3;

    invoke-direct {p2, p0}, Lcom/foobnix/pdf/info/view/CustomSeek$3;-><init>(Lcom/foobnix/pdf/info/view/CustomSeek;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 83
    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/view/CustomSeek;->addView(Landroid/view/View;)V

    .line 84
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->seek:Landroid/widget/SeekBar;

    invoke-static {p1}, Lcom/foobnix/pdf/info/view/CustomSeek;->fixSeekBak(Landroid/widget/SeekBar;)V

    return-void
.end method

.method public isChanged()Z
    .locals 3

    .line 166
    iget v0, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->current:I

    iget v1, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->min:I

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->seek:Landroid/widget/SeekBar;

    invoke-virtual {v2}, Landroid/widget/SeekBar;->getProgress()I

    move-result v2

    add-int/2addr v1, v2

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public reset(I)V
    .locals 3

    .line 176
    iget v0, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->min:I

    iget v1, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->max:I

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->sufix:Ljava/lang/String;

    invoke-virtual {p0, v0, v1, p1, v2}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(IIILjava/lang/String;)V

    return-void
.end method

.method public sendProgressChanged()V
    .locals 2

    .line 180
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->integerResponse:Lcom/foobnix/android/utils/IntegerResponse;

    iget v1, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->valueResponse:I

    invoke-interface {v0, v1}, Lcom/foobnix/android/utils/IntegerResponse;->onResultRecive(I)Z

    return-void
.end method

.method public setEnabled(Z)V
    .locals 1

    .line 160
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->seek:Landroid/widget/SeekBar;

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setEnabled(Z)V

    .line 161
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->plus:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setEnabled(Z)V

    .line 162
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->minus:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method public setFloatResult(Z)V
    .locals 0

    .line 276
    iput-boolean p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->isFloatResult:Z

    return-void
.end method

.method public setMax(I)V
    .locals 1

    .line 184
    iput p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->max:I

    .line 185
    iget v0, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->min:I

    sub-int/2addr p1, v0

    iput p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->distance:I

    .line 186
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->seek:Landroid/widget/SeekBar;

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setMax(I)V

    return-void
.end method

.method public setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V
    .locals 0

    .line 257
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->integerResponse:Lcom/foobnix/android/utils/IntegerResponse;

    return-void
.end method

.method public setStep(I)V
    .locals 0

    .line 147
    iput p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->step:I

    return-void
.end method

.method public setTitleTextWidth(I)V
    .locals 1

    .line 151
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->titleText:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    return-void
.end method

.method public setValueText(Ljava/lang/String;)V
    .locals 2

    .line 253
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->textCurerntValue:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/CustomSeek;->sufix:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
