.class public Lcom/foobnix/pdf/info/DialogSpeedRead;
.super Ljava/lang/Object;
.source "DialogSpeedRead.java"


# static fields
.field private static volatile currentWord:I

.field static punctuations:[Ljava/lang/String;

.field static volatile words:[Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$sfgetcurrentWord()I
    .locals 1

    sget v0, Lcom/foobnix/pdf/info/DialogSpeedRead;->currentWord:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputcurrentWord(I)V
    .locals 0

    sput p0, Lcom/foobnix/pdf/info/DialogSpeedRead;->currentWord:I

    return-void
.end method

.method static bridge synthetic -$$Nest$smreset()V
    .locals 0

    invoke-static {}, Lcom/foobnix/pdf/info/DialogSpeedRead;->reset()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 4

    const/4 v0, 0x1

    .line 36
    new-array v1, v0, [Ljava/lang/String;

    const-string v2, ""

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sput-object v1, Lcom/foobnix/pdf/info/DialogSpeedRead;->words:[Ljava/lang/String;

    const/4 v1, 0x5

    .line 37
    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "."

    aput-object v2, v1, v3

    const-string v2, ";"

    aput-object v2, v1, v0

    const/4 v0, 0x2

    const-string v2, ":"

    aput-object v2, v1, v0

    const/4 v0, 0x3

    const-string v2, "?"

    aput-object v2, v1, v0

    const/4 v0, 0x4

    const-string v2, "!"

    aput-object v2, v1, v0

    sput-object v1, Lcom/foobnix/pdf/info/DialogSpeedRead;->punctuations:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static reset()V
    .locals 3

    const/4 v0, 0x0

    .line 340
    sput v0, Lcom/foobnix/pdf/info/DialogSpeedRead;->currentWord:I

    const/4 v1, 0x1

    .line 341
    new-array v1, v1, [Ljava/lang/String;

    const-string v2, ""

    aput-object v2, v1, v0

    sput-object v1, Lcom/foobnix/pdf/info/DialogSpeedRead;->words:[Ljava/lang/String;

    .line 342
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "currentWord reset"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public static show(Landroid/content/Context;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 14

    .line 40
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 42
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$layout;->dialog_speed_reading:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 44
    sget v2, Lcom/foobnix/pdf/info/R$id;->textWord:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 45
    sget v3, Lcom/foobnix/pdf/info/R$id;->onReset:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 47
    sget v5, Lcom/foobnix/pdf/info/R$id;->onNext:I

    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/ImageView;

    .line 48
    sget v6, Lcom/foobnix/pdf/info/R$id;->onPrev:I

    invoke-virtual {v1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ImageView;

    .line 50
    invoke-virtual {v5, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 51
    invoke-virtual {v6, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 53
    sget v7, Lcom/foobnix/pdf/info/TintUtil;->color:I

    const/16 v8, 0x64

    invoke-static {v5, v7, v8}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;II)Landroid/widget/ImageView;

    .line 54
    sget v7, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {v6, v7, v8}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;II)Landroid/widget/ImageView;

    .line 56
    sget v7, Lcom/foobnix/pdf/info/R$id;->fastReadSpeed:I

    invoke-virtual {v1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lcom/foobnix/pdf/info/view/CustomSeek;

    .line 57
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v9

    iget v9, v9, Lcom/foobnix/model/AppState;->fastReadSpeed:I

    const/16 v10, 0xa

    const/16 v11, 0x384

    invoke-virtual {v7, v10, v11, v9}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    .line 58
    invoke-virtual {v7, v10}, Lcom/foobnix/pdf/info/view/CustomSeek;->setStep(I)V

    .line 59
    new-instance v9, Lcom/foobnix/pdf/info/DialogSpeedRead$1;

    invoke-direct {v9}, Lcom/foobnix/pdf/info/DialogSpeedRead$1;-><init>()V

    invoke-virtual {v7, v9}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 68
    sget v9, Lcom/foobnix/pdf/info/R$id;->fastManyWords:I

    invoke-virtual {v1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Lcom/foobnix/pdf/info/view/CustomSeek;

    .line 69
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v11

    iget v11, v11, Lcom/foobnix/model/AppState;->fastManyWords:I

    const/16 v12, 0x1e

    invoke-virtual {v9, v4, v12, v11}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    .line 70
    new-instance v11, Lcom/foobnix/pdf/info/DialogSpeedRead$2;

    invoke-direct {v11}, Lcom/foobnix/pdf/info/DialogSpeedRead$2;-><init>()V

    invoke-virtual {v9, v11}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 79
    sget v9, Lcom/foobnix/pdf/info/R$id;->fastReadFontSize:I

    invoke-virtual {v1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Lcom/foobnix/pdf/info/view/CustomSeek;

    .line 80
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v11

    iget v11, v11, Lcom/foobnix/model/AppState;->fastReadFontSize:I

    invoke-virtual {v9, v10, v8, v11}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    .line 81
    new-instance v11, Lcom/foobnix/pdf/info/DialogSpeedRead$3;

    invoke-direct {v11, v2}, Lcom/foobnix/pdf/info/DialogSpeedRead$3;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {v9, v11}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 90
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v9

    iget v9, v9, Lcom/foobnix/model/AppState;->fastReadFontSize:I

    int-to-float v9, v9

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 91
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v9

    iget-object v9, v9, Lcom/foobnix/pdf/info/model/BookCSS;->normalFont:Ljava/lang/String;

    invoke-static {v9}, Lcom/foobnix/pdf/info/model/BookCSS;->getTypeFaceForFont(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 92
    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 94
    new-instance v9, Lcom/foobnix/pdf/info/DialogSpeedRead$4;

    invoke-direct {v9, v2, p0}, Lcom/foobnix/pdf/info/DialogSpeedRead$4;-><init>(Landroid/widget/TextView;Landroid/content/Context;)V

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 118
    new-instance p0, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-virtual {v7}, Lcom/foobnix/pdf/info/view/CustomSeek;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {p0, v9, v7}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    const/16 v9, 0xc

    .line 119
    new-array v9, v9, [Ljava/lang/Integer;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v9, v4

    const/16 v8, 0x96

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v11, 0x1

    aput-object v8, v9, v11

    const/16 v8, 0xc8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v11, 0x2

    aput-object v8, v9, v11

    const/16 v8, 0xfa

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v11, 0x3

    aput-object v8, v9, v11

    const/16 v8, 0x12c

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v11, 0x4

    aput-object v8, v9, v11

    const/16 v8, 0x15e

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v12, 0x5

    aput-object v8, v9, v12

    const/16 v8, 0x190

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v12, 0x6

    aput-object v8, v9, v12

    const/16 v8, 0x1c2

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v12, 0x7

    aput-object v8, v9, v12

    const/16 v8, 0x1f4

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/16 v12, 0x8

    aput-object v8, v9, v12

    const/16 v8, 0x226

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/16 v12, 0x9

    aput-object v8, v9, v12

    const/16 v8, 0x258

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v9, v10

    const/16 v8, 0x2bc

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/16 v10, 0xb

    aput-object v8, v9, v10

    invoke-static {v9}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    .line 120
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_0

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    .line 121
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v10

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    filled-new-array {v12}, [Ljava/lang/Object;

    move-result-object v12

    const-string v13, "%s wpm"

    invoke-static {v13, v12}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v10

    new-instance v12, Lcom/foobnix/pdf/info/DialogSpeedRead$5;

    invoke-direct {v12, v7, v9}, Lcom/foobnix/pdf/info/DialogSpeedRead$5;-><init>(Lcom/foobnix/pdf/info/view/CustomSeek;I)V

    invoke-virtual {v10, v12}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    goto :goto_0

    .line 132
    :cond_0
    invoke-virtual {v7, p0}, Lcom/foobnix/pdf/info/view/CustomSeek;->addMyPopupMenu(Lcom/foobnix/pdf/info/view/MyPopupMenu;)V

    .line 133
    invoke-virtual {v7}, Lcom/foobnix/pdf/info/view/CustomSeek;->getTitleText()Landroid/widget/TextView;

    move-result-object p0

    invoke-static {p0}, Lcom/foobnix/android/utils/TxtUtils;->setLinkTextColor(Landroid/widget/TextView;)V

    .line 135
    sput v4, Lcom/foobnix/pdf/info/DialogSpeedRead;->currentWord:I

    .line 137
    new-instance p0, Lcom/foobnix/pdf/info/DialogSpeedRead$6;

    invoke-direct {p0, p1, v2}, Lcom/foobnix/pdf/info/DialogSpeedRead$6;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/widget/TextView;)V

    .line 258
    new-instance p1, Lcom/foobnix/pdf/info/DialogSpeedRead$7;

    invoke-direct {p1, v3, p0, v5, v6}, Lcom/foobnix/pdf/info/DialogSpeedRead$7;-><init>(Landroid/widget/TextView;Ljava/lang/Runnable;Landroid/widget/ImageView;Landroid/widget/ImageView;)V

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 277
    new-instance p0, Lcom/foobnix/pdf/info/DialogSpeedRead$8;

    invoke-direct {p0, v2}, Lcom/foobnix/pdf/info/DialogSpeedRead$8;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {v6, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 289
    new-instance p0, Lcom/foobnix/pdf/info/DialogSpeedRead$9;

    invoke-direct {p0, v2}, Lcom/foobnix/pdf/info/DialogSpeedRead$9;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {v5, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 301
    new-instance p0, Lcom/foobnix/pdf/info/DialogSpeedRead$10;

    invoke-direct {p0, v2}, Lcom/foobnix/pdf/info/DialogSpeedRead$10;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {v3, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 311
    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 313
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 315
    sget p0, Lcom/foobnix/pdf/info/R$string;->close:I

    new-instance p1, Lcom/foobnix/pdf/info/DialogSpeedRead$11;

    invoke-direct {p1}, Lcom/foobnix/pdf/info/DialogSpeedRead$11;-><init>()V

    invoke-virtual {v0, p0, p1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 324
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 326
    new-instance p1, Lcom/foobnix/pdf/info/DialogSpeedRead$12;

    invoke-direct {p1}, Lcom/foobnix/pdf/info/DialogSpeedRead$12;-><init>()V

    invoke-virtual {p0, p1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 335
    invoke-static {}, Lcom/foobnix/pdf/info/DialogSpeedRead;->reset()V

    .line 336
    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method
