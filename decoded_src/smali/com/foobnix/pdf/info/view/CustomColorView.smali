.class public Lcom/foobnix/pdf/info/view/CustomColorView;
.super Landroid/widget/FrameLayout;
.source "CustomColorView.java"


# instance fields
.field private defaultValues:Landroid/widget/LinearLayout;

.field dp25:I

.field private initColor:I

.field private onLongClickListener:Landroid/view/View$OnLongClickListener;

.field stringResponse:Lcom/foobnix/StringResponse;

.field private text1:Landroid/widget/TextView;

.field private text2:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$fgetinitColor(Lcom/foobnix/pdf/info/view/CustomColorView;)I
    .locals 0

    iget p0, p0, Lcom/foobnix/pdf/info/view/CustomColorView;->initColor:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetonLongClickListener(Lcom/foobnix/pdf/info/view/CustomColorView;)Landroid/view/View$OnLongClickListener;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/info/view/CustomColorView;->onLongClickListener:Landroid/view/View$OnLongClickListener;

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 36
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 v0, 0x19

    .line 32
    invoke-static {v0}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v0

    iput v0, p0, Lcom/foobnix/pdf/info/view/CustomColorView;->dp25:I

    .line 38
    sget-object v0, Lcom/foobnix/pdf/info/R$styleable;->CustomSeek:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 39
    sget v0, Lcom/foobnix/pdf/info/R$styleable;->CustomSeek_text:I

    invoke-virtual {p2, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 40
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 42
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget p2, Lcom/foobnix/pdf/info/R$layout;->custom_color_view:I

    const/4 v1, 0x0

    invoke-virtual {p1, p2, p0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 44
    sget p2, Lcom/foobnix/pdf/info/R$id;->defaultValues:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/CustomColorView;->defaultValues:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    .line 45
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 47
    sget p2, Lcom/foobnix/pdf/info/R$id;->text1:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/CustomColorView;->text1:Landroid/widget/TextView;

    .line 48
    sget p2, Lcom/foobnix/pdf/info/R$id;->text2:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/CustomColorView;->text2:Landroid/widget/TextView;

    .line 50
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/CustomColorView;->text1:Landroid/widget/TextView;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 52
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/CustomColorView;->text2:Landroid/widget/TextView;

    new-instance v0, Lcom/foobnix/pdf/info/view/CustomColorView$1;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/view/CustomColorView$1;-><init>(Lcom/foobnix/pdf/info/view/CustomColorView;)V

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 70
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/view/CustomColorView;->addView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public getText1()Landroid/widget/TextView;
    .locals 1

    .line 170
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/CustomColorView;->text1:Landroid/widget/TextView;

    return-object v0
.end method

.method public getTextString()Ljava/lang/String;
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/CustomColorView;->text1:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public init(I)V
    .locals 2

    .line 174
    iput p1, p0, Lcom/foobnix/pdf/info/view/CustomColorView;->initColor:I

    .line 175
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/CustomColorView;->text2:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 176
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/CustomColorView;->text2:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->colorToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 179
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/CustomColorView;->text2:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->isColorDark(I)Z

    move-result p1

    if-eqz p1, :cond_0

    const p1, 0x30ffffff

    goto :goto_0

    :cond_0
    const/high16 p1, 0x30000000

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method public setOnColorChanged(Lcom/foobnix/StringResponse;)V
    .locals 0

    .line 187
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/CustomColorView;->stringResponse:Lcom/foobnix/StringResponse;

    return-void
.end method

.method public setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    .locals 0

    .line 166
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/CustomColorView;->onLongClickListener:Landroid/view/View$OnLongClickListener;

    return-void
.end method

.method public withCustomIcon(I)V
    .locals 0

    return-void
.end method

.method public withDefaultColors(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 83
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/CustomColorView;->defaultValues:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 84
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/CustomColorView;->defaultValues:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 86
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    iget v1, p0, Lcom/foobnix/pdf/info/view/CustomColorView;->dp25:I

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 87
    sget v1, Lcom/foobnix/android/utils/Dips;->DP_4:I

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 89
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 90
    new-instance v2, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/view/CustomColorView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 91
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 92
    new-instance v3, Lcom/foobnix/pdf/info/view/CustomColorView$2;

    invoke-direct {v3, p0, v1}, Lcom/foobnix/pdf/info/view/CustomColorView$2;-><init>(Lcom/foobnix/pdf/info/view/CustomColorView;I)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    new-instance v1, Lcom/foobnix/pdf/info/view/CustomColorView$3;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/CustomColorView$3;-><init>(Lcom/foobnix/pdf/info/view/CustomColorView;)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 111
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/CustomColorView;->defaultValues:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 114
    :cond_0
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/view/CustomColorView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {p1, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 115
    sget v1, Lcom/foobnix/pdf/info/R$drawable;->bg_clickable:I

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 116
    sget v1, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_137_cogwheel:I

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 117
    new-instance v1, Lcom/foobnix/pdf/info/view/CustomColorView$4;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/CustomColorView$4;-><init>(Lcom/foobnix/pdf/info/view/CustomColorView;)V

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v1, -0x777778

    .line 126
    invoke-static {p1, v1}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 127
    sget v1, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v2, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v3, Lcom/foobnix/android/utils/Dips;->DP_2:I

    sget v4, Lcom/foobnix/android/utils/Dips;->DP_2:I

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 128
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/CustomColorView;->defaultValues:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public varargs withDefaultColors([I)V
    .locals 5

    .line 132
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/CustomColorView;->defaultValues:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 133
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/CustomColorView;->defaultValues:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 135
    array-length v0, p1

    :goto_0
    if-ge v1, v0, :cond_0

    aget v2, p1, v1

    .line 136
    new-instance v3, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/view/CustomColorView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 137
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 138
    new-instance v4, Lcom/foobnix/pdf/info/view/CustomColorView$5;

    invoke-direct {v4, p0, v2}, Lcom/foobnix/pdf/info/view/CustomColorView$5;-><init>(Lcom/foobnix/pdf/info/view/CustomColorView;I)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 146
    new-instance v2, Lcom/foobnix/pdf/info/view/CustomColorView$6;

    invoke-direct {v2, p0}, Lcom/foobnix/pdf/info/view/CustomColorView$6;-><init>(Lcom/foobnix/pdf/info/view/CustomColorView;)V

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 156
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget v4, p0, Lcom/foobnix/pdf/info/view/CustomColorView;->dp25:I

    invoke-direct {v2, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v4, 0x4

    .line 157
    invoke-static {v4}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 158
    iget-object v4, p0, Lcom/foobnix/pdf/info/view/CustomColorView;->defaultValues:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
