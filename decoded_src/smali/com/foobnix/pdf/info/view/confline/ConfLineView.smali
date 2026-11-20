.class public Lcom/foobnix/pdf/info/view/confline/ConfLineView;
.super Landroid/widget/FrameLayout;
.source "ConfLineView.java"


# instance fields
.field actions:[Lcom/foobnix/pdf/info/view/confline/ConfAction;

.field init:Lcom/foobnix/pdf/info/view/confline/ReadInit;

.field textView:Landroid/widget/TextView;

.field valueView:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$YyuwiHJ-mhjtvY3LtYAH0pUkwXQ(Lcom/foobnix/pdf/info/view/confline/ConfLineView;Lcom/foobnix/pdf/info/view/confline/ConfResponse;Lcom/foobnix/pdf/info/view/confline/ConfAction;Landroid/view/MenuItem;)Z
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/foobnix/pdf/info/view/confline/ConfLineView;->lambda$init$1(Lcom/foobnix/pdf/info/view/confline/ConfResponse;Lcom/foobnix/pdf/info/view/confline/ConfAction;Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 26
    invoke-direct {p0, p1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    .line 30
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 32
    sget-object v0, Lcom/foobnix/pdf/info/R$styleable;->CustomSeek:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 33
    sget v0, Lcom/foobnix/pdf/info/R$styleable;->CustomSeek_text:I

    invoke-virtual {p2, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 34
    sget v1, Lcom/foobnix/pdf/info/R$styleable;->CustomSeek_value:I

    invoke-virtual {p2, v1}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 35
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 37
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget p2, Lcom/foobnix/pdf/info/R$layout;->line_configuration:I

    const/4 v2, 0x0

    .line 38
    invoke-virtual {p1, p2, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 40
    sget p2, Lcom/foobnix/pdf/info/R$id;->text:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/confline/ConfLineView;->textView:Landroid/widget/TextView;

    .line 41
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 43
    sget p2, Lcom/foobnix/pdf/info/R$id;->value:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/confline/ConfLineView;->valueView:Landroid/widget/TextView;

    .line 45
    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 46
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/confline/ConfLineView;->valueView:Landroid/widget/TextView;

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 49
    :cond_0
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/view/confline/ConfLineView;->addView(Landroid/view/View;)V

    return-void
.end method

.method private synthetic lambda$init$1(Lcom/foobnix/pdf/info/view/confline/ConfResponse;Lcom/foobnix/pdf/info/view/confline/ConfAction;Landroid/view/MenuItem;)Z
    .locals 0

    .line 85
    iget p3, p2, Lcom/foobnix/pdf/info/view/confline/ConfAction;->actionInt:I

    invoke-interface {p1, p3}, Lcom/foobnix/pdf/info/view/confline/ConfResponse;->onResult(I)V

    .line 86
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/confline/ConfLineView;->valueView:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Lcom/foobnix/pdf/info/view/confline/ConfAction;->setTextTo(Landroid/widget/TextView;)V

    .line 87
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/confline/ConfLineView;->valueView:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    const/4 p1, 0x1

    return p1
.end method

.method static synthetic lambda$init$2(Lcom/foobnix/pdf/info/view/MyPopupMenu;Landroid/view/View;)V
    .locals 0

    .line 92
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->show()V

    return-void
.end method

.method static synthetic lambda$update$0(ILcom/foobnix/pdf/info/view/confline/ConfAction;)Z
    .locals 0

    .line 57
    iget p1, p1, Lcom/foobnix/pdf/info/view/confline/ConfAction;->actionInt:I

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public varargs init(Lcom/foobnix/pdf/info/view/confline/ReadInit;Lcom/foobnix/pdf/info/view/confline/ConfResponse;[Lcom/foobnix/pdf/info/view/confline/ConfAction;)V
    .locals 5

    const/4 v0, 0x1

    .line 71
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "CONF-init"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-eqz p3, :cond_2

    .line 72
    array-length v0, p3

    if-nez v0, :cond_0

    goto :goto_1

    .line 74
    :cond_0
    invoke-interface {p1}, Lcom/foobnix/pdf/info/view/confline/ReadInit;->readValue()I

    .line 75
    iput-object p3, p0, Lcom/foobnix/pdf/info/view/confline/ConfLineView;->actions:[Lcom/foobnix/pdf/info/view/confline/ConfAction;

    .line 76
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/confline/ConfLineView;->init:Lcom/foobnix/pdf/info/view/confline/ReadInit;

    .line 79
    new-instance p1, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/view/confline/ConfLineView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/confline/ConfLineView;->valueView:Landroid/widget/TextView;

    invoke-direct {p1, v0, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 80
    array-length v0, p3

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p3, v1

    .line 81
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v3

    iget v4, v2, Lcom/foobnix/pdf/info/view/confline/ConfAction;->nameResId:I

    .line 82
    invoke-virtual {v3, v4}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v3

    iget-object v4, v2, Lcom/foobnix/pdf/info/view/confline/ConfAction;->name:Ljava/lang/String;

    .line 83
    invoke-virtual {v3, v4}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v3

    new-instance v4, Lcom/foobnix/pdf/info/view/confline/ConfLineView$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0, p2, v2}, Lcom/foobnix/pdf/info/view/confline/ConfLineView$$ExternalSyntheticLambda1;-><init>(Lcom/foobnix/pdf/info/view/confline/ConfLineView;Lcom/foobnix/pdf/info/view/confline/ConfResponse;Lcom/foobnix/pdf/info/view/confline/ConfAction;)V

    .line 84
    invoke-virtual {v3, v4}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 91
    :cond_1
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/view/confline/ConfLineView;->update()V

    .line 92
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/confline/ConfLineView;->valueView:Landroid/widget/TextView;

    new-instance p3, Lcom/foobnix/pdf/info/view/confline/ConfLineView$$ExternalSyntheticLambda2;

    invoke-direct {p3, p1}, Lcom/foobnix/pdf/info/view/confline/ConfLineView$$ExternalSyntheticLambda2;-><init>(Lcom/foobnix/pdf/info/view/MyPopupMenu;)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_2
    :goto_1
    return-void
.end method

.method public update()V
    .locals 3

    .line 55
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/confline/ConfLineView;->init:Lcom/foobnix/pdf/info/view/confline/ReadInit;

    invoke-interface {v0}, Lcom/foobnix/pdf/info/view/confline/ReadInit;->readValue()I

    move-result v0

    .line 56
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/confline/ConfLineView;->actions:[Lcom/foobnix/pdf/info/view/confline/ConfAction;

    invoke-static {v1}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/foobnix/pdf/info/view/confline/ConfLineView$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lcom/foobnix/pdf/info/view/confline/ConfLineView$$ExternalSyntheticLambda0;-><init>(I)V

    .line 57
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 58
    invoke-interface {v0}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/confline/ConfLineView;->actions:[Lcom/foobnix/pdf/info/view/confline/ConfAction;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    .line 59
    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/foobnix/pdf/info/view/confline/ConfAction;

    .line 62
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/confline/ConfLineView;->valueView:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/confline/ConfAction;->setTextTo(Landroid/widget/TextView;)V

    .line 63
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/confline/ConfLineView;->valueView:Landroid/widget/TextView;

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    return-void
.end method
