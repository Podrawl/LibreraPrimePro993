.class public Lcom/foobnix/pdf/info/widget/ColorsDialog;
.super Ljava/lang/Object;
.source "ColorsDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/foobnix/pdf/info/widget/ColorsDialog$ColorsDialogResult;
    }
.end annotation


# instance fields
.field bg1:Landroid/widget/ImageView;

.field bg2:Landroid/widget/ImageView;

.field bg3:Landroid/widget/ImageView;

.field bg4:Landroid/widget/ImageView;

.field private final bgRGB:Landroid/widget/TextView;

.field colorBgChoose:I

.field colorForegroundChoose:I

.field colorTextChoose:I

.field configBGLayout:Landroid/widget/LinearLayout;

.field configBGLayout2:Landroid/widget/LinearLayout;

.field private final fontRGB:Landroid/widget/TextView;

.field private final fontRGBForeground:Landroid/widget/TextView;

.field private foregroundLayout:Landroid/widget/RelativeLayout;

.field handler:Landroid/os/Handler;

.field private final hsvColorWheelBackground:Lcom/buzzingandroid/ui/HSVColorWheel;

.field private final hsvColorWheelFont:Lcom/buzzingandroid/ui/HSVColorWheel;

.field private final hsvValueSliderBackground:Lcom/buzzingandroid/ui/HSVValueSlider;

.field private final hsvValueSliderFont:Lcom/buzzingandroid/ui/HSVValueSlider;

.field private final hsvValueSliderForeground:Lcom/buzzingandroid/ui/HSVValueSlider;

.field imageTransparency:Lcom/foobnix/pdf/info/view/CustomSeek;

.field isColor:Landroid/widget/TextView;

.field isImage:Landroid/widget/TextView;

.field private textPreview:Landroid/widget/TextView;

.field private textPreview2:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$fgetbgRGB(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->bgRGB:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetfontRGB(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->fontRGB:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetfontRGBForeground(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->fontRGBForeground:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetforegroundLayout(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/RelativeLayout;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->foregroundLayout:Landroid/widget/RelativeLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethsvColorWheelBackground(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Lcom/buzzingandroid/ui/HSVColorWheel;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->hsvColorWheelBackground:Lcom/buzzingandroid/ui/HSVColorWheel;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethsvValueSliderBackground(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Lcom/buzzingandroid/ui/HSVValueSlider;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->hsvValueSliderBackground:Lcom/buzzingandroid/ui/HSVValueSlider;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethsvValueSliderFont(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Lcom/buzzingandroid/ui/HSVValueSlider;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->hsvValueSliderFont:Lcom/buzzingandroid/ui/HSVValueSlider;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethsvValueSliderForeground(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Lcom/buzzingandroid/ui/HSVValueSlider;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->hsvValueSliderForeground:Lcom/buzzingandroid/ui/HSVValueSlider;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettextPreview(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->textPreview:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettextPreview2(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->textPreview2:Landroid/widget/TextView;

    return-object p0
.end method

.method public constructor <init>(Landroidx/fragment/app/FragmentActivity;ZIIIZZLcom/foobnix/pdf/info/widget/ColorsDialog$ColorsDialogResult;)V
    .locals 17

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move/from16 v2, p2

    .line 61
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 62
    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v3

    sget v4, Lcom/foobnix/pdf/info/R$layout;->dialog_colors:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v3, v4, v5, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v7

    .line 64
    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v3, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->handler:Landroid/os/Handler;

    move/from16 v3, p3

    .line 66
    invoke-virtual {v1, v3}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->magicBlackColor(I)I

    move-result v4

    move/from16 v5, p4

    .line 67
    invoke-virtual {v1, v5}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->magicBlackColor(I)I

    move-result v6

    .line 69
    iput v4, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorTextChoose:I

    .line 70
    iput v6, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorBgChoose:I

    move/from16 v8, p5

    .line 71
    iput v8, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorForegroundChoose:I

    .line 73
    sget v9, Lcom/foobnix/pdf/info/R$id;->textView1:I

    invoke-virtual {v7, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/TextView;

    iput-object v9, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->textPreview:Landroid/widget/TextView;

    .line 74
    sget v9, Lcom/foobnix/pdf/info/R$id;->textView2:I

    invoke-virtual {v7, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/TextView;

    iput-object v9, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->textPreview2:Landroid/widget/TextView;

    .line 77
    sget v9, Lcom/foobnix/pdf/info/R$id;->isColor:I

    invoke-virtual {v7, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/TextView;

    invoke-static {v9}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->isColor:Landroid/widget/TextView;

    .line 78
    sget v9, Lcom/foobnix/pdf/info/R$id;->isImage:I

    invoke-virtual {v7, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/TextView;

    invoke-static {v9}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->isImage:Landroid/widget/TextView;

    .line 80
    iget-object v9, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->textPreview:Landroid/widget/TextView;

    if-eqz v2, :cond_0

    sget v10, Lcom/foobnix/pdf/info/R$string;->day:I

    goto :goto_0

    :cond_0
    sget v10, Lcom/foobnix/pdf/info/R$string;->nigth:I

    :goto_0
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(I)V

    .line 82
    iget-object v9, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->textPreview:Landroid/widget/TextView;

    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 83
    iget-object v9, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->textPreview:Landroid/widget/TextView;

    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 85
    iget-object v9, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->textPreview2:Landroid/widget/TextView;

    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 86
    iget-object v4, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->textPreview2:Landroid/widget/TextView;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 88
    sget v4, Lcom/foobnix/pdf/info/R$id;->HSVColorWheel1:I

    invoke-virtual {v7, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    move-object v9, v4

    check-cast v9, Lcom/buzzingandroid/ui/HSVColorWheel;

    iput-object v9, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->hsvColorWheelFont:Lcom/buzzingandroid/ui/HSVColorWheel;

    .line 89
    sget v4, Lcom/foobnix/pdf/info/R$id;->HSVColorWheel2:I

    invoke-virtual {v7, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/buzzingandroid/ui/HSVColorWheel;

    iput-object v4, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->hsvColorWheelBackground:Lcom/buzzingandroid/ui/HSVColorWheel;

    .line 91
    sget v10, Lcom/foobnix/pdf/info/R$id;->HSVValueSlider1:I

    invoke-virtual {v7, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Lcom/buzzingandroid/ui/HSVValueSlider;

    iput-object v10, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->hsvValueSliderFont:Lcom/buzzingandroid/ui/HSVValueSlider;

    .line 92
    sget v11, Lcom/foobnix/pdf/info/R$id;->HSVValueSlider2:I

    invoke-virtual {v7, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Lcom/buzzingandroid/ui/HSVValueSlider;

    iput-object v11, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->hsvValueSliderBackground:Lcom/buzzingandroid/ui/HSVValueSlider;

    .line 93
    sget v12, Lcom/foobnix/pdf/info/R$id;->HSVValueSlider3:I

    invoke-virtual {v7, v12}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Lcom/buzzingandroid/ui/HSVValueSlider;

    iput-object v12, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->hsvValueSliderForeground:Lcom/buzzingandroid/ui/HSVValueSlider;

    .line 95
    sget v13, Lcom/foobnix/pdf/info/R$id;->fontRGB:I

    invoke-virtual {v7, v13}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/TextView;

    iput-object v13, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->fontRGB:Landroid/widget/TextView;

    .line 96
    sget v14, Lcom/foobnix/pdf/info/R$id;->bgRGB:I

    invoke-virtual {v7, v14}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v14

    check-cast v14, Landroid/widget/TextView;

    iput-object v14, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->bgRGB:Landroid/widget/TextView;

    .line 97
    sget v15, Lcom/foobnix/pdf/info/R$id;->fontRGBForeground:I

    invoke-virtual {v7, v15}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v15

    check-cast v15, Landroid/widget/TextView;

    iput-object v15, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->fontRGBForeground:Landroid/widget/TextView;

    .line 99
    sget v3, Lcom/foobnix/pdf/info/R$id;->foregroundLayout:I

    invoke-virtual {v7, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/RelativeLayout;

    iput-object v3, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->foregroundLayout:Landroid/widget/RelativeLayout;

    .line 101
    sget v3, Lcom/foobnix/pdf/info/R$id;->bgTransparency:I

    invoke-virtual {v7, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/foobnix/pdf/info/view/CustomSeek;

    iput-object v3, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->imageTransparency:Lcom/foobnix/pdf/info/view/CustomSeek;

    .line 102
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    if-eqz v2, :cond_1

    iget v5, v5, Lcom/foobnix/model/AppState;->bgImageDayTransparency:I

    goto :goto_1

    :cond_1
    iget v5, v5, Lcom/foobnix/model/AppState;->bgImageNightTransparency:I

    :goto_1
    const/16 v8, 0xa

    move-object/from16 v16, v12

    const/16 v12, 0xff

    invoke-virtual {v3, v8, v12, v5}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    .line 103
    iget-object v3, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->imageTransparency:Lcom/foobnix/pdf/info/view/CustomSeek;

    new-instance v5, Lcom/foobnix/pdf/info/widget/ColorsDialog$1;

    invoke-direct {v5, v1, v2}, Lcom/foobnix/pdf/info/widget/ColorsDialog$1;-><init>(Lcom/foobnix/pdf/info/widget/ColorsDialog;Z)V

    invoke-virtual {v3, v5}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 121
    sget v3, Lcom/foobnix/pdf/info/R$id;->configBGLayout:I

    invoke-virtual {v7, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    iput-object v3, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->configBGLayout:Landroid/widget/LinearLayout;

    .line 122
    sget v3, Lcom/foobnix/pdf/info/R$id;->configBGLayout2:I

    invoke-virtual {v7, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    iput-object v3, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->configBGLayout2:Landroid/widget/LinearLayout;

    .line 124
    sget v3, Lcom/foobnix/pdf/info/R$id;->bg1:I

    invoke-virtual {v7, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    iput-object v3, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->bg1:Landroid/widget/ImageView;

    .line 125
    sget v3, Lcom/foobnix/pdf/info/R$id;->bg2:I

    invoke-virtual {v7, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    iput-object v3, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->bg2:Landroid/widget/ImageView;

    .line 126
    sget v3, Lcom/foobnix/pdf/info/R$id;->bg3:I

    invoke-virtual {v7, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    iput-object v3, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->bg3:Landroid/widget/ImageView;

    .line 127
    sget v3, Lcom/foobnix/pdf/info/R$id;->bg4:I

    invoke-virtual {v7, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    iput-object v3, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->bg4:Landroid/widget/ImageView;

    .line 129
    iget-object v3, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->bg1:Landroid/widget/ImageView;

    const-string v5, "bg/bg1.jpg"

    invoke-static {v5}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 130
    iget-object v3, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->bg2:Landroid/widget/ImageView;

    const-string v5, "bg/bg2.jpg"

    invoke-static {v5}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 131
    iget-object v3, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->bg3:Landroid/widget/ImageView;

    const-string v5, "bg/bg3.jpg"

    invoke-static {v5}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 133
    const-string v3, "/"

    if-eqz v2, :cond_2

    .line 134
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-object v5, v5, Lcom/foobnix/model/AppState;->bgImageDayPath:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 135
    iget-object v3, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->bg4:Landroid/widget/ImageView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-object v5, v5, Lcom/foobnix/model/AppState;->bgImageDayPath:Ljava/lang/String;

    invoke-static {v5}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_2

    .line 138
    :cond_2
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-object v5, v5, Lcom/foobnix/model/AppState;->bgImageNightPath:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 139
    iget-object v3, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->bg4:Landroid/widget/ImageView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-object v5, v5, Lcom/foobnix/model/AppState;->bgImageNightPath:Ljava/lang/String;

    invoke-static {v5}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 143
    :cond_3
    :goto_2
    iget-object v3, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->bg1:Landroid/widget/ImageView;

    new-instance v5, Lcom/foobnix/pdf/info/widget/ColorsDialog$2;

    invoke-direct {v5, v1, v2}, Lcom/foobnix/pdf/info/widget/ColorsDialog$2;-><init>(Lcom/foobnix/pdf/info/widget/ColorsDialog;Z)V

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 160
    iget-object v3, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->bg2:Landroid/widget/ImageView;

    new-instance v5, Lcom/foobnix/pdf/info/widget/ColorsDialog$3;

    invoke-direct {v5, v1, v2}, Lcom/foobnix/pdf/info/widget/ColorsDialog$3;-><init>(Lcom/foobnix/pdf/info/widget/ColorsDialog;Z)V

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 177
    iget-object v3, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->bg3:Landroid/widget/ImageView;

    new-instance v5, Lcom/foobnix/pdf/info/widget/ColorsDialog$4;

    invoke-direct {v5, v1, v2}, Lcom/foobnix/pdf/info/widget/ColorsDialog$4;-><init>(Lcom/foobnix/pdf/info/widget/ColorsDialog;Z)V

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 194
    iget-object v3, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->bg4:Landroid/widget/ImageView;

    new-instance v5, Lcom/foobnix/pdf/info/widget/ColorsDialog$5;

    invoke-direct {v5, v1, v0, v2}, Lcom/foobnix/pdf/info/widget/ColorsDialog$5;-><init>(Lcom/foobnix/pdf/info/widget/ColorsDialog;Landroidx/fragment/app/FragmentActivity;Z)V

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 226
    iget-object v3, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->isColor:Landroid/widget/TextView;

    new-instance v5, Lcom/foobnix/pdf/info/widget/ColorsDialog$6;

    invoke-direct {v5, v1, v2}, Lcom/foobnix/pdf/info/widget/ColorsDialog$6;-><init>(Lcom/foobnix/pdf/info/widget/ColorsDialog;Z)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 251
    iget-object v3, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->isImage:Landroid/widget/TextView;

    new-instance v5, Lcom/foobnix/pdf/info/widget/ColorsDialog$7;

    invoke-direct {v5, v1, v2}, Lcom/foobnix/pdf/info/widget/ColorsDialog$7;-><init>(Lcom/foobnix/pdf/info/widget/ColorsDialog;Z)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 279
    new-instance v3, Lcom/foobnix/pdf/info/widget/ColorsDialog$8;

    invoke-direct {v3, v1, v0}, Lcom/foobnix/pdf/info/widget/ColorsDialog$8;-><init>(Lcom/foobnix/pdf/info/widget/ColorsDialog;Landroidx/fragment/app/FragmentActivity;)V

    invoke-virtual {v13, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 316
    new-instance v3, Lcom/foobnix/pdf/info/widget/ColorsDialog$9;

    invoke-direct {v3, v1, v0}, Lcom/foobnix/pdf/info/widget/ColorsDialog$9;-><init>(Lcom/foobnix/pdf/info/widget/ColorsDialog;Landroidx/fragment/app/FragmentActivity;)V

    invoke-virtual {v14, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 354
    new-instance v3, Lcom/foobnix/pdf/info/widget/ColorsDialog$10;

    invoke-direct {v3, v1, v0}, Lcom/foobnix/pdf/info/widget/ColorsDialog$10;-><init>(Lcom/foobnix/pdf/info/widget/ColorsDialog;Landroidx/fragment/app/FragmentActivity;)V

    invoke-virtual {v15, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 397
    new-instance v3, Lcom/foobnix/pdf/info/widget/ColorsDialog$11;

    invoke-direct {v3, v1}, Lcom/foobnix/pdf/info/widget/ColorsDialog$11;-><init>(Lcom/foobnix/pdf/info/widget/ColorsDialog;)V

    invoke-virtual {v9, v3}, Lcom/buzzingandroid/ui/HSVColorWheel;->setListener(Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;)V

    .line 406
    new-instance v3, Lcom/foobnix/pdf/info/widget/ColorsDialog$12;

    invoke-direct {v3, v1}, Lcom/foobnix/pdf/info/widget/ColorsDialog$12;-><init>(Lcom/foobnix/pdf/info/widget/ColorsDialog;)V

    invoke-virtual {v4, v3}, Lcom/buzzingandroid/ui/HSVColorWheel;->setListener(Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;)V

    .line 420
    new-instance v3, Lcom/foobnix/pdf/info/widget/ColorsDialog$13;

    invoke-direct {v3, v1}, Lcom/foobnix/pdf/info/widget/ColorsDialog$13;-><init>(Lcom/foobnix/pdf/info/widget/ColorsDialog;)V

    invoke-virtual {v10, v3}, Lcom/buzzingandroid/ui/HSVValueSlider;->setListener(Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;)V

    .line 431
    new-instance v3, Lcom/foobnix/pdf/info/widget/ColorsDialog$14;

    invoke-direct {v3, v1, v6}, Lcom/foobnix/pdf/info/widget/ColorsDialog$14;-><init>(Lcom/foobnix/pdf/info/widget/ColorsDialog;I)V

    invoke-virtual {v11, v3}, Lcom/buzzingandroid/ui/HSVValueSlider;->setListener(Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;)V

    .line 448
    new-instance v3, Lcom/foobnix/pdf/info/widget/ColorsDialog$15;

    invoke-direct {v3, v1}, Lcom/foobnix/pdf/info/widget/ColorsDialog$15;-><init>(Lcom/foobnix/pdf/info/widget/ColorsDialog;)V

    move-object/from16 v12, v16

    invoke-virtual {v12, v3}, Lcom/buzzingandroid/ui/HSVValueSlider;->setListener(Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;)V

    .line 460
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 461
    invoke-virtual {v3, v7}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 462
    sget v4, Lcom/foobnix/pdf/info/R$string;->close:I

    new-instance v5, Lcom/foobnix/pdf/info/widget/ColorsDialog$16;

    invoke-direct {v5, v1}, Lcom/foobnix/pdf/info/widget/ColorsDialog$16;-><init>(Lcom/foobnix/pdf/info/widget/ColorsDialog;)V

    invoke-virtual {v3, v4, v5}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 469
    sget v4, Lcom/foobnix/pdf/info/R$string;->ok:I

    new-instance v5, Lcom/foobnix/pdf/info/widget/ColorsDialog$17;

    move-object/from16 v6, p8

    invoke-direct {v5, v1, v6, v0}, Lcom/foobnix/pdf/info/widget/ColorsDialog$17;-><init>(Lcom/foobnix/pdf/info/widget/ColorsDialog;Lcom/foobnix/pdf/info/widget/ColorsDialog$ColorsDialogResult;Landroidx/fragment/app/FragmentActivity;)V

    invoke-virtual {v3, v4, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 481
    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 483
    sget v0, Lcom/foobnix/pdf/info/R$id;->onDefaults:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v8

    .line 484
    new-instance v0, Lcom/foobnix/pdf/info/widget/ColorsDialog$18;

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p7

    invoke-direct/range {v0 .. v6}, Lcom/foobnix/pdf/info/widget/ColorsDialog$18;-><init>(Lcom/foobnix/pdf/info/widget/ColorsDialog;ZIIIZ)V

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 522
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/model/BookCSS;->isTextFormat()Z

    move-result v0

    const/16 v2, 0x8

    if-nez v0, :cond_4

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isCustomizeBgAndColors:Z

    if-nez v0, :cond_4

    .line 523
    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 524
    invoke-virtual {v9, v2}, Lcom/buzzingandroid/ui/HSVColorWheel;->setVisibility(I)V

    .line 525
    invoke-virtual {v10, v2}, Lcom/buzzingandroid/ui/HSVValueSlider;->setVisibility(I)V

    .line 526
    sget v0, Lcom/foobnix/pdf/info/R$id;->textFont:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 527
    sget v0, Lcom/foobnix/pdf/info/R$id;->fontLayout:I

    invoke-virtual {v7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 530
    :cond_4
    iget v0, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorTextChoose:I

    iget v3, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorBgChoose:I

    iget v4, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorForegroundChoose:I

    invoke-virtual {v1, v0, v3, v4}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->updateAll(III)V

    .line 531
    iget-object v0, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->handler:Landroid/os/Handler;

    new-instance v3, Lcom/foobnix/pdf/info/widget/ColorsDialog$19;

    move/from16 v6, p7

    invoke-direct {v3, v1, v6}, Lcom/foobnix/pdf/info/widget/ColorsDialog$19;-><init>(Lcom/foobnix/pdf/info/widget/ColorsDialog;Z)V

    const-wide/16 v4, 0x19

    invoke-virtual {v0, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    if-eqz p6, :cond_5

    .line 544
    iget-object v0, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->isImage:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 545
    invoke-virtual {v8, v2}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_5
    return-void
.end method


# virtual methods
.method public magicBlackColor(I)I
    .locals 1

    const/high16 v0, -0x1000000

    if-ne p1, v0, :cond_0

    .line 561
    sget p1, Lcom/foobnix/model/AppState;->COLOR_BLACK:I

    :cond_0
    return p1
.end method

.method public showHideByColor(Z)V
    .locals 0

    return-void
.end method

.method public updateAll(III)V
    .locals 2

    .line 569
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->hsvColorWheelFont:Lcom/buzzingandroid/ui/HSVColorWheel;

    invoke-virtual {v0, p1}, Lcom/buzzingandroid/ui/HSVColorWheel;->setColor(I)V

    .line 570
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->hsvColorWheelBackground:Lcom/buzzingandroid/ui/HSVColorWheel;

    invoke-virtual {v0, p2}, Lcom/buzzingandroid/ui/HSVColorWheel;->setColor(I)V

    .line 572
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->textPreview:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 573
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->textPreview2:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 576
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->textPreview:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 577
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->textPreview2:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 578
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->foregroundLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, p3}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 580
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->hsvValueSliderFont:Lcom/buzzingandroid/ui/HSVValueSlider;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/buzzingandroid/ui/HSVValueSlider;->setColor(IZ)V

    .line 581
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->hsvValueSliderBackground:Lcom/buzzingandroid/ui/HSVValueSlider;

    invoke-virtual {v0, p2, v1}, Lcom/buzzingandroid/ui/HSVValueSlider;->setColor(IZ)V

    .line 582
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->hsvValueSliderForeground:Lcom/buzzingandroid/ui/HSVValueSlider;

    invoke-virtual {v0, p3, v1}, Lcom/buzzingandroid/ui/HSVValueSlider;->setColor(IZ)V

    .line 584
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->fontRGB:Landroid/widget/TextView;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->updateRGB(Landroid/widget/TextView;Ljava/lang/Integer;)V

    .line 585
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->bgRGB:Landroid/widget/TextView;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->updateRGB(Landroid/widget/TextView;Ljava/lang/Integer;)V

    .line 586
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->fontRGBForeground:Landroid/widget/TextView;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->updateRGB(Landroid/widget/TextView;Ljava/lang/Integer;)V

    return-void
.end method

.method public updateRGB(Landroid/widget/TextView;Ljava/lang/Integer;)V
    .locals 2

    .line 590
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sget v1, Lcom/foobnix/model/AppState;->COLOR_BLACK:I

    if-ne v0, v1, :cond_0

    const/high16 p2, -0x1000000

    .line 591
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 594
    :cond_0
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {p2}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->colorToString(I)Ljava/lang/String;

    move-result-object p2

    .line 595
    invoke-static {p2}, Lcom/foobnix/android/utils/TxtUtils;->underline(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
